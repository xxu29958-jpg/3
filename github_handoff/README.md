# TRSSGSHZ Android 16 Migration Handoff

这个仓库是给另一个 GPT/工程会话看的交接包，不包含原始 APK、完整反编译资产、签名密钥、密码、商店支付凭据或 1.1G 构建产物。

目标是把旧 Android 游戏先做成可离线启动、可观察商城商品 ID 的迁移测试包，再决定继续修旧引擎还是迁移到新战旗引擎。

## 当前结论

- 签名问题已经验证过，但不是唯一问题。
- 当前 APK 使用“小票夹”调试证书重新签名，`apksigner` 验证 v2/v3 为 true。
- Java 层可见的旧包签名 MD5 已被补回：`4d4f8e03544d4fe0f93e2f1cc809e6d3`。
- v43 测试包能进入 `TRGame` 前台并跑到 Cocos/GL 阶段，但约几十秒后仍会静默回桌面。
- 最新 strace 证据指向 native 保护在 Android 16 x86_64 模拟器上读取环境信息后退出，尤其是 `/proc/self/maps`、`/proc/cpuinfo`、`/system/build.prop`、`/sys/class/power_supply`、`/sys/class/thermal`。
- 下一步不是继续换签名，而是继续做 native 环境伪装，让 FairGuard/MyGame 在模拟器里看到接近 ARM 真机的环境。

## 包含内容

- `tools/trpatch.cpp`: 当前 native patch 库源码，已加入 exit syscall patch、json/bool crash patch、环境文件伪装 hook，arm64/armv7 编译通过。
- `tools/attach_strace_loop.sh`: root 模拟器里循环 attach strace 的脚本。
- `tools/patch_direct_exit_syscalls.ps1`: 静态扫描/修补 ARM64 直接 exit syscall 的脚本。
- `tools/strip_png_iccp.ps1`: 去 PNG iCCP chunk，处理 apktool 构建 PNG 警告。
- `tools/audit_reverse_workspace.py`, `tools/disassemble_native.py`, `tools/radare2_native_export.py`: 本地审计/反汇编辅助脚本。
- `docs/current-status.md`: 当前进度和测试事实。
- `docs/smali-change-manifest.md`: 已做的 smali 级改动清单。
- `docs/native-findings.md`: native 退出证据和下一步方向。
- `docs/build-test-notes.md`: 本地构建、签名、安装、测试命令模板。

## 不包含内容

- 原始 APK、重打包 APK、`.idsig`。
- `apktool/`、`jadx/`、`decrypted_full_apk/`、`migration_source/` 等完整反编译目录。
- 小票夹 keystore、alias、store password、key password。
- 完整 strace tar 和大日志。

## 重点提醒

当前工作还没有完成到“可进商城验证商品”的状态。v43/v44 方向只是把退出点继续向后推。另一个 GPT 接手时应优先看 `docs/native-findings.md` 和 `tools/trpatch.cpp`，不要先重做签名。
