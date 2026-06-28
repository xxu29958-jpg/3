package com.xiaomi.gamecenter.sdk.robust;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import android.util.Log;
import com.xiaomi.gamecenter.sdk.robust.bean.MiPatch;
import com.xiaomi.gamecenter.sdk.robust.bean.PatchResult;
import com.xiaomi.gamecenter.sdk.robust.network.Connection;
import com.xiaomi.gamecenter.sdk.robust.report.OneTrackImpl;
import com.xiaomi.gamecenter.sdk.robust.utils.PatchReportUtils;
import com.xiaomi.gamecenter.sdk.robust.utils.PatchUtils;
import com.xiaomi.gamecenter.sdk.robust.utils.RsaDecryptUtils;
import com.xiaomi.gamecenter.sdk.robust.utils.SharedPreferenceUtils;
import com.xiaomi.onetrack.util.d$$ExternalSyntheticApiModelOutline0;
import dalvik.system.DexClassLoader;
import java.io.File;
import java.lang.reflect.Field;
import java.nio.ByteBuffer;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.SynchronousQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class MiPatchManager {
    public static final String TAG = "MiPatchManager";
    private MiPatchCallback callback;
    private Context context;
    private File patchDexOutFolder;
    private File patchFolder;
    private File patchSourceFolder;
    private MiPatchInfoProvider provider;
    private final AtomicInteger threadNum = new AtomicInteger();
    private final ExecutorService patchExecutor = new ThreadPoolExecutor(0, Integer.MAX_VALUE, 60, TimeUnit.SECONDS, new SynchronousQueue(), new ThreadFactory() { // from class: com.xiaomi.gamecenter.sdk.robust.MiPatchManager.1
        @Override // java.util.concurrent.ThreadFactory
        public Thread newThread(Runnable runnable) {
            return new Thread(runnable, "patch-" + MiPatchManager.this.threadNum.getAndIncrement());
        }
    });

    private void deleteAllTemFiles(MiPatch miPatch) {
        if (miPatch == null) {
            return;
        }
        File patchSourceFile = getPatchSourceFile(miPatch);
        if (patchSourceFile.exists()) {
            patchSourceFile.delete();
        }
        File patchFile = getPatchFile(miPatch);
        if (patchFile.exists()) {
            patchFile.delete();
        }
        File patchDexOutFolder = getPatchDexOutFolder(miPatch);
        if (patchDexOutFolder.exists()) {
            patchDexOutFolder.delete();
        }
    }

    private File getFolder(String str) {
        File file = new File(str);
        if (!file.exists()) {
            file.mkdirs();
        }
        return file;
    }

    private File getPatchDexOutFolder(MiPatch miPatch) {
        File file = new File(this.patchDexOutFolder, miPatch.md5);
        if (!file.exists()) {
            file.mkdirs();
        }
        return file;
    }

    private File getPatchFile(MiPatch miPatch) {
        return new File(this.patchFolder, miPatch.getFileName());
    }

    private MiPatch getPatchInfo(String str, boolean z) {
        String strOptString;
        try {
            JSONObject jSONObject = new JSONObject(str);
            MiPatch miPatch = new MiPatch();
            miPatch.fixPackageUrl = jSONObject.optString("fixPackageUrl");
            miPatch.md5 = jSONObject.optString("md5");
            if (z) {
                strOptString = jSONObject.optString("patchClassFullName") + ".PatchesInfoImpl";
            } else {
                strOptString = jSONObject.optString("patchClassFullName");
            }
            miPatch.patchClassFullName = strOptString;
            miPatch.targetVersion = jSONObject.optString("targetVersion");
            miPatch.patchId = jSONObject.optInt("strategyId");
            return miPatch;
        } catch (Exception unused) {
            return null;
        }
    }

    private File getPatchSourceFile(MiPatch miPatch) {
        return new File(this.patchSourceFolder, miPatch.getFileName());
    }

    private ClassLoader loadPatch(MiPatch miPatch, File file) {
        log("loadPatch start " + miPatch.md5);
        try {
            if (Build.VERSION.SDK_INT >= 26) {
                log("loadPatch with InMemoryDexClassLoader");
                ByteBuffer byteBufferDecryptPatchFile = RsaDecryptUtils.decryptPatchFile(file, null);
                d$$ExternalSyntheticApiModelOutline0.m87m();
                return d$$ExternalSyntheticApiModelOutline0.m(byteBufferDecryptPatchFile, PatchesInfo.class.getClassLoader());
            }
            File patchFile = getPatchFile(miPatch);
            if (!patchFile.exists()) {
                log("decrypt patch file to " + patchFile.getAbsolutePath());
                RsaDecryptUtils.decryptPatchFile(file, patchFile);
            }
            log("loadPatch with DexClassLoader");
            return new DexClassLoader(patchFile.getAbsolutePath(), getPatchDexOutFolder(miPatch).getAbsolutePath(), null, PatchExecutor.class.getClassLoader());
        } catch (Throwable th) {
            log("load patch file failed " + Log.getStackTraceString(th));
            return null;
        }
    }

    private void onPatchFileLoadFail(String str, int i) {
        log("classLoader is null, return");
        MiPatchCallback miPatchCallback = this.callback;
        if (miPatchCallback != null) {
            miPatchCallback.onPatchFileEnd(false, str);
        }
        reportByWorkThread(118, i);
    }

    private void onPatchFileStart(int i) {
        MiPatchCallback miPatchCallback = this.callback;
        if (miPatchCallback != null) {
            miPatchCallback.onPatchFileStart();
        }
        reportByWorkThread(MiPatchConstants.MI_PATCH_FILE_START, i);
    }

    private void onPatchLocalStart() {
        MiPatchCallback miPatchCallback = this.callback;
        if (miPatchCallback != null) {
            miPatchCallback.onMiPatchLocalStart();
        }
        reportByWorkThread(103, 0);
    }

    private void onPatchRemoteEnd(PatchResult patchResult) {
        MiPatchCallback miPatchCallback = this.callback;
        if (miPatchCallback != null) {
            miPatchCallback.onMiPatchRemoteEnd(patchResult.result, patchResult.msg);
        }
        reportByWorkThread(patchResult.result ? 107 : 108, patchResult.patchId);
    }

    private void onPatchRemoteStart() {
        MiPatchCallback miPatchCallback = this.callback;
        if (miPatchCallback != null) {
            miPatchCallback.onMiPatchRemoteStart();
        }
        reportByWorkThread(106, 0);
    }

    private void onPatchStart() {
        MiPatchCallback miPatchCallback = this.callback;
        if (miPatchCallback != null) {
            miPatchCallback.onMiPatchStart();
        }
        reportByWorkThread(101, 0);
    }

    private void onnPatchEnd(boolean z, String str, int i) {
        MiPatchCallback miPatchCallback = this.callback;
        if (miPatchCallback != null) {
            miPatchCallback.onMiPatchEnd(z, str);
        }
        reportByWorkThread(z ? 102 : 121, i);
    }

    private String patch2Json(MiPatch miPatch) {
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("fixPackageUrl", miPatch.fixPackageUrl);
            jSONObject.put("md5", miPatch.md5);
            jSONObject.put("patchClassFullName", miPatch.patchClassFullName);
            jSONObject.put("targetVersion", miPatch.targetVersion);
            return jSONObject.toString();
        } catch (JSONException unused) {
            return null;
        }
    }

    private PatchResult patchFile(MiPatch miPatch) {
        ClassLoader classLoaderLoadPatch;
        String str;
        StringBuilder sb;
        Field field;
        if (miPatch == null) {
            return new PatchResult();
        }
        log("patchFile start : " + miPatch.md5);
        PatchResult patchResult = new PatchResult();
        onPatchFileStart(miPatch.patchId);
        File patchSourceFile = getPatchSourceFile(miPatch);
        if (patchSourceFile.exists()) {
            String strFile2MD5 = PatchUtils.file2MD5(patchSourceFile);
            if (!TextUtils.equals(strFile2MD5, miPatch.md5)) {
                log("patch source not match, file md5 is :" + strFile2MD5);
                patchResult.msg = "md5 not match";
                this.callback.onPatchFileEnd(patchResult.result, patchResult.msg);
                reportByWorkThread(MiPatchConstants.MI_PATCH_FILE_END_FAIL_MD5, miPatch.patchId);
                return patchResult;
            }
            classLoaderLoadPatch = loadPatch(miPatch, patchSourceFile);
        } else {
            classLoaderLoadPatch = null;
        }
        if (classLoaderLoadPatch == null) {
            patchResult.msg = "load dex failed";
            onPatchFileLoadFail(patchResult.msg, miPatch.patchId);
            return patchResult;
        }
        try {
            log("patch patch_info_name:" + miPatch.getPatchClassFullName());
            Class<?> clsLoadClass = classLoaderLoadPatch.loadClass(miPatch.getPatchClassFullName());
            log("patchesInfoClass:" + clsLoadClass.getName());
            PatchesInfo patchesInfo = (PatchesInfo) clsLoadClass.newInstance();
            log("patchesInfo:" + patchesInfo.getPatchedClassesInfo().size());
            List<PatchedClassInfo> patchedClassesInfo = patchesInfo.getPatchedClassesInfo();
            if (patchedClassesInfo == null || patchedClassesInfo.isEmpty()) {
                log("patchedClasses is null");
                patchResult.msg = "patchedClasses is null";
                this.callback.onPatchFileEnd(patchResult.result, patchResult.msg);
                reportByWorkThread(120, miPatch.patchId);
                return patchResult;
            }
            for (PatchedClassInfo patchedClassInfo : patchedClassesInfo) {
                String str2 = patchedClassInfo.patchedClassName;
                String str3 = patchedClassInfo.patchClassName;
                if (TextUtils.isEmpty(str2) || TextUtils.isEmpty(str3)) {
                    str = "patchedClasses or patchClassName is empty";
                    log(str);
                } else {
                    log("current path:" + str2);
                    try {
                        try {
                            Class<?> clsLoadClass2 = classLoaderLoadPatch.loadClass(str2.trim());
                            Field[] declaredFields = clsLoadClass2.getDeclaredFields();
                            log("oldClass :" + clsLoadClass2 + "     fields " + declaredFields.length);
                            int length = declaredFields.length;
                            int i = 0;
                            while (true) {
                                if (i >= length) {
                                    field = null;
                                    break;
                                }
                                field = declaredFields[i];
                                if (TextUtils.equals(field.getType().getCanonicalName(), ChangeQuickRedirect.class.getCanonicalName()) && TextUtils.equals(field.getDeclaringClass().getCanonicalName(), clsLoadClass2.getCanonicalName())) {
                                    break;
                                }
                                i++;
                            }
                            if (field == null) {
                                log("current path:" + str2 + " something wrong !! can  not find:ChangeQuickRedirect in" + str3);
                            } else {
                                log("current path:" + str2 + " find:ChangeQuickRedirect " + str3);
                                try {
                                    Object objNewInstance = classLoaderLoadPatch.loadClass(str3).newInstance();
                                    field.setAccessible(true);
                                    try {
                                        field.set(null, objNewInstance);
                                        log("changeQuickRedirectField set success " + str3);
                                    } catch (Throwable th) {
                                        th = th;
                                        try {
                                            sb = new StringBuilder();
                                            sb.append("patch failed! ");
                                            sb.append(Log.getStackTraceString(th));
                                            log(sb.toString());
                                        } catch (Throwable th2) {
                                            th = th2;
                                            str = "patch failed! " + Log.getStackTraceString(th);
                                            log(str);
                                        }
                                    }
                                } catch (Throwable th3) {
                                    th = th3;
                                }
                            }
                        } catch (Throwable th4) {
                            th = th4;
                            str = "patch failed! " + Log.getStackTraceString(th);
                            log(str);
                        }
                    } catch (ClassNotFoundException e) {
                        sb = new StringBuilder();
                        sb.append("patch failed ");
                        sb.append(Log.getStackTraceString(e));
                    }
                }
            }
            log("patch finished ");
            patchResult.result = true;
            patchResult.msg = "patch finished";
            this.callback.onPatchFileEnd(true, patchResult.msg);
            reportByWorkThread(MiPatchConstants.MI_PATCH_FILE_END_SUCCESS, miPatch.patchId);
            return patchResult;
        } catch (Throwable th5) {
            log("patch failed 188 " + Log.getStackTraceString(th5));
            patchResult.msg = "load class failed";
            this.callback.onPatchFileEnd(patchResult.result, patchResult.msg);
            reportByWorkThread(119, miPatch.patchId);
            return patchResult;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void patchLocal() {
        MiPatch patchInfo;
        log("start patch local");
        onPatchStart();
        String str = SharedPreferenceUtils.get(this.context, "patch_info_cache_" + this.provider.getAppId());
        boolean z = false;
        String str2 = "";
        int i = -1;
        if (TextUtils.isEmpty(str)) {
            patchInfo = null;
        } else {
            log("cached patch info : " + str);
            onPatchLocalStart();
            patchInfo = getPatchInfo(str, false);
            if (patchInfo != null) {
                if (TextUtils.equals(patchInfo.targetVersion, this.provider.getVersionCode())) {
                    log("patch.targetVersion : " + patchInfo.targetVersion + " continue ");
                    PatchResult patchResultPatchFile = patchFile(patchInfo);
                    z = patchResultPatchFile.result;
                    str2 = patchResultPatchFile.msg;
                    i = patchResultPatchFile.patchId;
                    this.callback.onMiPatchLocalEnd(patchResultPatchFile.result, patchResultPatchFile.msg);
                    reportByWorkThread(z ? 104 : 105, patchInfo.patchId);
                } else {
                    log("version not matched : delete local cache");
                    SharedPreferenceUtils.remove(this.context, "patch_info_cache_" + this.provider.getAppId());
                    deleteAllTemFiles(patchInfo);
                }
            }
        }
        onPatchRemoteStart();
        PatchResult patchResultPatchRemote = patchRemote(patchInfo);
        onPatchRemoteEnd(patchResultPatchRemote);
        if (!z) {
            z = patchResultPatchRemote.result;
            str2 = patchResultPatchRemote.msg;
            i = patchResultPatchRemote.patchId;
        }
        onnPatchEnd(z, str2, i);
        this.patchExecutor.shutdown();
    }

    private PatchResult patchRemote(MiPatch miPatch) {
        String str;
        PatchResult patchResult = new PatchResult();
        String serverUrl = PatchUtils.getServerUrl(this.provider.isTestEnvironment());
        MiPatchInfoProvider miPatchInfoProvider = this.provider;
        if ((miPatchInfoProvider instanceof MiPatchInfoProviderV2) && ((MiPatchInfoProviderV2) miPatchInfoProvider).needChangeHttpHost()) {
            log("before url domain mapping url : " + serverUrl);
            serverUrl = ((MiPatchInfoProviderV2) this.provider).getUrlWithDomainMapping(serverUrl);
            log("after url domain mapping url : " + serverUrl);
        }
        this.callback.onPatchRequestStart();
        reportByWorkThread(109, 0);
        Connection connection = new Connection(serverUrl);
        log("start patch remote : " + serverUrl);
        connection.addParamterMap(PatchUtils.getRequestParams(this.context, this.provider), this.callback);
        String strExecute = connection.execute();
        this.callback.onPatchRequestEnd(connection.mResponseCode == 200, "" + connection.mResponseCode);
        log("patch remote url : " + connection.mUrlString);
        log("patch remote responseCode : " + connection.mResponseCode);
        log("patch remote response : " + strExecute);
        if (connection.mResponseCode == 200) {
            MiPatch patchInfo = getPatchInfo(strExecute, true);
            if (patchInfo == null) {
                patchResult.msg = "patch parse error";
                reportByWorkThread(400);
                log(patchResult.msg);
                return patchResult;
            }
            patchResult.patchId = patchInfo.patchId;
            if (patchInfo.isValidate()) {
                reportByWorkThread(110, patchInfo.patchId);
                PatchProxy.setDisablePatch(false);
                if (miPatch != null && TextUtils.equals(patchInfo.md5, miPatch.md5) && getPatchSourceFile(patchInfo).exists()) {
                    patchResult.result = true;
                    str = "patch file already exists";
                } else {
                    File patchSourceFile = getPatchSourceFile(patchInfo);
                    log("start download patch from : " + patchInfo.fixPackageUrl);
                    this.callback.onPatchDownloadStart();
                    reportByWorkThread(MiPatchConstants.MI_PATCH_DOWNLOAD_START, patchInfo.patchId);
                    Connection connection2 = new Connection(patchInfo.fixPackageUrl);
                    int iRequestFile = connection2.requestFile(patchSourceFile);
                    log("downloadConnection responseCode : " + connection2.mResponseCode);
                    if (iRequestFile == 200 && patchSourceFile.exists()) {
                        this.callback.onPatchDownloadEnd(true, "");
                        reportByWorkThread(MiPatchConstants.MI_PATCH_DOWNLOAD_END_SUCCESS, patchInfo.patchId);
                        if (TextUtils.equals(patchInfo.targetVersion, this.provider.getVersionCode())) {
                            PatchResult patchResultPatchFile = patchFile(patchInfo);
                            if (patchResultPatchFile.result) {
                                SharedPreferenceUtils.set(this.context, "patch_info_cache_" + this.provider.getAppId(), patch2Json(patchInfo));
                                if (miPatch != null) {
                                    deleteAllTemFiles(miPatch);
                                }
                            }
                            return patchResultPatchFile;
                        }
                        log("patch.targetVersion : " + patchInfo.targetVersion + " && provider.getVersionCode() : " + this.provider.getVersionCode());
                        str = "patch version not matched";
                    } else {
                        this.callback.onPatchDownloadEnd(false, "" + iRequestFile);
                        reportByWorkThread(MiPatchConstants.MI_PATCH_DOWNLOAD_END_FAIL, patchInfo.patchId);
                        str = "download patch failed";
                    }
                }
            } else {
                PatchProxy.setDisablePatch(true);
                SharedPreferenceUtils.remove(this.context, "patch_info_cache_" + this.provider.getAppId());
                deleteAllTemFiles(miPatch);
                str = "patch info is not validate";
            }
        } else {
            reportByWorkThread(111, 0);
            str = "request patch info failed";
        }
        patchResult.msg = str;
        log(patchResult.msg);
        return patchResult;
    }

    private void reportByWorkThread(int i) {
        PatchReportUtils.reportByWorkThread(i, this.provider);
    }

    private void reportByWorkThread(int i, int i2) {
        PatchReportUtils.reportByWorkThread(i, i2, this.provider);
    }

    public void init(Context context, MiPatchInfoProvider miPatchInfoProvider, MiPatchCallback miPatchCallback) {
        if (context == null || miPatchInfoProvider == null || miPatchCallback == null) {
            log("init params should not be null");
            return;
        }
        this.context = context.getApplicationContext();
        this.callback = miPatchCallback;
        this.provider = miPatchInfoProvider;
        if (context.getPackageName().equals(PatchUtils.getCurrentProcessName(context))) {
            log("start patch : " + context.getPackageName());
            MiPatchInfoProvider miPatchInfoProvider2 = this.provider;
            OneTrackImpl.init(context, miPatchInfoProvider2 instanceof MiPatchInfoProviderV2 ? ((MiPatchInfoProviderV2) miPatchInfoProvider2).canReadOaid() : true);
            String str = context.getCacheDir().getAbsoluteFile() + File.separator + TAG;
            this.patchSourceFolder = getFolder(str + File.separator + "download");
            this.patchFolder = getFolder(str + File.separator + "patch");
            this.patchDexOutFolder = getFolder(str + File.separator + "patch_out");
            this.patchExecutor.execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.robust.MiPatchManager$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.patchLocal();
                }
            });
        }
    }

    public void log(String str) {
        MiPatchCallback miPatchCallback = this.callback;
        if (miPatchCallback != null) {
            miPatchCallback.log(TAG, str);
        }
    }
}
