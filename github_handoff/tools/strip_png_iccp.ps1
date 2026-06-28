param(
  [Parameter(Mandatory = $true)]
  [string]$CsvPath,

  [Parameter(Mandatory = $true)]
  [string]$ReportPath
)

$ErrorActionPreference = 'Stop'
$signature = [byte[]](0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A)
$rows = Import-Csv -LiteralPath $CsvPath
$report = New-Object System.Collections.Generic.List[object]

foreach ($row in $rows) {
  $path = $row.Path
  if (-not (Test-Path -LiteralPath $path)) {
    $report.Add([pscustomobject]@{ Path = $path; Status = 'missing'; Removed = 0; Before = 0; After = 0 })
    continue
  }

  $bytes = [System.IO.File]::ReadAllBytes($path)
  if ($bytes.Length -lt 20) {
    $report.Add([pscustomobject]@{ Path = $path; Status = 'too_small'; Removed = 0; Before = $bytes.Length; After = $bytes.Length })
    continue
  }

  $isPng = $true
  for ($i = 0; $i -lt 8; $i++) {
    if ($bytes[$i] -ne $signature[$i]) {
      $isPng = $false
      break
    }
  }
  if (-not $isPng) {
    $report.Add([pscustomobject]@{ Path = $path; Status = 'not_png'; Removed = 0; Before = $bytes.Length; After = $bytes.Length })
    continue
  }

  $out = New-Object System.Collections.Generic.List[byte]
  $out.AddRange([byte[]]$bytes[0..7])
  $pos = 8
  $removed = 0
  $valid = $true

  while ($pos + 12 -le $bytes.Length) {
    $len = ([int]$bytes[$pos] -shl 24) -bor ([int]$bytes[$pos + 1] -shl 16) -bor ([int]$bytes[$pos + 2] -shl 8) -bor [int]$bytes[$pos + 3]
    if ($len -lt 0 -or $pos + 12 + $len -gt $bytes.Length) {
      $valid = $false
      break
    }

    $type = [System.Text.Encoding]::ASCII.GetString($bytes, $pos + 4, 4)
    $chunkSize = 12 + $len
    if ($type -eq 'iCCP') {
      $removed++
    } else {
      $chunk = New-Object byte[] $chunkSize
      [Array]::Copy($bytes, $pos, $chunk, 0, $chunkSize)
      $out.AddRange($chunk)
    }

    $pos += $chunkSize
    if ($type -eq 'IEND') {
      break
    }
  }

  if (-not $valid -or $removed -eq 0) {
    $status = if ($valid) { 'unchanged' } else { 'invalid_png' }
    $report.Add([pscustomobject]@{ Path = $path; Status = $status; Removed = $removed; Before = $bytes.Length; After = $bytes.Length })
    continue
  }

  [System.IO.File]::WriteAllBytes($path, $out.ToArray())
  $report.Add([pscustomobject]@{ Path = $path; Status = 'stripped'; Removed = $removed; Before = $bytes.Length; After = $out.Count })
}

$report | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath $ReportPath
$stripped = ($report | Where-Object { $_.Status -eq 'stripped' }).Count
$removedTotal = ($report | Measure-Object -Property Removed -Sum).Sum
"STRIPPED=$stripped REMOVED_CHUNKS=$removedTotal"
