package com.xiaomi.gamecenter.sdk.utils;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.SigningInfo;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.NetworkInfo;
import android.os.Build;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.ui.notice.utils.TextColor;
import java.io.ByteArrayInputStream;
import java.io.InputStream;
import java.lang.reflect.Method;
import java.security.KeyFactory;
import java.security.PublicKey;
import java.security.Signature;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.security.spec.X509EncodedKeySpec;

/* JADX INFO: loaded from: classes3.dex */
public class g {
    static final int a = 0;
    static final int b = 1;
    static final int c = 2;
    public static ChangeQuickRedirect changeQuickRedirect = null;
    static final int d = 3;
    static final int e = 4;
    static final int f = 5;
    static String g = null;
    private static String h = null;
    private static int i = 1;
    private static final String j = "OpenSSLRSAPublicKey{modulus=9643933db422075411bda24ac36b56ad57c997e9ca0d27ed8e8e40d6f199e6aabde81e87a28b61e5b0f6ab26cbd080dfdc41a2b74b75b611350ebbed1c3de0d77ff4f0988d4a608f07bfaebf20d029af7edff1d5e578a12568ef07c58804625d0c9730d377420c8b116f2b77f4ad9e5c48c4fc8e00dd305ac16db701bb67860d,publicExponent=10001}";

    private g() {
    }

    public static String a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1896, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (h == null) {
            StringBuffer stringBuffer = new StringBuffer();
            stringBuffer.append(b("ro.product.manufacturer"));
            stringBuffer.append("|");
            stringBuffer.append(c());
            stringBuffer.append("|");
            stringBuffer.append(b("ro.build.version.release"));
            stringBuffer.append("|");
            stringBuffer.append(b("ro.build.display.id"));
            stringBuffer.append("|");
            stringBuffer.append(b("ro.build.version.sdk"));
            stringBuffer.append("|");
            stringBuffer.append(b("ro.product.device"));
            h = stringBuffer.toString();
        }
        return h;
    }

    private static PublicKey a(InputStream inputStream) throws CertificateException {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{inputStream}, null, changeQuickRedirect, true, 1895, new Class[]{InputStream.class}, PublicKey.class);
        return patchProxyResultProxy.isSupported ? (PublicKey) patchProxyResultProxy.result : CertificateFactory.getInstance(RSASignature.d).generateCertificate(inputStream).getPublicKey();
    }

    public static PublicKey a(String str) throws CertificateException {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1894, new Class[]{String.class}, PublicKey.class);
        return patchProxyResultProxy.isSupported ? (PublicKey) patchProxyResultProxy.result : a(new ByteArrayInputStream(str.getBytes()));
    }

    public static PublicKey a(byte[] bArr) throws CertificateException {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{bArr}, null, changeQuickRedirect, true, 1893, new Class[]{byte[].class}, PublicKey.class);
        return patchProxyResultProxy.isSupported ? (PublicKey) patchProxyResultProxy.result : a(new ByteArrayInputStream(bArr));
    }

    public static void a(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1889, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        Logger.d("Network registerNetworkCallback");
        final ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
        if (connectivityManager == null) {
            Logger.d("Network registerNetworkCallback connectivityManager is null");
            i = 0;
        } else if (Build.VERSION.SDK_INT >= 24) {
            try {
                connectivityManager.registerDefaultNetworkCallback(new ConnectivityManager.NetworkCallback() { // from class: com.xiaomi.gamecenter.sdk.utils.g.1
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // android.net.ConnectivityManager.NetworkCallback
                    public void onAvailable(Network network) {
                        int i2;
                        if (PatchProxy.proxy(new Object[]{network}, this, changeQuickRedirect, false, 1908, new Class[]{Network.class}, Void.TYPE).isSupported) {
                            return;
                        }
                        NetworkCapabilities networkCapabilities = connectivityManager.getNetworkCapabilities(network);
                        if (networkCapabilities == null) {
                            int unused = g.i = 0;
                            return;
                        }
                        if (networkCapabilities.hasTransport(1)) {
                            i2 = 4;
                        } else {
                            if (networkCapabilities.hasTransport(0)) {
                                int unused2 = g.i = 3;
                                Logger.d("Network onAvailable networkType=" + g.i);
                            }
                            i2 = networkCapabilities.hasTransport(3) ? 5 : 2;
                        }
                        int unused3 = g.i = i2;
                        Logger.d("Network onAvailable networkType=" + g.i);
                    }

                    @Override // android.net.ConnectivityManager.NetworkCallback
                    public void onLost(Network network) {
                        if (PatchProxy.proxy(new Object[]{network}, this, changeQuickRedirect, false, 1909, new Class[]{Network.class}, Void.TYPE).isSupported) {
                            return;
                        }
                        int unused = g.i = 0;
                        Logger.d("Network onLost");
                    }
                });
            } catch (Exception e2) {
                Logger.d("Network registerNetworkCallback exception e：" + e2.getMessage());
            }
        }
    }

    private static void a(ConnectivityManager connectivityManager) {
        if (PatchProxy.proxy(new Object[]{connectivityManager}, null, changeQuickRedirect, true, 1890, new Class[]{ConnectivityManager.class}, Void.TYPE).isSupported) {
            return;
        }
        NetworkInfo activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
        if (activeNetworkInfo == null || !activeNetworkInfo.isConnected()) {
            i = 0;
        } else {
            i = activeNetworkInfo.getType() == 1 ? 4 : activeNetworkInfo.getType() == 0 ? 3 : 2;
        }
    }

    public static boolean a(byte[] bArr, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{bArr, str}, null, changeQuickRedirect, true, 1892, new Class[]{byte[].class, String.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        try {
            g = "MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDG0UrKW1fr6ubJzzlElSo2yZ3utoB734GkipVUguD2NrFSvyGHsUu4hmxio3453FAmeUGzqAJu31tSYL4B5QePpjvEjBfRaMvho/nPhabMAXT6WVUvcM03fy7ThNXd7ByV2jHUJH9Eg2cdgozQPYgNpdiNf93U2J4naZJld80ZsQIDAQAB";
            PublicKey publicKeyGeneratePublic = KeyFactory.getInstance("RSA").generatePublic(new X509EncodedKeySpec(Base64.decode(g, 0)));
            byte[] bArrDecode = Base64.decode(str.getBytes("UTF-8"), 8);
            Signature signature = Signature.getInstance(RSASignature.b);
            signature.initVerify(publicKeyGeneratePublic);
            signature.update(bArr);
            return signature.verify(bArrDecode);
        } catch (Exception unused) {
            return false;
        }
    }

    public static String b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1897, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(b("ro.product.manufacturer"));
        stringBuffer.append("|");
        stringBuffer.append(c());
        stringBuffer.append("|");
        stringBuffer.append(g());
        stringBuffer.append("|");
        stringBuffer.append(b("ro.build.display.id"));
        stringBuffer.append("|");
        stringBuffer.append(b("ro.build.version.sdk"));
        stringBuffer.append("|");
        stringBuffer.append(b("ro.product.device"));
        return stringBuffer.toString();
    }

    public static String b(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1899, new Class[]{String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        try {
            return (String) Class.forName("android.os.SystemProperties").getMethod(com.xiaomi.gamecenter.sdk.web.webview.webkit.a.c, String.class).invoke(null, str);
        } catch (Exception unused) {
            return "";
        }
    }

    private static String b(byte[] bArr) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{bArr}, null, changeQuickRedirect, true, 1907, new Class[]{byte[].class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        try {
            return ((X509Certificate) CertificateFactory.getInstance(RSASignature.d).generateCertificate(new ByteArrayInputStream(bArr))).getPublicKey().toString();
        } catch (Exception e2) {
            Log.w("", "", e2);
            return null;
        }
    }

    public static boolean b(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1891, new Class[]{Context.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        Logger.d("Network checkNetworkStatus networkType is " + i);
        if (Build.VERSION.SDK_INT < 24 || i == 1) {
            ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
            if (connectivityManager == null) {
                i = 0;
            } else {
                a(connectivityManager);
            }
        }
        return 1 <= i;
    }

    public static String c() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1898, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        try {
            Method method = Class.forName("android.os.SystemProperties").getMethod(com.xiaomi.gamecenter.sdk.web.webview.webkit.a.c, String.class);
            String str = (String) method.invoke(null, "ro.product.marketname");
            try {
                return TextUtils.isEmpty(str) ? (String) method.invoke(null, "ro.product.model") : str;
            } catch (Throwable unused) {
                return str;
            }
        } catch (Throwable unused2) {
            return "";
        }
    }

    public static boolean c(Context context) {
        PackageInfo packageInfo;
        android.content.pm.Signature[] signatureArr;
        android.content.pm.Signature signature;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1906, new Class[]{Context.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        try {
            if (Build.VERSION.SDK_INT < 28) {
                packageInfo = context.getPackageManager().getPackageInfo(Client.l, 64);
                if (packageInfo != null && (signatureArr = packageInfo.signatures) != null && signatureArr.length != 0) {
                    signature = signatureArr[0];
                }
                return false;
            }
            packageInfo = context.getPackageManager().getPackageInfo(Client.l, TextColor.b);
            SigningInfo signingInfo = packageInfo.signingInfo;
            if (signingInfo == null) {
                return false;
            }
            android.content.pm.Signature[] apkContentsSigners = signingInfo.hasMultipleSigners() ? signingInfo.getApkContentsSigners() : signingInfo.getSigningCertificateHistory();
            if (apkContentsSigners != null && apkContentsSigners.length != 0) {
                signature = apkContentsSigners[0];
            }
            return false;
            if (signature == null) {
                return false;
            }
            String str = packageInfo.packageName;
            String strB = b(signature.toByteArray());
            Logger.i("for3thd", "packageName=" + str);
            Logger.i("for3thd", "pubKey=" + strB);
            if (TextUtils.isEmpty(str) || !str.equals(Client.l)) {
                Logger.i("for3thd", "pkgName_valid_fail");
                return false;
            }
            if (!TextUtils.isEmpty(strB) && strB.endsWith(j)) {
                return true;
            }
            Logger.i("for3thd", "signature_valid_fail");
            return false;
        } catch (Exception e2) {
            Logger.e("HyUtils_checkApkIsLegal_getPackageInfo_ex:" + Log.getStackTraceString(e2));
            return false;
        }
    }

    public static boolean d() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1904, new Class[0], Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        try {
            Class.forName("ohos.utils.system.SystemCapability");
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    public static String e() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1905, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        try {
            return b(com.alipay.sdk.m.c.a.b);
        } catch (Exception unused) {
            return "";
        }
    }

    private static String g() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1900, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(b("ro.build.version.release"));
        stringBuffer.append("_");
        stringBuffer.append(h() ? "alpha" : i() ? "develop" : j() ? "stable" : "na");
        stringBuffer.append("_");
        stringBuffer.append(Build.VERSION.INCREMENTAL);
        return stringBuffer.toString();
    }

    private static boolean h() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1901, new Class[0], Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        try {
            return b("ro.product.mod_device").endsWith("_alpha");
        } catch (Exception unused) {
            return false;
        }
    }

    private static boolean i() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1902, new Class[0], Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        try {
            String str = Build.VERSION.INCREMENTAL;
            if (TextUtils.isEmpty(str)) {
                return false;
            }
            return str.matches("\\d+.\\d+.\\d+(-internal)?");
        } catch (Exception unused) {
            return false;
        }
    }

    private static boolean j() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1903, new Class[0], Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : "user".equals(Build.TYPE) && !i();
    }
}
