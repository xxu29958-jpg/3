# Current Status

日期：2026-06-28

包名：`com.bantu.trssgshz.mi`

启动 Activity：`com.bantu.trgame.TRGameSpActivity`

主 Activity：`com.bantu.trgame.TRGame`

## 签名状态

原始 APK 证书：

- DN: `CN=com.bantu.trssgshz.mi, OU=xiaomi`
- SHA-256: `39e29d35a4697beaa4d55990c131bee6198fe53c373bb8323ba82c8739d37b8f`
- SHA-1: `4f50a3941dc02c73511878a9222cf33803a065c6`
- MD5: `4d4f8e03544d4fe0f93e2f1cc809e6d3`

小票夹证书：

- DN: `CN=Ticketbox Debug, O=Ticketbox, C=CN`
- SHA-256: `911522417cc5016edadcffadde7b904d928dc42d66a797844445acb5bcae106f`
- SHA-1: `5e78fd9f2702827a344ce9701676578653734f4e`
- MD5: `595107cbbee43177bfd8cb88d11be395`

当前重签包：

- 使用小票夹证书签名。
- `apksigner verify --verbose --print-certs` 显示 v2/v3 为 true。
- Java 层取签名 MD5 的几个点被补回原始 APK MD5。

## 当前测试结果

v43 测试包：

- 能安装到 `emulator-5554`。
- 能启动到 `TRGame` 前台。
- 日志能看到 Cocos2dx `onResume()` 和 `onWindowFocusChanged(hasFocus=true)`。
- 进程短时间存活后静默退出，最终回到 launcher。
- 还没有到可人工查看商城/商品 ID 的状态。

## 当前判断

这不是单纯签名问题。

证据链是：签名已经通过、Java 验签返回旧 MD5、应用能进入主 Activity 和 Cocos 阶段，但 native 线程密集读取环境文件后退出。更像 FairGuard/MyGame 在 Android 16 x86_64 模拟器/native bridge 环境下触发了保护。

## 下一步

优先继续测试 `tools/trpatch.cpp` 新增的 native 环境伪装 hook：

- fake `/proc/cpuinfo`
- fake `/system/build.prop`
- fake `/proc/version`
- sanitize `/proc/self/maps`
- hide `berberis`、`native_bridge`、`x86_64`、`sdk_gphone`、`libtrpatch.so`
- 对 `goldfish/ranchu/qemu/houdini` 等痕迹返回 `ENOENT`

如果这版仍退，再考虑 hook `__system_property_get` 或 property area 读取路径。
