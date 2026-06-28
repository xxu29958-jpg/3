package com.xiaomi.gamecenter.sdk.hy.dj.utils;

import android.content.Context;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.utils.RSASignature;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;

/* JADX INFO: loaded from: classes3.dex */
public class FileUtil {
    public static ChangeQuickRedirect changeQuickRedirect;

    /* JADX WARN: Removed duplicated region for block: B:30:0x0074 A[EXC_TOP_SPLITTER, PHI: r0 r1
  0x0074: PHI (r0v4 java.lang.String) = (r0v2 java.lang.String), (r0v5 java.lang.String) binds: [B:18:0x0078, B:15:0x0072] A[DONT_GENERATE, DONT_INLINE]
  0x0074: PHI (r1v4 java.io.InputStream) = (r1v3 java.io.InputStream), (r1v5 java.io.InputStream) binds: [B:18:0x0078, B:15:0x0072] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.lang.String a(android.content.Context r9) {
        /*
            r0 = 1
            java.lang.Object[] r1 = new java.lang.Object[r0]
            r8 = 0
            r1[r8] = r9
            com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect r3 = com.xiaomi.gamecenter.sdk.hy.dj.utils.FileUtil.changeQuickRedirect
            java.lang.Class[] r6 = new java.lang.Class[r0]
            java.lang.Class<android.content.Context> r2 = android.content.Context.class
            r6[r8] = r2
            java.lang.Class<java.lang.String> r7 = java.lang.String.class
            r2 = 0
            r4 = 1
            r5 = 809(0x329, float:1.134E-42)
            com.xiaomi.gamecenter.sdk.robust.PatchProxyResult r1 = com.xiaomi.gamecenter.sdk.robust.PatchProxy.proxy(r1, r2, r3, r4, r5, r6, r7)
            boolean r2 = r1.isSupported
            if (r2 == 0) goto L21
            java.lang.Object r9 = r1.result
            java.lang.String r9 = (java.lang.String) r9
            return r9
        L21:
            r1 = 0
            java.lang.String r2 = "com.xiaomi.gamecenter.channel.v1reader.ChannelUtil"
            java.lang.Class r2 = java.lang.Class.forName(r2)     // Catch: java.lang.Throwable -> L46
            java.lang.String r3 = "readChannelId"
            java.lang.Class[] r4 = new java.lang.Class[r0]     // Catch: java.lang.Throwable -> L46
            java.lang.Class<android.content.Context> r5 = android.content.Context.class
            r4[r8] = r5     // Catch: java.lang.Throwable -> L46
            java.lang.reflect.Method r2 = r2.getMethod(r3, r4)     // Catch: java.lang.Throwable -> L46
            r2.setAccessible(r0)     // Catch: java.lang.Throwable -> L46
            java.lang.Object[] r0 = new java.lang.Object[r0]     // Catch: java.lang.Throwable -> L46
            r0[r8] = r9     // Catch: java.lang.Throwable -> L46
            java.lang.Object r0 = r2.invoke(r1, r0)     // Catch: java.lang.Throwable -> L46
            boolean r2 = r0 instanceof java.lang.String     // Catch: java.lang.Throwable -> L46
            if (r2 == 0) goto L46
            java.lang.String r0 = (java.lang.String) r0     // Catch: java.lang.Throwable -> L46
            goto L47
        L46:
            r0 = r1
        L47:
            boolean r2 = android.text.TextUtils.isEmpty(r0)
            if (r2 == 0) goto L7b
            android.content.res.AssetManager r9 = r9.getAssets()     // Catch: java.lang.Throwable -> L78
            java.lang.String r2 = "meng.sdk.dat"
            java.io.InputStream r1 = r9.open(r2)     // Catch: java.lang.Throwable -> L78
            int r9 = r1.available()     // Catch: java.lang.Throwable -> L78
            byte[] r9 = new byte[r9]     // Catch: java.lang.Throwable -> L78
            r1.read(r9)     // Catch: java.lang.Throwable -> L78
            java.lang.String r2 = new java.lang.String     // Catch: java.lang.Throwable -> L78
            java.lang.String r3 = "utf-8"
            r2.<init>(r9, r3)     // Catch: java.lang.Throwable -> L78
            org.json.JSONObject r9 = new org.json.JSONObject     // Catch: java.lang.Throwable -> L78
            r9.<init>(r2)     // Catch: java.lang.Throwable -> L78
            java.lang.String r2 = "cid"
            java.lang.String r0 = r9.getString(r2)     // Catch: java.lang.Throwable -> L78
            if (r1 == 0) goto L7b
        L74:
            r1.close()     // Catch: java.io.IOException -> L7b
            goto L7b
        L78:
            if (r1 == 0) goto L7b
            goto L74
        L7b:
            boolean r9 = android.text.TextUtils.isEmpty(r0)
            if (r9 == 0) goto L83
            java.lang.String r0 = "meng_100_1_android"
        L83:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.hy.dj.utils.FileUtil.a(android.content.Context):java.lang.String");
    }

    public static boolean a(Context context, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str}, null, changeQuickRedirect, true, 804, new Class[]{Context.class, String.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : new File(context.getCacheDir(), str).exists();
    }

    public static boolean a(Context context, String str, String str2) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str, str2}, null, changeQuickRedirect, true, 805, new Class[]{Context.class, String.class, String.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        try {
            FileOutputStream fileOutputStreamOpenFileOutput = context.openFileOutput(str, 0);
            fileOutputStreamOpenFileOutput.write(str2.getBytes());
            fileOutputStreamOpenFileOutput.close();
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    public static boolean b(Context context, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str}, null, changeQuickRedirect, true, 806, new Class[]{Context.class, String.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        File file = new File(context.getFilesDir(), str);
        if (file.exists()) {
            return file.delete();
        }
        return false;
    }

    public static String c(Context context, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str}, null, changeQuickRedirect, true, 807, new Class[]{Context.class, String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        try {
            FileInputStream fileInputStreamOpenFileInput = context.openFileInput(str);
            byte[] bArr = new byte[fileInputStreamOpenFileInput.available()];
            fileInputStreamOpenFileInput.read(bArr);
            String str2 = new String(bArr, RSASignature.c);
            try {
                fileInputStreamOpenFileInput.close();
                return str2;
            } catch (Exception unused) {
                return str2;
            }
        } catch (Exception unused2) {
            return "";
        }
    }

    public static String d(Context context, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str}, null, changeQuickRedirect, true, 808, new Class[]{Context.class, String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        File file = new File(context.getFilesDir(), str);
        if (!file.exists()) {
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(file);
                InputStream inputStreamOpen = context.getAssets().open(str);
                byte[] bArr = new byte[1024];
                while (true) {
                    int i = inputStreamOpen.read(bArr);
                    if (i <= 0) {
                        break;
                    }
                    fileOutputStream.write(bArr, 0, i);
                }
                fileOutputStream.flush();
                inputStreamOpen.close();
                fileOutputStream.close();
            } catch (Exception unused) {
            }
        }
        return file.getAbsolutePath();
    }
}
