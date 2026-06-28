#include <android/log.h>
#include <dlfcn.h>
#include <fcntl.h>
#include <jni.h>
#include <pthread.h>
#include <errno.h>
#include <stdlib.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <sys/uio.h>
#include <unistd.h>

#define TRPATCH_LOGI(...) __android_log_print(ANDROID_LOG_INFO, "TRPatch", __VA_ARGS__)
#define TRPATCH_LOGE(...) __android_log_print(ANDROID_LOG_ERROR, "TRPatch", __VA_ARGS__)

#if defined(__aarch64__)

static constexpr uintptr_t kBoolGetOffset = 0x8f94a0;
static constexpr uintptr_t kBoolThrowOffset = 0x8f9744;
static constexpr uintptr_t kJsonReadFuncOffset = 0x902b04;
static constexpr uintptr_t kJsonInvalidTypeReadOffset = 0x90332c;
static constexpr uintptr_t kJsonInvalidMetaReadOffset = 0x9033c0;
static constexpr uintptr_t kJsonInvalidErrorArgReadOffset = 0x903458;
static constexpr uintptr_t kJsonGuardCallsiteOffset = 0xda00a0;
static constexpr uintptr_t kFairGuardDynamicExitOffset = 0x41dd04;
static constexpr size_t kPatchSize = 28;
static const uint8_t kDecodedPrefix[] = {
    0xfd, 0x7b, 0xaf, 0xa9,
    0xfd, 0x03, 0x00, 0x91,
};

#ifndef MFD_CLOEXEC
#define MFD_CLOEXEC 0x0001U
#endif

static constexpr int kNoFakeFd = -2;

static const char kFakeCpuInfo[] =
    "Processor\t: AArch64 Processor rev 4 (aarch64)\n"
    "processor\t: 0\n"
    "BogoMIPS\t: 38.40\n"
    "Features\t: fp asimd evtstrm aes pmull sha1 sha2 crc32 atomics fphp asimdhp cpuid asimdrdm lrcpc dcpop asimddp\n"
    "CPU implementer\t: 0x51\n"
    "CPU architecture: 8\n"
    "CPU variant\t: 0x2\n"
    "CPU part\t: 0xd49\n"
    "CPU revision\t: 2\n"
    "\n"
    "Hardware\t: Qualcomm Technologies, Inc SM8550\n";

static const char kFakeBuildProp[] =
    "ro.product.brand=google\n"
    "ro.product.manufacturer=Google\n"
    "ro.product.model=Pixel 7\n"
    "ro.product.device=panther\n"
    "ro.product.name=panther\n"
    "ro.product.board=panther\n"
    "ro.product.cpu.abi=arm64-v8a\n"
    "ro.product.cpu.abilist=arm64-v8a,armeabi-v7a,armeabi\n"
    "ro.product.cpu.abilist64=arm64-v8a\n"
    "ro.product.cpu.abilist32=armeabi-v7a,armeabi\n"
    "ro.hardware=qcom\n"
    "ro.kernel.qemu=0\n"
    "ro.bootloader=cloudripper-1.0-11990239\n"
    "ro.boot.hardware=qcom\n"
    "ro.build.id=TQ3A.230805.001\n"
    "ro.build.type=user\n"
    "ro.build.tags=release-keys\n"
    "ro.build.version.sdk=33\n"
    "ro.build.fingerprint=google/panther/panther:13/TQ3A.230805.001/10316531:user/release-keys\n";

static const char kFakeProcVersion[] =
    "Linux version 5.10.136-android13-4-g2b9b1ef7d9a8 "
    "(android-build@google.com) (Android (8490178, based on r450784d) clang version 14.0.7) #1 SMP PREEMPT Thu Aug 3 00:00:00 UTC 2023\n";

extern "C" __attribute__((naked)) void tr_bool_get_patch_stub() {
  __asm__ volatile(
      "ldrb w2, [x0]\n"
      "cmp w2, #4\n"
      "b.ne 1f\n"
      "ldrb w2, [x0, #8]\n"
      "strb w2, [x1]\n"
      "ret\n"
      "1:\n"
      "strb wzr, [x1]\n"
      "ret\n");
}

static bool path_ends_with(const char *path, const char *suffix) {
  if (path == nullptr || suffix == nullptr) {
    return false;
  }
  size_t path_len = strlen(path);
  size_t suffix_len = strlen(suffix);
  return path_len >= suffix_len && strcmp(path + path_len - suffix_len, suffix) == 0;
}

static bool is_maps_path(const char *path) {
  if (path == nullptr) {
    return false;
  }
  if (strcmp(path, "/proc/self/maps") == 0) {
    return true;
  }
  return strncmp(path, "/proc/", 6) == 0 && path_ends_with(path, "/maps");
}

static bool is_cpuinfo_path(const char *path) {
  return path != nullptr && strcmp(path, "/proc/cpuinfo") == 0;
}

static bool is_build_prop_path(const char *path) {
  return path != nullptr &&
         (strcmp(path, "/system/build.prop") == 0 ||
          strcmp(path, "/vendor/build.prop") == 0 ||
          strcmp(path, "/product/build.prop") == 0);
}

static bool is_proc_version_path(const char *path) {
  return path != nullptr && strcmp(path, "/proc/version") == 0;
}

static bool contains_any(const char *text, const char *const *needles, size_t needle_count) {
  if (text == nullptr) {
    return false;
  }
  for (size_t i = 0; i < needle_count; ++i) {
    if (needles[i] != nullptr && strstr(text, needles[i]) != nullptr) {
      return true;
    }
  }
  return false;
}

static bool is_emulator_artifact_path(const char *path) {
  static const char *const kNeedles[] = {
      "goldfish",
      "ranchu",
      "qemu",
      "houdini",
      "berberis",
      "native_bridge",
      "vbox",
      "genyd",
      "sdk_gphone",
      "x86_64",
      "libtrpatch.so",
  };
  return contains_any(path, kNeedles, sizeof(kNeedles) / sizeof(kNeedles[0]));
}

static bool should_hide_maps_line(const char *line) {
  static const char *const kNeedles[] = {
      "libtrpatch.so",
      "berberis",
      "native_bridge",
      "/x86_64/",
      "sdk_gphone",
      "EmulationPixel",
      "memfd:exec",
      "[guest /proc/self/maps]",
  };
  return contains_any(line, kNeedles, sizeof(kNeedles) / sizeof(kNeedles[0]));
}

static bool write_all_fd(int fd, const void *data, size_t len) {
  const char *cursor = static_cast<const char *>(data);
  while (len > 0) {
    ssize_t wrote = static_cast<ssize_t>(syscall(__NR_write, fd, cursor, len));
    if (wrote <= 0) {
      return false;
    }
    cursor += wrote;
    len -= static_cast<size_t>(wrote);
  }
  return true;
}

static int memfd_from_bytes(const char *name, const char *data, size_t len) {
  int fd = static_cast<int>(syscall(__NR_memfd_create, name, MFD_CLOEXEC));
  if (fd < 0) {
    return -1;
  }
  if (!write_all_fd(fd, data, len)) {
    const int saved_errno = errno;
    syscall(__NR_close, fd);
    errno = saved_errno == 0 ? EIO : saved_errno;
    return -1;
  }
  syscall(__NR_lseek, fd, 0, SEEK_SET);
  return fd;
}

static FILE *open_real_proc_self_maps() {
  int fd = static_cast<int>(syscall(__NR_openat, AT_FDCWD, "/proc/self/maps",
                                    O_RDONLY | O_CLOEXEC, 0));
  if (fd < 0) {
    return nullptr;
  }
  FILE *fp = fdopen(fd, "re");
  if (fp == nullptr) {
    const int saved_errno = errno;
    syscall(__NR_close, fd);
    errno = saved_errno;
  }
  return fp;
}

static int make_sanitized_maps_fd() {
  int out = static_cast<int>(syscall(__NR_memfd_create, "tr_clean_maps", MFD_CLOEXEC));
  if (out < 0) {
    return -1;
  }

  int real = static_cast<int>(syscall(__NR_openat, AT_FDCWD, "/proc/self/maps",
                                      O_RDONLY | O_CLOEXEC, 0));
  if (real < 0) {
    const int saved_errno = errno;
    syscall(__NR_close, out);
    errno = saved_errno;
    return -1;
  }

  char read_buffer[4096];
  char line[8192];
  size_t line_len = 0;
  int hidden = 0;
  int kept = 0;

  for (;;) {
    ssize_t got = static_cast<ssize_t>(syscall(__NR_read, real, read_buffer, sizeof(read_buffer)));
    if (got < 0) {
      const int saved_errno = errno;
      syscall(__NR_close, real);
      syscall(__NR_close, out);
      errno = saved_errno;
      return -1;
    }
    if (got == 0) {
      break;
    }

    for (ssize_t i = 0; i < got; ++i) {
      if (line_len + 1 < sizeof(line)) {
        line[line_len++] = read_buffer[i];
      }
      if (read_buffer[i] != '\n') {
        continue;
      }

      line[line_len] = '\0';
      if (should_hide_maps_line(line)) {
        ++hidden;
      } else {
        write_all_fd(out, line, line_len);
        ++kept;
      }
      line_len = 0;
    }
  }

  if (line_len > 0) {
    line[line_len] = '\0';
    if (should_hide_maps_line(line)) {
      ++hidden;
    } else {
      write_all_fd(out, line, line_len);
      ++kept;
    }
  }

  syscall(__NR_close, real);
  syscall(__NR_lseek, out, 0, SEEK_SET);

  static bool logged = false;
  if (!logged) {
    logged = true;
    TRPATCH_LOGI("sanitized /proc/self/maps: kept=%d hidden=%d", kept, hidden);
  }

  return out;
}

static int fake_fd_for_path(const char *path) {
  if (is_maps_path(path)) {
    return make_sanitized_maps_fd();
  }
  if (is_cpuinfo_path(path)) {
    return memfd_from_bytes("tr_cpuinfo", kFakeCpuInfo, strlen(kFakeCpuInfo));
  }
  if (is_build_prop_path(path)) {
    return memfd_from_bytes("tr_build_prop", kFakeBuildProp, strlen(kFakeBuildProp));
  }
  if (is_proc_version_path(path)) {
    return memfd_from_bytes("tr_proc_version", kFakeProcVersion, strlen(kFakeProcVersion));
  }
  return kNoFakeFd;
}

static int direct_openat_call(int dirfd, const char *path, int flags, mode_t mode) {
  return static_cast<int>(syscall(__NR_openat, dirfd, path, flags, mode));
}

static void fill_fake_stat(struct stat *st, mode_t mode, off_t size) {
  memset(st, 0, sizeof(*st));
  st->st_mode = mode;
  st->st_nlink = 1;
  st->st_uid = 0;
  st->st_gid = 0;
  st->st_size = size;
  st->st_blksize = 4096;
  st->st_blocks = (size + 511) / 512;
}

static bool fake_stat_for_path(const char *path, struct stat *st) {
  if (st == nullptr) {
    errno = EFAULT;
    return true;
  }
  if (is_maps_path(path)) {
    fill_fake_stat(st, S_IFREG | 0444, 0);
    return true;
  }
  if (is_cpuinfo_path(path)) {
    fill_fake_stat(st, S_IFREG | 0444, static_cast<off_t>(strlen(kFakeCpuInfo)));
    return true;
  }
  if (is_build_prop_path(path)) {
    fill_fake_stat(st, S_IFREG | 0644, static_cast<off_t>(strlen(kFakeBuildProp)));
    return true;
  }
  if (is_proc_version_path(path)) {
    fill_fake_stat(st, S_IFREG | 0444, static_cast<off_t>(strlen(kFakeProcVersion)));
    return true;
  }
  return false;
}

static int flags_from_fopen_mode(const char *mode) {
  if (mode == nullptr || mode[0] == '\0') {
    errno = EINVAL;
    return -1;
  }

  bool plus = false;
  bool cloexec = false;
  for (const char *p = mode + 1; *p != '\0'; ++p) {
    if (*p == '+') {
      plus = true;
    } else if (*p == 'e') {
      cloexec = true;
    }
  }

  int flags = 0;
  if (mode[0] == 'r') {
    flags = plus ? O_RDWR : O_RDONLY;
  } else if (mode[0] == 'w') {
    flags = (plus ? O_RDWR : O_WRONLY) | O_CREAT | O_TRUNC;
  } else if (mode[0] == 'a') {
    flags = (plus ? O_RDWR : O_WRONLY) | O_CREAT | O_APPEND;
  } else {
    errno = EINVAL;
    return -1;
  }

  if (cloexec) {
    flags |= O_CLOEXEC;
  }
  return flags;
}

extern "C" int tr_open_hook(const char *path, int flags, mode_t mode) {
  int fake_fd = fake_fd_for_path(path);
  if (fake_fd != kNoFakeFd) {
    return fake_fd;
  }
  if (is_emulator_artifact_path(path)) {
    errno = ENOENT;
    return -1;
  }
  return direct_openat_call(AT_FDCWD, path, flags, mode);
}

extern "C" int tr_openat_hook(int dirfd, const char *path, int flags, mode_t mode) {
  int fake_fd = fake_fd_for_path(path);
  if (fake_fd != kNoFakeFd) {
    return fake_fd;
  }
  if (is_emulator_artifact_path(path)) {
    errno = ENOENT;
    return -1;
  }
  return direct_openat_call(dirfd, path, flags, mode);
}

extern "C" FILE *tr_fopen_hook(const char *path, const char *mode) {
  int fake_fd = fake_fd_for_path(path);
  if (fake_fd != kNoFakeFd) {
    if (fake_fd < 0) {
      return nullptr;
    }
    FILE *fp = fdopen(fake_fd, mode != nullptr ? mode : "re");
    if (fp == nullptr) {
      const int saved_errno = errno;
      syscall(__NR_close, fake_fd);
      errno = saved_errno;
    }
    return fp;
  }

  if (is_emulator_artifact_path(path)) {
    errno = ENOENT;
    return nullptr;
  }

  int flags = flags_from_fopen_mode(mode);
  if (flags < 0) {
    return nullptr;
  }
  int fd = direct_openat_call(AT_FDCWD, path, flags, 0666);
  if (fd < 0) {
    return nullptr;
  }
  FILE *fp = fdopen(fd, mode);
  if (fp == nullptr) {
    const int saved_errno = errno;
    syscall(__NR_close, fd);
    errno = saved_errno;
  }
  return fp;
}

extern "C" int tr_fstatat_hook(int dirfd, const char *path, struct stat *st, int flags) {
  if (fake_stat_for_path(path, st)) {
    return st == nullptr ? -1 : 0;
  }
  if (is_emulator_artifact_path(path)) {
    errno = ENOENT;
    return -1;
  }
  return static_cast<int>(syscall(__NR_newfstatat, dirfd, path, st, flags));
}

extern "C" int tr_faccessat_hook(int dirfd, const char *path, int mode, int flags) {
  if (is_maps_path(path) || is_cpuinfo_path(path) || is_build_prop_path(path) ||
      is_proc_version_path(path)) {
    return 0;
  }
  if (is_emulator_artifact_path(path)) {
    errno = ENOENT;
    return -1;
  }
#if defined(__NR_faccessat2)
  if (flags != 0) {
    return static_cast<int>(syscall(__NR_faccessat2, dirfd, path, mode, flags));
  }
#else
  (void)flags;
#endif
#if defined(__NR_faccessat)
  return static_cast<int>(syscall(__NR_faccessat, dirfd, path, mode));
#else
  errno = ENOSYS;
  return -1;
#endif
}

extern "C" ssize_t tr_readlinkat_hook(int dirfd, const char *path, char *buf, size_t size) {
  if (is_emulator_artifact_path(path)) {
    errno = ENOENT;
    return -1;
  }
  return static_cast<ssize_t>(syscall(__NR_readlinkat, dirfd, path, buf, size));
}

static bool make_range_prot(void *target, size_t len, int prot, const char *label) {
  const long page_size = sysconf(_SC_PAGESIZE);
  uintptr_t start = reinterpret_cast<uintptr_t>(target) & ~(static_cast<uintptr_t>(page_size) - 1);
  uintptr_t end = (reinterpret_cast<uintptr_t>(target) + len + page_size - 1) &
                  ~(static_cast<uintptr_t>(page_size) - 1);
  if (mprotect(reinterpret_cast<void *>(start), static_cast<size_t>(end - start), prot) != 0) {
    TRPATCH_LOGE("mprotect failed for %s at %p", label, reinterpret_cast<void *>(start));
    return false;
  }
  return true;
}

static bool install_abs_jump(void *target, void *replacement, const char *name) {
  if (target == nullptr || replacement == nullptr) {
    return false;
  }

  const uint32_t ldr_x16_literal_8 = 0x58000050;
  const uint32_t br_x16 = 0xd61f0200;
  uint8_t patch[16] = {};
  memcpy(patch, &ldr_x16_literal_8, sizeof(ldr_x16_literal_8));
  memcpy(patch + 4, &br_x16, sizeof(br_x16));
  uint64_t replacement_address = reinterpret_cast<uint64_t>(replacement);
  memcpy(patch + 8, &replacement_address, sizeof(replacement_address));

  if (memcmp(target, patch, sizeof(patch)) == 0) {
    return true;
  }
  if (!make_range_prot(target, sizeof(patch), PROT_READ | PROT_WRITE | PROT_EXEC, name)) {
    return false;
  }
  memcpy(target, patch, sizeof(patch));
  __builtin___clear_cache(reinterpret_cast<char *>(target),
                          reinterpret_cast<char *>(target) + sizeof(patch));
  make_range_prot(target, sizeof(patch), PROT_READ | PROT_EXEC, name);
  TRPATCH_LOGI("installed env hook for %s at %p -> %p", name, target, replacement);
  return true;
}

static void install_env_hooks() {
  static bool installed = false;
  if (installed) {
    return;
  }
  installed = true;

  void *open_addr = dlsym(RTLD_DEFAULT, "open");
  void *openat_addr = dlsym(RTLD_DEFAULT, "openat");
  void *fopen_addr = dlsym(RTLD_DEFAULT, "fopen");
  void *fstatat_addr = dlsym(RTLD_DEFAULT, "fstatat");
  void *faccessat_addr = dlsym(RTLD_DEFAULT, "faccessat");
  void *readlinkat_addr = dlsym(RTLD_DEFAULT, "readlinkat");

  install_abs_jump(open_addr, reinterpret_cast<void *>(&tr_open_hook), "open");
  install_abs_jump(openat_addr, reinterpret_cast<void *>(&tr_openat_hook), "openat");
  install_abs_jump(fopen_addr, reinterpret_cast<void *>(&tr_fopen_hook), "fopen");
  install_abs_jump(fstatat_addr, reinterpret_cast<void *>(&tr_fstatat_hook), "fstatat");
  install_abs_jump(faccessat_addr, reinterpret_cast<void *>(&tr_faccessat_hook), "faccessat");
  install_abs_jump(readlinkat_addr, reinterpret_cast<void *>(&tr_readlinkat_hook), "readlinkat");
}

static bool parse_map_line(const char *line, uintptr_t *start, uintptr_t *end,
                           char perms[5], uintptr_t *file_offset, char path[512]) {
  char dev[32] = {};
  unsigned long inode = 0;
  char local_path[512] = {};
  int fields = sscanf(line, "%lx-%lx %4s %lx %31s %lu %511[^\n]",
                      start, end, perms, file_offset, dev, &inode, local_path);
  if (fields < 4) {
    return false;
  }
  if (path != nullptr) {
    path[0] = '\0';
    if (fields >= 7) {
      const char *trimmed = local_path;
      while (*trimmed == ' ' || *trimmed == '\t') {
        ++trimmed;
      }
      strncpy(path, trimmed, 511);
      path[511] = '\0';
    }
  }
  return true;
}

static bool make_page_rwx(void *target, const char *label) {
  const long page_size = sysconf(_SC_PAGESIZE);
  uintptr_t page = reinterpret_cast<uintptr_t>(target) & ~(static_cast<uintptr_t>(page_size) - 1);
  if (mprotect(reinterpret_cast<void *>(page), static_cast<size_t>(page_size),
               PROT_READ | PROT_WRITE | PROT_EXEC) != 0) {
    TRPATCH_LOGE("mprotect RWX failed for %s at %p", label, reinterpret_cast<void *>(page));
    return false;
  }
  return true;
}

static int prot_from_perms(const char perms[5]) {
  int prot = 0;
  if (perms[0] == 'r') {
    prot |= PROT_READ;
  }
  if (perms[1] == 'w') {
    prot |= PROT_WRITE;
  }
  if (perms[2] == 'x') {
    prot |= PROT_EXEC;
  }
  return prot;
}

static bool is_range_readable(uintptr_t address, size_t size) {
  if (size == 0) {
    return true;
  }
  if (address + size < address) {
    return false;
  }

  FILE *fp = fopen("/proc/self/maps", "re");
  if (!fp) {
    return false;
  }

  const uintptr_t wanted_end = address + size;
  char line[1024];
  while (fgets(line, sizeof(line), fp)) {
    uintptr_t start = 0;
    uintptr_t end = 0;
    uintptr_t file_offset = 0;
    char perms[5] = {};
    if (!parse_map_line(line, &start, &end, perms, &file_offset, nullptr)) {
      continue;
    }
    if (perms[0] == 'r' && address >= start && wanted_end <= end) {
      fclose(fp);
      return true;
    }
  }

  fclose(fp);
  return false;
}

static bool target_native_path_for_scan(const char *path) {
  if (path == nullptr || *path == '\0') {
    return false;
  }
  return strstr(path, "/libMyGame.so") != nullptr ||
         strstr(path, "/libFairGuard.so") != nullptr ||
         strstr(path, "/libNetHTProtect.so") != nullptr ||
         strstr(path, "/libBugly.so") != nullptr ||
         strstr(path, "/libBugly_Native.so") != nullptr;
}

static bool is_exit_nr_mov(uint32_t insn) {
  return insn == 0xd2800ba8 || insn == 0xd2800bc8 ||
         insn == 0x52800ba8 || insn == 0x52800bc8;
}

static const char *exit_nr_name(uint32_t insn) {
  if (insn == 0xd2800ba8 || insn == 0x52800ba8) {
    return "exit";
  }
  return "exit_group";
}

static int patch_direct_exit_syscalls_in_region(uintptr_t start, uintptr_t end,
                                                const char perms[5], const char *path) {
  if (end <= start || end - start > 128 * 1024 * 1024) {
    return 0;
  }

  uint8_t *begin = reinterpret_cast<uint8_t *>(start);
  const size_t len = static_cast<size_t>(end - start);
  const uint32_t svc0 = 0xd4000001;
  const uint32_t mov_x0_zero = 0xd2800000;
  const long page_size = sysconf(_SC_PAGESIZE);
  int patched = 0;

  for (size_t pos = 4; pos + sizeof(uint32_t) <= len; pos += 4) {
    uint32_t insn = 0;
    memcpy(&insn, begin + pos, sizeof(insn));
    if (insn != svc0) {
      continue;
    }

    uint32_t nr_mov = 0;
    const size_t max_back = pos < 20 ? pos / 4 : 5;
    for (size_t back = 1; back <= max_back; ++back) {
      uint32_t prev = 0;
      memcpy(&prev, begin + pos - back * 4, sizeof(prev));
      if (is_exit_nr_mov(prev)) {
        nr_mov = prev;
        break;
      }
    }
    if (nr_mov == 0) {
      continue;
    }

    uint8_t *target = begin + pos;
    uintptr_t page = reinterpret_cast<uintptr_t>(target) & ~(static_cast<uintptr_t>(page_size) - 1);
    if (mprotect(reinterpret_cast<void *>(page), static_cast<size_t>(page_size),
                 PROT_READ | PROT_WRITE | PROT_EXEC) != 0) {
      TRPATCH_LOGE("mprotect RWX failed for direct %s syscall %p", exit_nr_name(nr_mov), target);
      continue;
    }

    memcpy(target, &mov_x0_zero, sizeof(mov_x0_zero));
    __builtin___clear_cache(reinterpret_cast<char *>(target),
                            reinterpret_cast<char *>(target + sizeof(mov_x0_zero)));
    mprotect(reinterpret_cast<void *>(page), static_cast<size_t>(page_size), prot_from_perms(perms));
    TRPATCH_LOGI("patched direct %s syscall at %p in %s", exit_nr_name(nr_mov), target, path);
    ++patched;
  }

  return patched;
}

static int patch_direct_exit_syscalls() {
  FILE *fp = fopen("/proc/self/maps", "re");
  if (!fp) {
    return 0;
  }

  int patched = 0;
  char line[1024];
  while (fgets(line, sizeof(line), fp)) {
    uintptr_t start = 0;
    uintptr_t end = 0;
    uintptr_t file_offset = 0;
    char perms[5] = {};
    char path[512] = {};
    if (!parse_map_line(line, &start, &end, perms, &file_offset, path)) {
      continue;
    }
    const bool is_fairguard = strstr(path, "/libFairGuard.so") != nullptr;
    if (perms[0] != 'r' || (!is_fairguard && perms[2] != 'x') ||
        !target_native_path_for_scan(path)) {
      continue;
    }
    patched += patch_direct_exit_syscalls_in_region(start, end, perms, path);
  }

  fclose(fp);
  return patched;
}

static ssize_t safe_read_process_memory(uintptr_t remote_address, void *buffer, size_t size) {
  struct iovec local_iov = {buffer, size};
  struct iovec remote_iov = {reinterpret_cast<void *>(remote_address), size};
  return static_cast<ssize_t>(syscall(__NR_process_vm_readv, getpid(),
                                      &local_iov, 1, &remote_iov, 1, 0));
}

static bool should_scan_direct_exit_region(const char perms[5], const char *path,
                                           uintptr_t start, uintptr_t end) {
  if (end <= start || end - start > 128 * 1024 * 1024) {
    return false;
  }
  if (perms[0] != 'r' || perms[2] != 'x') {
    return false;
  }
  if (path == nullptr || *path == '\0') {
    return true;
  }
  if (strstr(path, "/libtrpatch.so") != nullptr ||
      strstr(path, "/system/") != nullptr ||
      strstr(path, "/apex/") != nullptr) {
    return false;
  }
  if (target_native_path_for_scan(path)) {
    return true;
  }
  if (strstr(path, "/data/app/") != nullptr ||
      strstr(path, "[anon:") != nullptr ||
      strstr(path, "/memfd:") != nullptr) {
    return true;
  }
  return false;
}

static int patch_direct_exit_syscalls_safe_in_region(uintptr_t start, uintptr_t end,
                                                     const char perms[5], const char *path) {
  static constexpr size_t kScanChunk = 64 * 1024;
  static constexpr size_t kOverlap = 24;
  uint8_t *buffer = static_cast<uint8_t *>(malloc(kScanChunk + kOverlap));
  if (buffer == nullptr) {
    return 0;
  }

  const uint32_t svc0 = 0xd4000001;
  const uint32_t mov_x0_zero = 0xd2800000;
  const long page_size = sysconf(_SC_PAGESIZE);
  int patched = 0;

  for (uintptr_t cursor = start; cursor < end;) {
    size_t wanted = static_cast<size_t>(end - cursor);
    if (wanted > kScanChunk) {
      wanted = kScanChunk;
    }

    ssize_t got = safe_read_process_memory(cursor, buffer, wanted);
    if (got <= 0) {
      cursor += wanted;
      continue;
    }

    const size_t len = static_cast<size_t>(got);
    for (size_t pos = 4; pos + sizeof(uint32_t) <= len; pos += 4) {
      uint32_t insn = 0;
      memcpy(&insn, buffer + pos, sizeof(insn));
      if (insn != svc0) {
        continue;
      }

      uint32_t nr_mov = 0;
      const size_t max_back = pos < 20 ? pos / 4 : 5;
      for (size_t back = 1; back <= max_back; ++back) {
        uint32_t prev = 0;
        memcpy(&prev, buffer + pos - back * 4, sizeof(prev));
        if (is_exit_nr_mov(prev)) {
          nr_mov = prev;
          break;
        }
      }
      if (nr_mov == 0) {
        continue;
      }

      uint8_t *target = reinterpret_cast<uint8_t *>(cursor + pos);
      uintptr_t page = reinterpret_cast<uintptr_t>(target) & ~(static_cast<uintptr_t>(page_size) - 1);
      if (mprotect(reinterpret_cast<void *>(page), static_cast<size_t>(page_size),
                   PROT_READ | PROT_WRITE | PROT_EXEC) != 0) {
        continue;
      }

      memcpy(target, &mov_x0_zero, sizeof(mov_x0_zero));
      __builtin___clear_cache(reinterpret_cast<char *>(target),
                              reinterpret_cast<char *>(target + sizeof(mov_x0_zero)));
      mprotect(reinterpret_cast<void *>(page), static_cast<size_t>(page_size), prot_from_perms(perms));
      TRPATCH_LOGI("safe-patched direct %s syscall at %p in %s",
                   exit_nr_name(nr_mov), target,
                   (path != nullptr && *path != '\0') ? path : "<anonymous>");
      ++patched;
    }

    if (static_cast<size_t>(got) < wanted || cursor + wanted >= end) {
      break;
    }
    cursor += wanted > kOverlap ? wanted - kOverlap : wanted;
  }

  free(buffer);
  return patched;
}

static int patch_direct_exit_syscalls_safe() {
  FILE *fp = fopen("/proc/self/maps", "re");
  if (!fp) {
    return 0;
  }

  int patched = 0;
  char line[1024];
  while (fgets(line, sizeof(line), fp)) {
    uintptr_t start = 0;
    uintptr_t end = 0;
    uintptr_t file_offset = 0;
    char perms[5] = {};
    char path[512] = {};
    if (!parse_map_line(line, &start, &end, perms, &file_offset, path)) {
      continue;
    }
    if (!should_scan_direct_exit_region(perms, path, start, end)) {
      continue;
    }
    patched += patch_direct_exit_syscalls_safe_in_region(start, end, perms, path);
  }

  fclose(fp);
  return patched;
}

static bool find_library_offset_address(const char *needle, uintptr_t offset,
                                        uintptr_t *address, char perms_out[5]) {
  FILE *fp = fopen("/proc/self/maps", "re");
  if (!fp) {
    return false;
  }

  char line[1024];
  while (fgets(line, sizeof(line), fp)) {
    if (strstr(line, needle) == nullptr) {
      continue;
    }

    uintptr_t start = 0;
    uintptr_t end = 0;
    uintptr_t file_offset = 0;
    char perms[5] = {};
    char path[512] = {};
    if (!parse_map_line(line, &start, &end, perms, &file_offset, path)) {
      continue;
    }
    if (perms[0] != 'r' || offset < file_offset) {
      continue;
    }

    uintptr_t candidate = start + (offset - file_offset);
    if (candidate < start || candidate + sizeof(uint32_t) > end) {
      continue;
    }

    fclose(fp);
    *address = candidate;
    memcpy(perms_out, perms, 5);
    return true;
  }

  fclose(fp);
  return false;
}

static void patch_known_fairguard_exit() {
  uintptr_t address = 0;
  char perms[5] = {};
  if (!find_library_offset_address("/libFairGuard.so", kFairGuardDynamicExitOffset,
                                   &address, perms)) {
    return;
  }

  uint8_t *target = reinterpret_cast<uint8_t *>(address);
  if (address < 24 || !is_range_readable(address - 24, 28)) {
    return;
  }

  uint32_t insn = 0;
  memcpy(&insn, target, sizeof(insn));
  if (insn == 0xd2800000) {
    return;
  }
  if (insn != 0xd4000001) {
    return;
  }

  uint32_t nr_mov = 0;
  for (size_t back = 1; back <= 6; ++back) {
    uint32_t prev = 0;
    memcpy(&prev, target - back * 4, sizeof(prev));
    if (is_exit_nr_mov(prev)) {
      nr_mov = prev;
      break;
    }
  }
  if (nr_mov == 0) {
    return;
  }

  if (!make_page_rwx(target, "fairguard dynamic exit")) {
    return;
  }
  const uint32_t mov_x0_zero = 0xd2800000;
  memcpy(target, &mov_x0_zero, sizeof(mov_x0_zero));
  __builtin___clear_cache(reinterpret_cast<char *>(target),
                          reinterpret_cast<char *>(target + sizeof(mov_x0_zero)));

  const long page_size = sysconf(_SC_PAGESIZE);
  uintptr_t page = reinterpret_cast<uintptr_t>(target) & ~(static_cast<uintptr_t>(page_size) - 1);
  mprotect(reinterpret_cast<void *>(page), static_cast<size_t>(page_size), prot_from_perms(perms));
  TRPATCH_LOGI("patched known FairGuard dynamic %s syscall at %p",
               exit_nr_name(nr_mov), target);
}

static uintptr_t find_libmygame_base() {
  FILE *fp = fopen("/proc/self/maps", "re");
  if (!fp) {
    return 0;
  }

  char line[1024];
  while (fgets(line, sizeof(line), fp)) {
    if (strstr(line, "/libMyGame.so") == nullptr) {
      continue;
    }

    uintptr_t start = 0;
    uintptr_t end = 0;
    uintptr_t file_offset = 0;
    char perms[5] = {};
    char path[512] = {};
    if (!parse_map_line(line, &start, &end, perms, &file_offset, path)) {
      continue;
    }
    if (perms[0] != 'r') {
      continue;
    }

    const uintptr_t min_offset = kBoolGetOffset;
    const uintptr_t max_offset = kBoolThrowOffset + 4;
    if (min_offset < file_offset) {
      continue;
    }

    uintptr_t target_start = start + (min_offset - file_offset);
    uintptr_t target_end = start + (max_offset - file_offset);
    if (target_start < start || target_end > end) {
      continue;
    }

    fclose(fp);
    return start - file_offset;
  }

  fclose(fp);
  return 0;
}

static bool patch_bool_get(uintptr_t base) {
  uint8_t *target = reinterpret_cast<uint8_t *>(base + kBoolGetOffset);
  const uint8_t *stub = reinterpret_cast<const uint8_t *>(&tr_bool_get_patch_stub);

  if (!is_range_readable(reinterpret_cast<uintptr_t>(target), kPatchSize)) {
    return false;
  }
  if (memcmp(target, stub, kPatchSize) == 0) {
    return true;
  }
  if (memcmp(target, kDecodedPrefix, sizeof(kDecodedPrefix)) != 0) {
    return false;
  }
  if (!make_page_rwx(target, "bool getter")) {
    return false;
  }

  memcpy(target, stub, kPatchSize);
  __builtin___clear_cache(reinterpret_cast<char *>(target), reinterpret_cast<char *>(target + kPatchSize));
  TRPATCH_LOGI("patched nlohmann bool getter at %p", target);
  return true;
}

static void patch_bool_throw(uintptr_t base) {
  uint8_t *target = reinterpret_cast<uint8_t *>(base + kBoolThrowOffset);
  const uint8_t expected[] = {0x03, 0xbb, 0xf7, 0x97};
  const uint8_t branch_to_epilogue[] = {0x69, 0xff, 0xff, 0x17};

  if (!is_range_readable(reinterpret_cast<uintptr_t>(target), sizeof(expected))) {
    return;
  }
  if (memcmp(target, branch_to_epilogue, sizeof(branch_to_epilogue)) == 0) {
    return;
  }
  if (memcmp(target, expected, sizeof(expected)) != 0) {
    return;
  }
  if (!make_page_rwx(target, "bool throw")) {
    return;
  }

  memcpy(target, branch_to_epilogue, sizeof(branch_to_epilogue));
  __builtin___clear_cache(reinterpret_cast<char *>(target), reinterpret_cast<char *>(target + sizeof(branch_to_epilogue)));
  TRPATCH_LOGI("patched bool type_error throw at %p", target);
}

static bool patch_json_guard_callsite(uintptr_t base) {
  uint8_t *target = reinterpret_cast<uint8_t *>(base + kJsonGuardCallsiteOffset);
  const uint8_t expected[] = {
      0x40, 0x23, 0x01, 0x91,
      0x98, 0x8a, 0xed, 0x97,
      0xa0, 0x43, 0x01, 0xb9,
      0x1f, 0x3c, 0x00, 0x71,
  };
  const uint8_t direct_offline_miss[] = {
      0x00, 0x00, 0x80, 0x12,
      0xa0, 0x43, 0x01, 0xb9,
      0x1f, 0x3c, 0x00, 0x71,
      0x1f, 0x20, 0x03, 0xd5,
  };

  if (!is_range_readable(reinterpret_cast<uintptr_t>(target), sizeof(expected))) {
    return false;
  }
  if (memcmp(target, direct_offline_miss, sizeof(direct_offline_miss)) == 0) {
    return true;
  }
  if (memcmp(target, expected, sizeof(expected)) != 0) {
    return false;
  }
  if (!make_page_rwx(target, "json guard")) {
    return false;
  }

  memcpy(target, direct_offline_miss, sizeof(direct_offline_miss));
  __builtin___clear_cache(reinterpret_cast<char *>(target),
                          reinterpret_cast<char *>(target + sizeof(direct_offline_miss)));
  TRPATCH_LOGI("patched guarded json parser call at %p -> offline miss", target);
  return true;
}

static void patch_json_read_func(uintptr_t base) {
  uint8_t *target = reinterpret_cast<uint8_t *>(base + kJsonReadFuncOffset);
  const uint8_t return_miss[] = {
      0x00, 0x00, 0x80, 0x12,
      0xc0, 0x03, 0x5f, 0xd6,
  };

  if (!is_range_readable(reinterpret_cast<uintptr_t>(target), sizeof(return_miss))) {
    return;
  }
  if (memcmp(target, return_miss, sizeof(return_miss)) == 0) {
    return;
  }
  if (!make_page_rwx(target, "json read helper")) {
    return;
  }

  memcpy(target, return_miss, sizeof(return_miss));
  __builtin___clear_cache(reinterpret_cast<char *>(target),
                          reinterpret_cast<char *>(target + sizeof(return_miss)));
  TRPATCH_LOGI("patched json read helper at %p -> miss", target);
}

static void patch_json_invalid_type_read(uintptr_t base) {
  uint8_t *target = reinterpret_cast<uint8_t *>(base + kJsonInvalidTypeReadOffset);
  const uint8_t expected[] = {0x60, 0x42, 0x40, 0xb9};
  const uint8_t mov_type_empty[] = {0x00, 0x00, 0x80, 0x52};

  if (!is_range_readable(reinterpret_cast<uintptr_t>(target), sizeof(expected))) {
    return;
  }
  if (memcmp(target, mov_type_empty, sizeof(mov_type_empty)) == 0) {
    return;
  }
  if (memcmp(target, expected, sizeof(expected)) != 0) {
    return;
  }
  if (!make_page_rwx(target, "json type read")) {
    return;
  }

  memcpy(target, mov_type_empty, sizeof(mov_type_empty));
  __builtin___clear_cache(reinterpret_cast<char *>(target), reinterpret_cast<char *>(target + sizeof(mov_type_empty)));
  TRPATCH_LOGI("patched json invalid type read at %p", target);
}

static void patch_json_invalid_meta_read(uintptr_t base) {
  uint8_t *target = reinterpret_cast<uint8_t *>(base + kJsonInvalidMetaReadOffset);
  const uint8_t expected[] = {0x60, 0xc6, 0x40, 0xb9};
  const uint8_t mov_zero[] = {0x00, 0x00, 0x80, 0x52};

  if (!is_range_readable(reinterpret_cast<uintptr_t>(target), sizeof(expected))) {
    return;
  }
  if (memcmp(target, mov_zero, sizeof(mov_zero)) == 0) {
    return;
  }
  if (memcmp(target, expected, sizeof(expected)) != 0) {
    return;
  }
  if (!make_page_rwx(target, "json meta read")) {
    return;
  }

  memcpy(target, mov_zero, sizeof(mov_zero));
  __builtin___clear_cache(reinterpret_cast<char *>(target), reinterpret_cast<char *>(target + sizeof(mov_zero)));
  TRPATCH_LOGI("patched json invalid meta read at %p", target);
}

static void patch_json_invalid_error_arg_read(uintptr_t base) {
  uint8_t *target = reinterpret_cast<uint8_t *>(base + kJsonInvalidErrorArgReadOffset);
  const uint8_t expected[] = {0x61, 0x32, 0x40, 0xf9};
  const uint8_t mov_x1_zero[] = {0xe1, 0x03, 0x1f, 0xaa};

  if (!is_range_readable(reinterpret_cast<uintptr_t>(target), sizeof(expected))) {
    return;
  }
  if (memcmp(target, mov_x1_zero, sizeof(mov_x1_zero)) == 0) {
    return;
  }
  if (memcmp(target, expected, sizeof(expected)) != 0) {
    return;
  }
  if (!make_page_rwx(target, "json error arg read")) {
    return;
  }

  memcpy(target, mov_x1_zero, sizeof(mov_x1_zero));
  __builtin___clear_cache(reinterpret_cast<char *>(target), reinterpret_cast<char *>(target + sizeof(mov_x1_zero)));
  TRPATCH_LOGI("patched json invalid error arg read at %p", target);
}

static void *patch_thread(void *) {
  for (int i = 0; i < 1200; ++i) {
    patch_known_fairguard_exit();
    if ((i < 300 && (i % 5) == 0) || (i >= 300 && (i % 40) == 0)) {
      patch_direct_exit_syscalls_safe();
    }

    uintptr_t base = find_libmygame_base();
    if (base != 0) {
      patch_bool_get(base);
      patch_bool_throw(base);
      patch_json_read_func(base);
      patch_json_guard_callsite(base);
      patch_json_invalid_type_read(base);
      patch_json_invalid_meta_read(base);
      patch_json_invalid_error_arg_read(base);
    }
    usleep(i < 1000 ? 5 * 1000 : 50 * 1000);
  }

  TRPATCH_LOGI("patch monitor finished");
  return nullptr;
}

#endif

extern "C" jint JNI_OnLoad(JavaVM *, void *) {
#if defined(__aarch64__)
  pthread_t thread;
  if (pthread_create(&thread, nullptr, patch_thread, nullptr) == 0) {
    pthread_detach(thread);
    TRPATCH_LOGI("patch thread started");
  } else {
    TRPATCH_LOGE("failed to start patch thread");
  }
#else
  TRPATCH_LOGI("no-op on non-arm64 ABI");
#endif
  return JNI_VERSION_1_6;
}
