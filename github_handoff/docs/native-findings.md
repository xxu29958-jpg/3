# Native Findings

## 已确认的 native 点

`libMyGame.so`

- bool getter patch offset: `0x8f94a0`
- bool throw patch offset: `0x8f9744`
- json read helper: `0x902b04`
- invalid type/meta/error arg reads: `0x90332c`, `0x9033c0`, `0x903458`
- guarded json parser callsite: `0xda00a0`

`libFairGuard.so`

- known dynamic direct exit syscall offset: `0x41dd04`
- 旧静态 direct exit offsets：
  - `libMyGame.so`: `0x1e34904`
  - `libFairGuard.so`: `0x504904`

## v43 strace 证据

进程能启动到 `TRGame` 后，native 线程反复读：

- `/proc/self/maps`
- `/proc/cpuinfo`
- `/system/build.prop`
- `/sys/class/power_supply`
- `/sys/class/thermal`
- houdini 相关路径

可疑暴露：

- `/system/lib64/libberberis_exec_region.so`
- `/system/framework/x86_64/...`
- `/system/lib64/arm64/libnative_bridge_vdso.so`
- `/memfd:exec (deleted)`
- `sdk_gphone64_x86_64`
- `libtrpatch.so`

退出前看到：

- `newfstatat("/system/build.prop", ...) = 0`
- `openat("/system/build.prop", ...) = -1 EACCES`
- `newfstatat("/sys/class/power_supply", ...) = 0`
- `openat("/sys/class/power_supply", ...) = -1 EACCES`
- `newfstatat("/sys/class/thermal", ...) = 0`
- `openat("/sys/class/thermal", ...) = -1 EACCES`
- `faccessat("/system/lib/libhoudini.so") = -1 ENOENT`
- `faccessat("/system/lib64/libhoudini.so") = -1 ENOENT`
- repeated `/proc/cpuinfo`
- thread exits cleanly

## 当前 `trpatch.cpp` 方向

已加入：

- direct exit syscall safe scanner
- known FairGuard dynamic exit patch
- `open` / `openat` / `fopen` / `fstatat` / `faccessat` / `readlinkat` inline hooks
- fake `/proc/cpuinfo`
- fake `/system/build.prop`
- fake `/proc/version`
- sanitized `/proc/self/maps`
- emulator artifact path hiding

注意：

- `trpatch.cpp` 需要读取真实 maps 找 `libMyGame.so` 和 `libFairGuard.so`，所以内部使用 direct syscall/`fdopen` 打开真实 `/proc/self/maps`。
- 给外部 native 检查返回的是 sanitized maps。
- 如果仍失败，下一步优先 hook `__system_property_get`，因为 Android property area 也会暴露 `sdk_gphone64_x86_64`、`x86_64`、`dev-keys`、`ro.kernel.qemu`。
