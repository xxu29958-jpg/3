# TRSSGSHZ Clean Decompiled Workspace

这是干净上传版，用来给另一个 GPT/工程会话判断当前反编译、脱壳迁移和 Android 16 模拟器启动问题。

不包含原始 APK、重打包 APK、签名私钥、keystore 密码、GitHub token、失败 Git 对象和 Python 缓存。

## 保留内容

```text
apktool/
  AndroidManifest.xml
  smali*/                 apktool 反编译出的字节码层源码
  res/                    Android 资源
  assets/                 已解密游戏资源
  lib/                    当前 native 库与 libtrpatch.so

jadx/sources/
  JADX 反编译 Java 源码

native_disasm/
  Capstone/pyelftools 导出的 native 反汇编、symbols、strings

native_radare2/
  radare2 导出的 native 反汇编和 ELF 元数据

migration_source/
  已导出的迁移参考源码

tools/
  反编译、审计、构建、strace 和 native patch 辅助脚本

github_handoff/
  当前状态、smali 改动、native 证据、构建测试说明
```

## 清理掉的内容

- `.git/`：之前失败上传留下的约 207GB Git loose objects。
- `decrypted_full_apk/`：与 `apktool/` 的资源/库内容高度重复，上传版删除。
- `jadx/resources/`：与 `apktool/` 的资源/库内容高度重复，上传版只保留 `jadx/sources/`。
- `dist/frida-server-17.15.3-android-x86_64`：未压缩工具二进制，保留可下载/可重建路径，不作为源码上传。
- Windows `.lnk` 快捷方式和 `__pycache__`。

## 大文件分卷

GitHub 普通 Git 单文件不能超过 100MB，因此几个超大的 `libMyGame.so.asm` 已分卷，详见 `LARGE_FILE_PARTS.md`。

分卷目录形如：

```text
native_disasm/arm64-v8a/libMyGame.so.asm.parts/
native_disasm/armeabi-v7a/libMyGame.so.asm.parts/
native_radare2/arm64-v8a/libMyGame.so.asm.parts/
native_radare2/armeabi-v7a/libMyGame.so.asm.parts/
```

需要还原时按文件名顺序拼接即可。

## 当前判断

签名已经验证过：当前测试包使用小票夹证书签名，`apksigner` v2/v3 通过，Java 层签名 MD5 已 spoof 回原始 APK MD5。

应用仍在 Android 16 x86_64 模拟器上进入 Cocos/GL 后静默退出。strace 指向 native 保护读取 `/proc/self/maps`、`/proc/cpuinfo`、`/system/build.prop` 和 sysfs 后退出，所以后续重点是 native 环境伪装，不是继续换签名。
