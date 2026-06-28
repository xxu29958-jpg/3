package com.xiaomi.gamecenter.sdk.utils;

import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Looper;
import android.text.TextUtils;
import android.widget.Toast;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.ui.MiAlertDialog;
import java.io.File;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.math.BigInteger;
import java.security.MessageDigest;
import java.util.Collection;

/* JADX INFO: loaded from: classes3.dex */
public final class i {
    private static final String a = "Utils";
    public static ChangeQuickRedirect changeQuickRedirect;

    private i() {
    }

    public static Bitmap a(File file) throws Throwable {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{file}, null, changeQuickRedirect, true, 2003, new Class[]{File.class}, Bitmap.class);
        if (patchProxyResultProxy.isSupported) {
            return (Bitmap) patchProxyResultProxy.result;
        }
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inPurgeable = true;
        options.inInputShareable = true;
        options.inBitmap = null;
        try {
            Bitmap bitmapA = a(file.getAbsolutePath(), options);
            if (bitmapA == null) {
                Logger.d(a, "image  " + file.getAbsolutePath() + " decode to bitmap failed");
            }
            return bitmapA;
        } catch (OutOfMemoryError e) {
            Logger.d(a, "tryDecodeImage causes OutOfMemoryError - " + e.toString());
            System.gc();
            return null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:28:0x005e A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:34:? A[SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r1v5, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r1v6 */
    /* JADX WARN: Type inference failed for: r2v1, types: [boolean] */
    /* JADX WARN: Type inference failed for: r2v3 */
    /* JADX WARN: Type inference failed for: r2v5, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r2v7 */
    /* JADX WARN: Type inference failed for: r2v8 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static android.graphics.Bitmap a(java.lang.String r9, android.graphics.BitmapFactory.Options r10) throws java.lang.Throwable {
        /*
            java.lang.String r0 = "decode file failed: "
            r1 = 2
            java.lang.Object[] r2 = new java.lang.Object[r1]
            r3 = 0
            r2[r3] = r9
            r4 = 1
            r2[r4] = r10
            r5 = r4
            com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect r4 = com.xiaomi.gamecenter.sdk.utils.i.changeQuickRedirect
            java.lang.Class[] r7 = new java.lang.Class[r1]
            java.lang.Class<java.lang.String> r1 = java.lang.String.class
            r7[r3] = r1
            java.lang.Class<android.graphics.BitmapFactory$Options> r1 = android.graphics.BitmapFactory.Options.class
            r7[r5] = r1
            java.lang.Class<android.graphics.Bitmap> r8 = android.graphics.Bitmap.class
            r3 = 0
            r5 = 1
            r6 = 2004(0x7d4, float:2.808E-42)
            com.xiaomi.gamecenter.sdk.robust.PatchProxyResult r1 = com.xiaomi.gamecenter.sdk.robust.PatchProxy.proxy(r2, r3, r4, r5, r6, r7, r8)
            boolean r2 = r1.isSupported
            if (r2 == 0) goto L2b
            java.lang.Object r9 = r1.result
            android.graphics.Bitmap r9 = (android.graphics.Bitmap) r9
            return r9
        L2b:
            r1 = 0
            java.io.FileInputStream r2 = new java.io.FileInputStream     // Catch: java.lang.Throwable -> L40 java.lang.Exception -> L43
            r2.<init>(r9)     // Catch: java.lang.Throwable -> L40 java.lang.Exception -> L43
            java.io.BufferedInputStream r3 = new java.io.BufferedInputStream     // Catch: java.lang.Exception -> L44 java.lang.Throwable -> L59
            r4 = 16384(0x4000, float:2.2959E-41)
            r3.<init>(r2, r4)     // Catch: java.lang.Exception -> L44 java.lang.Throwable -> L59
            android.graphics.Bitmap r1 = android.graphics.BitmapFactory.decodeStream(r3, r1, r10)     // Catch: java.lang.Exception -> L44 java.lang.Throwable -> L59
        L3c:
            r2.close()     // Catch: java.io.IOException -> L58
            goto L58
        L40:
            r0 = move-exception
            r9 = r0
            goto L5c
        L43:
            r2 = r1
        L44:
            java.lang.String r10 = "Utils"
            java.lang.StringBuilder r3 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L59
            r3.<init>(r0)     // Catch: java.lang.Throwable -> L59
            r3.append(r9)     // Catch: java.lang.Throwable -> L59
            java.lang.String r9 = r3.toString()     // Catch: java.lang.Throwable -> L59
            com.xiaomi.gamecenter.sdk.log.Logger.d(r10, r9)     // Catch: java.lang.Throwable -> L59
            if (r2 == 0) goto L58
            goto L3c
        L58:
            return r1
        L59:
            r0 = move-exception
            r9 = r0
            r1 = r2
        L5c:
            if (r1 == 0) goto L61
            r1.close()     // Catch: java.io.IOException -> L61
        L61:
            throw r9
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.utils.i.a(java.lang.String, android.graphics.BitmapFactory$Options):android.graphics.Bitmap");
    }

    public static <T> T a(T t) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{t}, null, changeQuickRedirect, true, 2008, new Class[]{Object.class}, Object.class);
        return patchProxyResultProxy.isSupported ? (T) patchProxyResultProxy.result : (T) a(t, (String) null);
    }

    public static <T> T a(final T t, final String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{t, str}, null, changeQuickRedirect, true, 2009, new Class[]{Object.class, String.class}, Object.class);
        if (patchProxyResultProxy.isSupported) {
            return (T) patchProxyResultProxy.result;
        }
        if (t == null) {
            return null;
        }
        if (!TextUtils.isEmpty(str)) {
            String strA = com.xiaomi.gamecenter.sdk.log.SocketTouch.a();
            DataCollectFactory.updateTrackId(strA);
            com.xiaomi.gamecenter.sdk.log.d.a().a(MiCommplatform.appInfo.getAppId(), str, strA);
        }
        return (T) Proxy.newProxyInstance(t.getClass().getClassLoader(), t.getClass().getInterfaces(), new InvocationHandler() { // from class: com.xiaomi.gamecenter.sdk.utils.i.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.reflect.InvocationHandler
            public Object invoke(Object obj, final Method method, final Object[] objArr) throws Throwable {
                PatchProxyResult patchProxyResultProxy2 = PatchProxy.proxy(new Object[]{obj, method, objArr}, this, changeQuickRedirect, false, SDefine.dn, new Class[]{Object.class, Method.class, Object[].class}, Object.class);
                if (patchProxyResultProxy2.isSupported) {
                    return patchProxyResultProxy2.result;
                }
                if (!TextUtils.isEmpty(str)) {
                    com.xiaomi.gamecenter.sdk.log.d.a().a(MiCommplatform.appInfo.getAppId(), str);
                }
                if (Looper.getMainLooper() == Looper.myLooper()) {
                    return method.invoke(t, objArr);
                }
                MiCommplatform.MainHandler.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.utils.i.2.1
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // java.lang.Runnable
                    public void run() {
                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.f0do, new Class[0], Void.TYPE).isSupported) {
                            return;
                        }
                        try {
                            method.invoke(t, objArr);
                        } catch (Exception e) {
                            throw new RuntimeException(e);
                        }
                    }
                });
                return null;
            }
        });
    }

    public static String a(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 2001, new Class[]{String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (str == null) {
            str = "";
        }
        return a(str.getBytes());
    }

    public static String a(Throwable th) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{th}, null, changeQuickRedirect, true, 2002, new Class[]{Throwable.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (th == null) {
            return "";
        }
        StringWriter stringWriter = new StringWriter();
        new PrintWriter(stringWriter);
        return stringWriter.toString();
    }

    public static String a(byte[] bArr) {
        String str;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{bArr}, null, changeQuickRedirect, true, 1998, new Class[]{byte[].class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("MD5");
            messageDigest.update(bArr);
            str = String.format("%1$032X", new BigInteger(1, messageDigest.digest()));
        } catch (Exception unused) {
            str = "";
        }
        return str.toLowerCase();
    }

    public static void a(final Context context, boolean z) {
        if (PatchProxy.proxy(new Object[]{context, new Byte(z ? (byte) 1 : (byte) 0)}, null, changeQuickRedirect, true, 2007, new Class[]{Context.class, Boolean.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        if (z) {
            MiAlertDialog.a(context).setTitle("权限未授予").setMessage("为了账号风险控制请在-应用设置-权限-中，允许APP使用获取手机信息、访问手机账户以及读写手机存储权限").setPositiveButton("立即开启", new DialogInterface.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.utils.i.1
                public static ChangeQuickRedirect changeQuickRedirect;

                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    if (PatchProxy.proxy(new Object[]{dialogInterface, new Integer(i)}, this, changeQuickRedirect, false, SDefine.dm, new Class[]{DialogInterface.class, Integer.TYPE}, Void.TYPE).isSupported) {
                        return;
                    }
                    Intent intent = new Intent();
                    intent.setAction("android.settings.APPLICATION_DETAILS_SETTINGS");
                    intent.setData(Uri.fromParts("package", context.getPackageName(), null));
                    context.startActivity(intent);
                }
            }).setCancelable(false).show();
            return;
        }
        Toast.makeText(context, "为了账号风险控制请在-应用设置-权限-中，允许APP使用获取手机信息、访问手机账户以及读写手机存储权限", 1).show();
        Intent intent = new Intent();
        intent.setAction("android.settings.APPLICATION_DETAILS_SETTINGS");
        intent.setData(Uri.fromParts("package", context.getPackageName(), null));
        context.startActivity(intent);
    }

    public static boolean a() {
        return false;
    }

    public static boolean a(long j, long j2) {
        Object[] objArr = {new Long(j), new Long(j2)};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Long.TYPE;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, null, changeQuickRedirect2, true, 2005, new Class[]{cls, cls}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : Math.abs(System.currentTimeMillis() - j) > j2;
    }

    public static boolean a(Collection collection) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{collection}, null, changeQuickRedirect, true, 2006, new Class[]{Collection.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : collection == null || collection.size() == 0;
    }

    public static boolean a(Object[] objArr) {
        return objArr == null || objArr.length == 0;
    }

    public static String b(byte[] bArr) {
        String str;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{bArr}, null, changeQuickRedirect, true, 1999, new Class[]{byte[].class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("SHA-1");
            messageDigest.update(bArr);
            str = String.format("%1$032X", new BigInteger(1, messageDigest.digest()));
        } catch (Exception unused) {
            str = "";
        }
        return str.toLowerCase();
    }

    public static String c(byte[] bArr) {
        String str;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{bArr}, null, changeQuickRedirect, true, com.alipay.sdk.m.p0.c.n, new Class[]{byte[].class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
            messageDigest.update(bArr);
            str = String.format("%1$032X", new BigInteger(1, messageDigest.digest()));
        } catch (Exception unused) {
            str = "";
        }
        return str.toLowerCase();
    }
}
