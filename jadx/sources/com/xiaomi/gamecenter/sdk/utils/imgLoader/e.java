package com.xiaomi.gamecenter.sdk.utils.imgLoader;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Handler;
import android.os.Message;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/* JADX INFO: loaded from: classes3.dex */
public class e implements Runnable {
    public static ChangeQuickRedirect changeQuickRedirect;
    private String a;
    private int b;
    private int c;
    private int d;
    private final int e;
    private boolean f;
    private boolean g;
    private Handler h;
    private ImgTransformation i;

    e(String str, int i, int i2, int i3) {
        this(str, i, i2, i3, null);
    }

    e(String str, int i, int i2, int i3, ImgTransformation imgTransformation) {
        this(str, i, i2, i3, imgTransformation, true);
    }

    e(String str, int i, int i2, int i3, ImgTransformation imgTransformation, boolean z) {
        this.b = -1;
        this.f = false;
        this.a = str;
        this.c = i;
        this.d = i2;
        this.e = i3;
        this.i = imgTransformation;
        this.g = z;
    }

    private int a(BitmapFactory.Options options, int i, int i2) {
        int i3 = options.outHeight;
        int i4 = options.outWidth;
        int i5 = 1;
        if (i3 <= i2 && i4 <= i) {
            return 1;
        }
        int i6 = i3 / 2;
        int i7 = i4 / 2;
        while (i6 / i5 >= i2 && i7 / i5 >= i) {
            i5 *= 2;
        }
        return i5;
    }

    /* JADX WARN: Removed duplicated region for block: B:45:0x009a A[EXC_TOP_SPLITTER, PHI: r11
  0x009a: PHI (r11v3 java.io.InputStream) = (r11v2 java.io.InputStream), (r11v6 java.io.InputStream) binds: [B:34:0x009f, B:30:0x0098] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private android.graphics.Bitmap a(java.lang.String r11) {
        /*
            r10 = this;
            java.lang.String r0 = "ImgUrl:"
            r1 = 1
            java.lang.Object[] r2 = new java.lang.Object[r1]
            r9 = 0
            r2[r9] = r11
            com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect r4 = com.xiaomi.gamecenter.sdk.utils.imgLoader.e.changeQuickRedirect
            java.lang.Class[] r7 = new java.lang.Class[r1]
            java.lang.Class<java.lang.String> r1 = java.lang.String.class
            r7[r9] = r1
            java.lang.Class<android.graphics.Bitmap> r8 = android.graphics.Bitmap.class
            r5 = 0
            r6 = 2113(0x841, float:2.961E-42)
            r3 = r10
            com.xiaomi.gamecenter.sdk.robust.PatchProxyResult r1 = com.xiaomi.gamecenter.sdk.robust.PatchProxy.proxy(r2, r3, r4, r5, r6, r7, r8)
            boolean r2 = r1.isSupported
            if (r2 == 0) goto L23
            java.lang.Object r11 = r1.result
            android.graphics.Bitmap r11 = (android.graphics.Bitmap) r11
            return r11
        L23:
            boolean r1 = android.text.TextUtils.isEmpty(r11)
            r2 = 0
            java.lang.String r4 = "MiGameImgLoader"
            if (r1 == 0) goto L32
            java.lang.String r11 = "Request url is null!!!"
            com.xiaomi.gamecenter.sdk.log.Logger.e(r4, r11)
            return r2
        L32:
            java.lang.StringBuilder r1 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L9e
            r1.<init>(r0)     // Catch: java.lang.Throwable -> L9e
            r1.append(r11)     // Catch: java.lang.Throwable -> L9e
            java.lang.String r0 = r1.toString()     // Catch: java.lang.Throwable -> L9e
            com.xiaomi.gamecenter.sdk.log.Logger.d(r4, r0)     // Catch: java.lang.Throwable -> L9e
            java.net.URL r0 = new java.net.URL     // Catch: java.lang.Throwable -> L9e
            r0.<init>(r11)     // Catch: java.lang.Throwable -> L9e
            java.net.URLConnection r11 = r0.openConnection()     // Catch: java.lang.Throwable -> L9e
            java.net.HttpURLConnection r11 = (java.net.HttpURLConnection) r11     // Catch: java.lang.Throwable -> L9e
            java.lang.String r0 = "GET"
            r11.setRequestMethod(r0)     // Catch: java.lang.Throwable -> L9e
            r11.setUseCaches(r9)     // Catch: java.lang.Throwable -> L9e
            java.io.InputStream r11 = r11.getInputStream()     // Catch: java.lang.Throwable -> L9e
            if (r11 == 0) goto L98
            boolean r0 = r3.f     // Catch: java.lang.Throwable -> L9f
            if (r0 == 0) goto L64
            java.lang.String r0 = "Load from network only"
        L60:
            com.xiaomi.gamecenter.sdk.log.Logger.d(r4, r0)     // Catch: java.lang.Throwable -> L9f
            goto L67
        L64:
            java.lang.String r0 = "Load from network"
            goto L60
        L67:
            int r0 = r3.c     // Catch: java.lang.Throwable -> L9f
            if (r0 == 0) goto L82
            int r0 = r3.d     // Catch: java.lang.Throwable -> L9f
            if (r0 != 0) goto L70
            goto L82
        L70:
            byte[] r0 = com.xiaomi.gamecenter.sdk.utils.IOUtils.a(r11)     // Catch: java.lang.Throwable -> L9f
            int r1 = r3.c     // Catch: java.lang.Throwable -> L9f
            int r4 = r3.d     // Catch: java.lang.Throwable -> L9f
            android.graphics.Bitmap r0 = r10.a(r0, r1, r4)     // Catch: java.lang.Throwable -> L9f
            if (r11 == 0) goto L81
            r11.close()     // Catch: java.io.IOException -> L81
        L81:
            return r0
        L82:
            android.graphics.Bitmap r0 = android.graphics.BitmapFactory.decodeStream(r11)     // Catch: java.lang.Throwable -> L9f
            int r1 = r0.getHeight()     // Catch: java.lang.Throwable -> L9f
            r3.d = r1     // Catch: java.lang.Throwable -> L9f
            int r1 = r0.getWidth()     // Catch: java.lang.Throwable -> L9f
            r3.c = r1     // Catch: java.lang.Throwable -> L9f
            if (r11 == 0) goto L97
            r11.close()     // Catch: java.io.IOException -> L97
        L97:
            return r0
        L98:
            if (r11 == 0) goto La2
        L9a:
            r11.close()     // Catch: java.io.IOException -> La2
            goto La2
        L9e:
            r11 = r2
        L9f:
            if (r11 == 0) goto La2
            goto L9a
        La2:
            return r2
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.utils.imgLoader.e.a(java.lang.String):android.graphics.Bitmap");
    }

    private Bitmap a(byte[] bArr, int i, int i2) {
        Object[] objArr = {bArr, new Integer(i), new Integer(i2)};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Integer.TYPE;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, SDefine.eH, new Class[]{byte[].class, cls, cls}, Bitmap.class);
        if (patchProxyResultProxy.isSupported) {
            return (Bitmap) patchProxyResultProxy.result;
        }
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inJustDecodeBounds = true;
        if (i == 0 || i2 == 0) {
            i = options.outWidth;
            i2 = options.outHeight;
        }
        options.inSampleSize = a(options, i, i2);
        options.inJustDecodeBounds = false;
        return BitmapFactory.decodeByteArray(bArr, 0, bArr.length, options);
    }

    private void a(Bitmap bitmap) {
        if (PatchProxy.proxy(new Object[]{bitmap}, this, changeQuickRedirect, false, 2116, new Class[]{Bitmap.class}, Void.TYPE).isSupported) {
            return;
        }
        Message message = new Message();
        message.what = 1;
        message.arg1 = this.e;
        message.obj = bitmap;
        this.h.sendMessage(message);
    }

    private String b(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, SDefine.eG, new Class[]{String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("MD5");
            messageDigest.update(str.getBytes());
            StringBuffer stringBuffer = new StringBuffer();
            for (byte b : messageDigest.digest()) {
                String hexString = Integer.toHexString(b & 255);
                if (hexString.length() == 1) {
                    stringBuffer.append('0');
                }
                stringBuffer.append(hexString);
            }
            return stringBuffer.toString();
        } catch (NoSuchAlgorithmException unused) {
            return String.valueOf(str.hashCode());
        }
    }

    private void b() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2117, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        Message message = new Message();
        message.what = 2;
        message.arg1 = this.e;
        this.h.sendMessage(message);
    }

    void a() {
        this.f = true;
    }

    void a(Handler handler) {
        this.h = handler;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        Bitmap bitmapA;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.eE, new Class[0], Void.TYPE).isSupported || this.h == null) {
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        String strB = b(this.a);
        if (this.f) {
            bitmapA = a(this.a);
        } else {
            Bitmap bitmapB = d.a().a(strB) == 1 ? d.a().b(strB) : null;
            if (bitmapB == null) {
                bitmapB = a(this.a);
                d.a().a(strB, bitmapB, this.g);
            }
            bitmapA = bitmapB;
        }
        ImgTransformation imgTransformation = this.i;
        if (imgTransformation != null) {
            bitmapA = imgTransformation.a(bitmapA, this.c, this.d);
        }
        if (bitmapA == null) {
            b();
            Logger.e("MiGameImgLoader", "Load Failed");
            return;
        }
        a(bitmapA);
        Logger.d("MiGameImgLoader", "Load time:" + (System.currentTimeMillis() - jCurrentTimeMillis));
    }
}
