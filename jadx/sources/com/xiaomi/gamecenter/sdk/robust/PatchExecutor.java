package com.xiaomi.gamecenter.sdk.robust;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import android.util.Log;
import com.xiaomi.gamecenter.sdk.robust.bean.Patch;
import com.xiaomi.gamecenter.sdk.robust.utils.RsaDecryptUtils;
import com.xiaomi.onetrack.util.d$$ExternalSyntheticApiModelOutline0;
import dalvik.system.DexClassLoader;
import java.io.File;
import java.lang.reflect.Field;
import java.nio.ByteBuffer;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class PatchExecutor extends Thread {
    private static final String ROBUST_PATCH_CACHE_DIR = "patch_cache";
    protected Context context;
    protected PatchManipulate patchManipulate;
    protected RobustCallBack robustCallBack;

    public PatchExecutor(Context context, PatchManipulate patchManipulate, RobustCallBack robustCallBack) {
        this.context = context.getApplicationContext();
        this.patchManipulate = patchManipulate;
        this.robustCallBack = robustCallBack;
    }

    private static File getPatchCacheDirPath(Context context, String str) {
        File dir = context.getDir(ROBUST_PATCH_CACHE_DIR + str, 0);
        if (!dir.exists()) {
            dir.mkdir();
        }
        return dir;
    }

    protected void applyPatchList(List<Patch> list) {
        StringBuilder sb;
        boolean zPatch;
        if (list == null || list.isEmpty()) {
            return;
        }
        Log.d("robust", " patchManipulate list size is " + list.size());
        for (Patch patch : list) {
            if (patch.isAppliedSuccess()) {
                sb = new StringBuilder("p.isAppliedSuccess() skip ");
                sb.append(patch.getLocalPath());
            } else if (this.patchManipulate.ensurePatchExist(patch)) {
                boolean z = false;
                try {
                    zPatch = patch(this.context, patch);
                } catch (Throwable th) {
                    this.robustCallBack.exceptionNotify(th, "class:PatchExecutor method:applyPatchList line:69");
                    zPatch = false;
                }
                if (zPatch) {
                    z = true;
                    patch.setAppliedSuccess(true);
                }
                this.robustCallBack.onPatchApplied(z, patch);
                sb = new StringBuilder("patch LocalPath:");
                sb.append(patch.getLocalPath());
                sb.append(",apply result ");
                sb.append(zPatch);
            }
            Log.d("robust", sb.toString());
        }
    }

    protected List<Patch> fetchPatchList() {
        return this.patchManipulate.fetchPatchList(this.context);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r8v15 */
    /* JADX WARN: Type inference failed for: r8v16, types: [int] */
    /* JADX WARN: Type inference failed for: r8v28 */
    protected boolean patch(Context context, Patch patch) {
        ClassLoader classLoader;
        PatchesInfo patchesInfo;
        boolean z;
        Object obj;
        Class<?> clsLoadClass;
        Field[] declaredFields;
        Field field;
        Object objNewInstance;
        RobustCallBack robustCallBack;
        String str;
        String str2;
        ClassLoader dexClassLoader;
        boolean z2 = false;
        if (this.patchManipulate.verifyPatch(context, patch)) {
            Object obj2 = null;
            try {
                File file = new File(context.getFilesDir() + File.separator + "patch_dex.dex");
                File file2 = new File(patch.getTempPath());
                if (Build.VERSION.SDK_INT >= 26) {
                    ByteBuffer byteBufferDecryptPatchFile = RsaDecryptUtils.decryptPatchFile(file2, null);
                    d$$ExternalSyntheticApiModelOutline0.m87m();
                    dexClassLoader = d$$ExternalSyntheticApiModelOutline0.m(byteBufferDecryptPatchFile, PatchesInfo.class.getClassLoader());
                } else {
                    RsaDecryptUtils.decryptPatchFile(file2, file);
                    dexClassLoader = new DexClassLoader(file.getAbsolutePath(), getPatchCacheDirPath(context, patch.getName() + patch.getMd5()).getAbsolutePath(), null, PatchExecutor.class.getClassLoader());
                }
                classLoader = dexClassLoader;
            } catch (Throwable th) {
                th.printStackTrace();
                classLoader = null;
            }
            if (classLoader == null) {
                return false;
            }
            try {
                Log.d("robust", "patch patch_info_name:" + patch.getPatchesInfoImplClassFullName());
                patchesInfo = (PatchesInfo) classLoader.loadClass(patch.getPatchesInfoImplClassFullName()).newInstance();
            } catch (Throwable th2) {
                Log.e("robust", "patch failed 188 ", th2);
                patchesInfo = null;
            }
            if (patchesInfo != null) {
                List<PatchedClassInfo> patchedClassesInfo = patchesInfo.getPatchedClassesInfo();
                if (patchedClassesInfo == null || patchedClassesInfo.isEmpty()) {
                    return true;
                }
                boolean z3 = false;
                for (PatchedClassInfo patchedClassInfo : patchedClassesInfo) {
                    String str3 = patchedClassInfo.patchedClassName;
                    String str4 = patchedClassInfo.patchClassName;
                    if (TextUtils.isEmpty(str3) || TextUtils.isEmpty(str4)) {
                        z = z2;
                        obj = obj2;
                        this.robustCallBack.logNotify("patchedClasses or patchClassName is empty, patch info:id = " + patch.getName() + ",md5 = " + patch.getMd5(), "class:PatchExecutor method:patch line:131");
                        obj2 = obj;
                        z2 = z;
                    } else {
                        Log.d("robust", "current path:" + str3);
                        try {
                            try {
                                clsLoadClass = classLoader.loadClass(str3.trim());
                                declaredFields = clsLoadClass.getDeclaredFields();
                                z = z2;
                            } catch (ClassNotFoundException unused) {
                                obj2 = obj2;
                                z2 = z2;
                                z3 = true;
                            }
                            try {
                                StringBuilder sb = new StringBuilder();
                                try {
                                    sb.append("oldClass :");
                                    sb.append(clsLoadClass);
                                    sb.append("     fields ");
                                    sb.append(declaredFields.length);
                                    Log.d("robust", sb.toString());
                                    int length = declaredFields.length;
                                    ?? r8 = z;
                                    while (true) {
                                        if (r8 >= length) {
                                            field = null;
                                            break;
                                        }
                                        Field field2 = declaredFields[r8];
                                        int i = length;
                                        if (TextUtils.equals(field2.getType().getCanonicalName(), ChangeQuickRedirect.class.getCanonicalName()) && TextUtils.equals(field2.getDeclaringClass().getCanonicalName(), clsLoadClass.getCanonicalName())) {
                                            field = field2;
                                            break;
                                        }
                                        length = i;
                                        r8++;
                                    }
                                    if (field == null) {
                                        this.robustCallBack.logNotify("changeQuickRedirectField  is null, patch info:id = " + patch.getName() + ",md5 = " + patch.getMd5(), "class:PatchExecutor method:patch line:147");
                                        Log.d("robust", "current path:" + str3 + " something wrong !! can  not find:ChangeQuickRedirect in" + str4);
                                        obj = null;
                                    } else {
                                        Log.d("robust", "current path:" + str3 + " find:ChangeQuickRedirect " + str4);
                                        try {
                                            objNewInstance = classLoader.loadClass(str4).newInstance();
                                            field.setAccessible(true);
                                            obj = null;
                                        } catch (Throwable th3) {
                                            th = th3;
                                            obj = null;
                                        }
                                        try {
                                            field.set(null, objNewInstance);
                                            Log.d("robust", "changeQuickRedirectField set success " + str4);
                                        } catch (Throwable th4) {
                                            th = th4;
                                            try {
                                                Log.e("robust", "patch failed! ");
                                                this.robustCallBack.exceptionNotify(th, "class:PatchExecutor method:patch line:163");
                                            } catch (Throwable unused2) {
                                                Log.e("robust", "patch failed! ");
                                            }
                                        }
                                    }
                                } catch (Throwable unused3) {
                                    obj = null;
                                }
                            } catch (Throwable unused4) {
                                obj = obj2;
                                Log.e("robust", "patch failed! ");
                                obj2 = obj;
                                z2 = z;
                            }
                        } catch (Throwable unused5) {
                            z = z2;
                        }
                        obj2 = obj;
                        z2 = z;
                    }
                }
                boolean z4 = z2;
                Log.d("robust", "patch finished ");
                if (z3) {
                    return z4;
                }
                return true;
            }
            robustCallBack = this.robustCallBack;
            str = "patchesInfo is null, patch info:id = " + patch.getName() + ",md5 = " + patch.getMd5();
            str2 = "class:PatchExecutor method:patch line:114";
        } else {
            robustCallBack = this.robustCallBack;
            str = "verifyPatch failure, patch info:id = " + patch.getName() + ",md5 = " + patch.getMd5();
            str2 = "class:PatchExecutor method:patch line:107";
        }
        robustCallBack.logNotify(str, str2);
        return false;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public void run() {
        try {
            applyPatchList(fetchPatchList());
        } catch (Throwable th) {
            Log.e("robust", "PatchExecutor run", th);
            this.robustCallBack.exceptionNotify(th, "class:PatchExecutor,method:run,line:36");
        }
    }
}
