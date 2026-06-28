param(
  [Parameter(Mandatory=$true)]
  [string[]]$Path
)

$ErrorActionPreference = 'Stop'

function Get-U32LE([byte[]]$bytes, [int]$offset) {
  return [uint32](
    [uint32]$bytes[$offset] -bor
    ([uint32]$bytes[$offset + 1] -shl 8) -bor
    ([uint32]$bytes[$offset + 2] -shl 16) -bor
    ([uint32]$bytes[$offset + 3] -shl 24)
  )
}

function Set-U32LE([byte[]]$bytes, [int]$offset, [uint32]$value) {
  $bytes[$offset] = [byte]($value -band 0xff)
  $bytes[$offset + 1] = [byte](($value -shr 8) -band 0xff)
  $bytes[$offset + 2] = [byte](($value -shr 16) -band 0xff)
  $bytes[$offset + 3] = [byte](($value -shr 24) -band 0xff)
}

function U32([string]$hex) {
  return [Convert]::ToUInt32($hex, 16)
}

function Test-MovSyscallNumberToX8([uint32]$insn) {
  return ($insn -eq (U32 'd2800ba8')) -or
    ($insn -eq (U32 'd2800bc8')) -or
    ($insn -eq (U32 '52800ba8')) -or
    ($insn -eq (U32 '52800bc8'))
}

foreach ($item in $Path) {
  $resolved = (Resolve-Path -LiteralPath $item).Path
  $bytes = [System.IO.File]::ReadAllBytes($resolved)
  $patches = New-Object System.Collections.Generic.List[int]
  $svc0 = U32 'd4000001'
  $movX0Zero = U32 'd2800000'

  for ($i = 0; $i -le $bytes.Length - 4; $i += 4) {
    $insn = Get-U32LE $bytes $i
    if ($insn -ne $svc0) { continue }

    $found = $false
    for ($back = 1; $back -le 6; $back++) {
      $prev = $i - ($back * 4)
      if ($prev -lt 0) { break }
      if (Test-MovSyscallNumberToX8 (Get-U32LE $bytes $prev)) {
        $found = $true
        break
      }
    }
    if ($found) { $patches.Add($i) }
  }

  foreach ($offset in $patches) {
    Set-U32LE $bytes $offset $movX0Zero
  }

  if ($patches.Count -gt 0) {
    [System.IO.File]::WriteAllBytes($resolved, $bytes)
  }

  [pscustomobject]@{
    Path = $resolved
    PatchedSvcCount = $patches.Count
    Offsets = ($patches | ForEach-Object { '0x{0:x}' -f $_ }) -join ','
  }
}
