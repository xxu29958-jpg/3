# Smali Change Manifest

这个文件只列方法级改动，不上传完整 smali 反编译目录。

## Cocos / Emulator

`org/cocos2dx/lib/Cocos2dxActivity.smali`

- EGL config 改为 RGB888/stencil 0：`setEGLConfigChooser(8,8,8,0,16,0)`。
- `isAndroidEmulator()` 保留日志，但最终返回 false。

## Application / Native Patch

`com/bantuxiaomi/GameApplication.smali`

- `loadLib()` no-op，禁用 `qkcheck` 加载。
- `onCreate()` 在 `super.onCreate` 后加载 `System.loadLibrary("trpatch")`。
- `attachBaseContext` 不再调用 `ExCollector.a(context)`。

## Login / Networking / SDK

`com/bantu/trgame/TRGame.smali`

- `YDInit` 直接返回成功。
- `YDLogout`、`YDRegistHeartInfo`、`YDUpRoleInfo` 直接 return。
- `YDRequestInfo` 返回空字符串。
- `SWProtectSDK.InitEx()` 相关调用 nop。
- `getPackageSign()` 返回旧包 MD5：`4d4f8e03544d4fe0f93e2f1cc809e6d3`。

`org/cocos2dx/lib/Cocos2dxHttpURLConnection.smali`

- `getResponseCode()` 返回 200。
- `getResponseContent()` 对 `version.res.getResUpdate` 和普通请求返回离线 JSON。
- 离线 JSON 不含登录、支付、更新、服务器 URL。

## Signature Spoof

`com/bantu/trgame/ApplySigningUtils.smali`

- `getRawSignatureStr(...)` 返回旧包 MD5。

`com/bantuxiaomi/utility/k.smali`

- `a(Context)` 返回旧包 MD5。

## SDK / Protection Stubs

`com/netease/htprotect/HTProtect.smali`

- `initOutMainProcess(...)` 不加载/启动 HTProtect/NetHTProtect。
- 设置状态为成功并调用 callback `onReceive(200, "offline")`。

`com/swpprotect/sdk/SWProtectSDK.smali`

- `Init(String)` 返回 0。
- `InitEx()` return。
- `InitSDK(String)` 返回 true。
- `setUserInfo` / `setUserInfoEx` 返回 0。

`com/swpprotect/sdk/a/b.smali`

- 相关启动方法 early return。

`cn/thinkingdata/core/utils/EmulatorDetector.smali`

- `isEmulator()` 返回 false。

## Xiaomi / QuickSDK

Manifest:

- `com.xiaomi.gamecenter.sdk.MiOauthProvider` disabled。
- `com.xiaomi.gamecenter.sdk.MiGameService` disabled/export false。

Smali:

- `MiOauthProvider.onCreate()` 返回 true。
- `MiCommplatform.Init(...)` 直接触发 `onMiSplashEnd()` / `finishInitProcess(null, 0)`。
- `MiCommplatform$2$1.onClick`、`MiCommplatform$2$2.onClick` early return。
- `SDKActivityLifeCycleManager.d()` early return。
- `AppAntiStateChangeListener$1.run` early return。
- `anti/ui/a$2.onClick` early return。
- `MiAntiSDK.a(...)` early return。
- `MiAntiSDK.g()` 返回 true。
- `PluginManager.b(Context)` 和 public `a(Context)` 直接 return，规避插件扫描 ANR。

## Process Exit Stubs

`org/cocos2dx/lib/Cocos2dxHelper.smali`

- `terminateProcess()` early return。

`com/tencent/bugly/proguard/av.smali`

- private static `c()V` early return。

`cn/thinkingdata/analytics/e/a$d.smali`

- private `a()V` early return。

## Channel Stack Check

`com/bantuxiaomi/apiadapter/xiaomi/AppUtil.smali`

- `checkStackTrace(Context)` 进入方法后 immediate return。
