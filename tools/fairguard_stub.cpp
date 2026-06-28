#include <jni.h>
#include <android/log.h>

namespace {
constexpr const char* kTag = "FairGuardStub";
}

extern "C" JNIEXPORT jint JNI_OnLoad(JavaVM*, void*) {
  __android_log_print(ANDROID_LOG_INFO, kTag, "stub JNI_OnLoad");
  return JNI_VERSION_1_6;
}

extern "C" __attribute__((visibility("default"))) int fairguard_stub_anchor() {
  return 0;
}
