# Build And Test Notes

本文件保留命令模板，不包含 keystore 密码。

## 编译 native patch

```powershell
$ErrorActionPreference='Stop'
$bin='C:\Users\Xy172\AppData\Local\Android\Sdk\ndk\26.3.11579264\toolchains\llvm\prebuilt\windows-x86_64\bin'
$src='E:\trssgshz_reverse_repo\tools\trpatch.cpp'
$out64='E:\trssgshz_reverse_repo\apktool\lib\arm64-v8a\libtrpatch.so'
$out32='E:\trssgshz_reverse_repo\apktool\lib\armeabi-v7a\libtrpatch.so'
& "$bin\aarch64-linux-android23-clang++.cmd" -shared -fPIC -O2 -std=c++17 -llog -o $out64 $src
& "$bin\armv7a-linux-androideabi23-clang++.cmd" -shared -fPIC -O2 -std=c++17 -llog -o $out32 $src
```

## 构建 APK

```powershell
$ErrorActionPreference='Stop'
$outDir='D:\trssgshz_test_outputs\builds'
New-Item -ItemType Directory -Force -Path $outDir | Out-Null
$unsigned=Join-Path $outDir 'trssgshz_migration_shoptest_v44_unsigned.apk'
$aligned=Join-Path $outDir 'trssgshz_migration_shoptest_v44_aligned.apk'
$signed=Join-Path $outDir 'trssgshz_migration_shoptest_v44_xiaopiaojia_signed.apk'
& 'C:\Program Files\Eclipse Adoptium\jdk-17.0.19.10-hotspot\bin\java.exe' -jar 'E:\trssgshz_reverse_tools\apktool_3.0.2.jar' b -f 'E:\trssgshz_reverse_repo\apktool' -o $unsigned
& 'C:\Users\Xy172\AppData\Local\Android\Sdk\build-tools\36.0.0\zipalign.exe' -f -p 4 $unsigned $aligned
```

## 签名

签名使用本机小票夹项目的 debug keystore。不要上传 keystore 或密码。

```powershell
& 'C:\Users\Xy172\AppData\Local\Android\Sdk\build-tools\36.0.0\apksigner.bat' sign --ks '<xiaopiaojia-debug.keystore>' --ks-key-alias '<alias>' --ks-pass 'pass:<store-pass>' --key-pass 'pass:<key-pass>' --out $signed $aligned
& 'C:\Users\Xy172\AppData\Local\Android\Sdk\build-tools\36.0.0\apksigner.bat' verify --verbose --print-certs $signed
```

## 安装和测试

```powershell
$adb='C:\Users\Xy172\AppData\Local\Android\Sdk\platform-tools\adb.exe'
$serial='emulator-5554'
$pkg='com.bantu.trssgshz.mi'
& $adb -s $serial wait-for-device
& $adb -s $serial root
& $adb -s $serial uninstall $pkg
& $adb -s $serial install --streaming -d $signed
& $adb -s $serial shell pm clear $pkg
& $adb -s $serial logcat -c
& $adb -s $serial shell am start -n "$pkg/com.bantu.trgame.TRGameSpActivity"
Start-Sleep -Seconds 60
& $adb -s $serial shell pidof -s $pkg
& $adb -s $serial shell dumpsys activity activities
```

截图不要用 PowerShell 直接 `>`，会破坏 PNG。用 `cmd /c`：

```powershell
cmd /c ""$adb" -s $serial exec-out screencap -p > "D:\trssgshz_test_outputs\v44_after60s.png""
```
