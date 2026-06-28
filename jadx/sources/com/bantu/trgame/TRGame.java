package com.bantu.trgame;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Application;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Process;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;
import android.view.WindowManager;
import androidx.core.app.ActivityCompat;
import androidx.core.content.ContextCompat;
import com.bantuxiaomi.Extend;
import com.netease.htprotect.HTPCallback;
import com.netease.htprotect.HTProtect;
import com.netease.htprotect.NetHeartBeat;
import com.swpprotect.sdk.SWProtectSDK;
import com.tencent.bugly.crashreport.CrashReport;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.MiPatchConstants;
import com.xiaomi.gamecenter.sdk.utils.RSASignature;
import com.xiaomi.onetrack.g.a;
import com.xiaomi.onetrack.util.aa;
import com.xinyue.sdk.gamecenter.GameCenter;
import com.xinyue.sdk.gamecenter.GameCenterConfig;
import com.xinyue.sdk.quick.XinyuePayV2;
import com.xinyue.sdk.quick.XinyuePayV2BuyParam;
import com.xinyue.sdk.quick.XinyuePayV2BuyResult;
import com.xinyue.sdk.quick.XinyuePayV2Listener;
import com.xinyue.sdk.quick.XinyuePayV2Product;
import com.xinyue.sdk.quick.XinyueUser;
import com.xinyue.sdk.quick.XinyueUserCallback;
import com.xinyue.sdk.quick.XinyueUserConfig;
import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.FileReader;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.net.URL;
import java.net.URLEncoder;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.PublicKey;
import java.security.SecureRandom;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.security.interfaces.RSAPublicKey;
import java.util.ArrayList;
import java.util.List;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSession;
import javax.net.ssl.TrustManager;
import javax.net.ssl.X509TrustManager;
import org.cocos2dx.lib.Cocos2dxActivity;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class TRGame extends Cocos2dxActivity {
    public static final String QKPROCODE = "05384874361484958026614966611442";
    public static final String QKPROKey = "08146889";
    public static final int REQUEST_STATE = 1;
    private static int adNum;
    private static Context context;
    public static TRGame instance;
    private static Activity mActivity;
    private FunctionConst funConst;
    private Handler handler;
    public boolean isQuickSDKInitResponse = false;
    public boolean isQuickSDKLoginNeetWait = false;
    public XinyueUserCallback mUserCenterCallback = new XinyueUserCallback() { // from class: com.bantu.trgame.TRGame.11
        @Override // com.xinyue.sdk.quick.XinyueUserCallback
        public void InitCallback(int i, String str) {
            TRGame.instance.isQuickSDKInitResponse = true;
            if (i == 0) {
                TRGame tRGame = TRGame.instance;
                TRGame.SDKInitNum = 0;
                JSONObject jSONObject = new JSONObject();
                try {
                    jSONObject.put("name", "userCenterInitSuccess");
                    jSONObject.put("jsonStr", str);
                    final String string = jSONObject.toString();
                    TRGame.this.runOnGLThread(new Runnable() { // from class: com.bantu.trgame.TRGame.11.1
                        @Override // java.lang.Runnable
                        public void run() {
                            TRGame.nativeJavaCallCppBridge(string);
                        }
                    });
                    return;
                } catch (JSONException e) {
                    e.printStackTrace();
                    throw new RuntimeException(e);
                }
            }
            TRGame tRGame2 = TRGame.instance;
            TRGame.SDKInitNum++;
            TRGame tRGame3 = TRGame.instance;
            int i2 = TRGame.SDKInitNum;
            TRGame tRGame4 = TRGame.instance;
            if (i2 <= TRGame.tryRepeatNum) {
                TRGame tRGame5 = TRGame.instance;
                TRGame tRGame6 = TRGame.instance;
                String str2 = TRGame.SDKAppId;
                TRGame tRGame7 = TRGame.instance;
                String str3 = TRGame.DeviceId;
                TRGame tRGame8 = TRGame.instance;
                TRGame.initUserCenter(str2, str3, TRGame.SDKEnvType, 1, "", "");
                return;
            }
            new AlertDialog.Builder(TRGame.instance).setTitle("提示").setMessage("SDK登錄模塊髮生錯誤，點擊確定再次嚐試，點擊取消退出遊戲！").setPositiveButton("確定", new DialogInterface.OnClickListener() { // from class: com.bantu.trgame.TRGame.11.3
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i3) {
                    TRGame tRGame9 = TRGame.instance;
                    TRGame tRGame10 = TRGame.instance;
                    String str4 = TRGame.SDKAppId;
                    TRGame tRGame11 = TRGame.instance;
                    String str5 = TRGame.DeviceId;
                    TRGame tRGame12 = TRGame.instance;
                    TRGame.initUserCenter(str4, str5, TRGame.SDKEnvType, 1, "", "");
                }
            }).setNegativeButton("取消", new DialogInterface.OnClickListener() { // from class: com.bantu.trgame.TRGame.11.2
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i3) {
                    System.exit(0);
                }
            }).show();
        }

        @Override // com.xinyue.sdk.quick.XinyueUserCallback
        public void LoginCallback(int i, String str) {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("name", "userCenterLoginSuccess");
                jSONObject.put("jsonStr", str);
                final String string = jSONObject.toString();
                TRGame.this.runOnGLThread(new Runnable() { // from class: com.bantu.trgame.TRGame.11.4
                    @Override // java.lang.Runnable
                    public void run() {
                        TRGame.nativeJavaCallCppBridge(string);
                    }
                });
            } catch (JSONException e) {
                e.printStackTrace();
                throw new RuntimeException(e);
            }
        }

        @Override // com.xinyue.sdk.quick.XinyueUserCallback
        public void LogoutCallback(int i, String str) {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("name", "userCenterLogout");
                jSONObject.put("jsonStr", str);
                final String string = jSONObject.toString();
                TRGame.this.runOnGLThread(new Runnable() { // from class: com.bantu.trgame.TRGame.11.5
                    @Override // java.lang.Runnable
                    public void run() {
                        TRGame.nativeJavaCallCppBridge(string);
                    }
                });
            } catch (JSONException e) {
                e.printStackTrace();
                throw new RuntimeException(e);
            }
        }

        @Override // com.xinyue.sdk.quick.XinyueUserCallback
        public void GameTimeOut(int i, String str) {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("name", "userCenterGameTimeOut");
                jSONObject.put("jsonStr", str);
                final String string = jSONObject.toString();
                TRGame.this.runOnGLThread(new Runnable() { // from class: com.bantu.trgame.TRGame.11.6
                    @Override // java.lang.Runnable
                    public void run() {
                        TRGame.nativeJavaCallCppBridge(string);
                    }
                });
            } catch (JSONException e) {
                e.printStackTrace();
                throw new RuntimeException(e);
            }
        }

        @Override // com.xinyue.sdk.quick.XinyueUserCallback
        public void ExitCallback(int i, String str) {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("name", "userCenterExit");
                jSONObject.put("jsonStr", str);
                final String string = jSONObject.toString();
                TRGame.this.runOnGLThread(new Runnable() { // from class: com.bantu.trgame.TRGame.11.7
                    @Override // java.lang.Runnable
                    public void run() {
                        TRGame.nativeJavaCallCppBridge(string);
                    }
                });
            } catch (JSONException e) {
                e.printStackTrace();
                throw new RuntimeException(e);
            }
        }
    };
    StringBuffer sb;
    private static String[] permissions = new String[0];
    private static List<String> noPermissions = new ArrayList();
    private static boolean isRequestPermission = false;
    private static boolean yiDunInitSuccess = false;
    public static String SDKAppId = "";
    public static int SDKEnvType = 1;
    public static int SDKInitNum = 0;
    public static int tryRepeatNum = 3;
    public static String DeviceId = "";
    private static String ServerCertificate = "";
    public static XinyuePayV2Listener mXinyuePayCallback = new XinyuePayV2Listener() { // from class: com.bantu.trgame.TRGame.14
        @Override // com.xinyue.sdk.quick.XinyuePayV2Listener
        public void InitCallback(int i, String str) {
            if (i == 0) {
                JSONObject jSONObject = new JSONObject();
                try {
                    jSONObject.put("name", "payCenterInitSuccess");
                    JSONObject jSONObject2 = new JSONObject();
                    jSONObject2.put(a.d, i);
                    jSONObject2.put("msg", str);
                    jSONObject.put("jsonStr", jSONObject2.toString());
                    final String string = jSONObject.toString();
                    TRGame.instance.runOnGLThread(new Runnable() { // from class: com.bantu.trgame.TRGame.14.1
                        @Override // java.lang.Runnable
                        public void run() {
                            TRGame.nativeJavaCallCppBridge(string);
                        }
                    });
                    TRGame.PayGetProductList();
                    return;
                } catch (JSONException e) {
                    e.printStackTrace();
                    throw new RuntimeException(e);
                }
            }
            TRGame tRGame = TRGame.instance;
            TRGame.SDKInitNum++;
            TRGame tRGame2 = TRGame.instance;
            int i2 = TRGame.SDKInitNum;
            TRGame tRGame3 = TRGame.instance;
            if (i2 <= TRGame.tryRepeatNum) {
                TRGame tRGame4 = TRGame.instance;
                TRGame.initPayCenter();
            } else {
                new AlertDialog.Builder(TRGame.instance).setTitle("提示").setMessage("SDK支付模塊髮生錯誤，點擊確定再次嚐試，點擊取消退出遊戲！").setPositiveButton("確定", new DialogInterface.OnClickListener() { // from class: com.bantu.trgame.TRGame.14.3
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i3) {
                        TRGame tRGame5 = TRGame.instance;
                        TRGame.initPayCenter();
                    }
                }).setNegativeButton("取消", new DialogInterface.OnClickListener() { // from class: com.bantu.trgame.TRGame.14.2
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i3) {
                        System.exit(0);
                    }
                }).show();
            }
        }

        @Override // com.xinyue.sdk.quick.XinyuePayV2Listener
        public void GetProductListCallback(int i, String str, List<XinyuePayV2Product> list) {
            List unused = TRGame.mProductList = list;
            TRGame tRGame = TRGame.instance;
            boolean z = true;
            if (true == TRGame.isPaying) {
                int i2 = 0;
                while (true) {
                    TRGame tRGame2 = TRGame.instance;
                    if (i2 >= TRGame.mProductList.size()) {
                        z = false;
                        break;
                    }
                    TRGame tRGame3 = TRGame.instance;
                    String str2 = ((XinyuePayV2Product) TRGame.mProductList.get(i2)).xinyueProductId;
                    TRGame tRGame4 = TRGame.instance;
                    if (str2.equals(TRGame.productPayId)) {
                        XinyuePayV2BuyParam xinyuePayV2BuyParam = new XinyuePayV2BuyParam();
                        xinyuePayV2BuyParam.xinyueProduct = (XinyuePayV2Product) TRGame.mProductList.get(i2);
                        TRGame tRGame5 = TRGame.instance;
                        xinyuePayV2BuyParam.ext = TRGame.extPayData;
                        XinyuePayV2.Buy(xinyuePayV2BuyParam);
                        break;
                    }
                    i2++;
                }
                if (z) {
                    return;
                }
                TRGame tRGame6 = TRGame.instance;
                TRGame.isPaying = false;
                TRGame tRGame7 = TRGame.instance;
                TRGame.isPaying = false;
                JSONObject jSONObject = new JSONObject();
                try {
                    jSONObject.put("name", "payCenterBuyCallback");
                    JSONObject jSONObject2 = new JSONObject();
                    jSONObject2.put(a.d, -1);
                    jSONObject2.put("msg", "商品信息不存在！");
                    jSONObject.put("jsonStr", jSONObject2.toString());
                    final String string = jSONObject.toString();
                    TRGame.instance.runOnGLThread(new Runnable() { // from class: com.bantu.trgame.TRGame.14.4
                        @Override // java.lang.Runnable
                        public void run() {
                            TRGame.nativeJavaCallCppBridge(string);
                        }
                    });
                } catch (JSONException e) {
                    e.printStackTrace();
                    throw new RuntimeException(e);
                }
            }
        }

        @Override // com.xinyue.sdk.quick.XinyuePayV2Listener
        public void BuyProductCallback(XinyuePayV2BuyResult xinyuePayV2BuyResult) {
            TRGame tRGame = TRGame.instance;
            TRGame.isPaying = false;
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("name", "payCenterBuyCallback");
                JSONObject jSONObject2 = new JSONObject();
                jSONObject2.put(a.d, xinyuePayV2BuyResult.code);
                jSONObject2.put("msg", xinyuePayV2BuyResult.message);
                jSONObject2.put("ext", xinyuePayV2BuyResult.ext);
                jSONObject2.put("orderId", xinyuePayV2BuyResult.orderId);
                jSONObject.put("jsonStr", jSONObject2.toString());
                final String string = jSONObject.toString();
                TRGame.instance.runOnGLThread(new Runnable() { // from class: com.bantu.trgame.TRGame.14.5
                    @Override // java.lang.Runnable
                    public void run() {
                        TRGame.nativeJavaCallCppBridge(string);
                    }
                });
            } catch (JSONException e) {
                e.printStackTrace();
                throw new RuntimeException(e);
            }
        }
    };
    private static List<XinyuePayV2Product> mProductList = null;
    public static boolean isPaying = false;
    public static String productPayId = "";
    public static String extPayData = "";

    public static native void nativeGameDestory();

    public static native String nativeGetClientToken();

    public static native void nativeGetHeaderImgCB(byte[] bArr);

    private static native void nativeInit(Object obj);

    public static native void nativeJavaCallCppBridge(String str);

    private static native void nativeSDKSureGameExit();

    public static native void nativeUpdateClientLogin(int i, String str);

    public static native void nativeYDHeartInfoCallback(int i, String str);

    public static native void requestPermissionSuccess();

    @Override // org.cocos2dx.lib.Cocos2dxActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (getGLSurfaceView() != null) {
            getGLSurfaceView().setMultipleTouchEnabled(false);
        }
        this.funConst = FunctionConst.getInstance(this);
        instance = this;
        mActivity = this;
        context = getApplicationContext();
        this.handler = new Handler();
        XinyueUser.setIsLandScape(true);
        try {
            if (ContextCompat.checkSelfPermission(this, "android.permission.READ_PHONE_STATE") == 0) {
                ContextCompat.checkSelfPermission(this, "android.permission.WRITE_EXTERNAL_STORAGE");
            }
        } catch (Exception unused) {
        }
        if (Build.VERSION.SDK_INT >= 28) {
            WindowManager.LayoutParams attributes = getWindow().getAttributes();
            attributes.layoutInDisplayCutoutMode = 1;
            getWindow().setAttributes(attributes);
        }
        XinyueUser.onCreate(this);
        nativeInit(this);
    }

    public static void trustAllCertificates() {
        TrustManager[] trustManagerArr = {new X509TrustManager() { // from class: com.bantu.trgame.TRGame.1
            @Override // javax.net.ssl.X509TrustManager
            public void checkClientTrusted(X509Certificate[] x509CertificateArr, String str) throws CertificateException {
            }

            @Override // javax.net.ssl.X509TrustManager
            public void checkServerTrusted(X509Certificate[] x509CertificateArr, String str) throws CertificateException {
            }

            @Override // javax.net.ssl.X509TrustManager
            public X509Certificate[] getAcceptedIssuers() {
                return new X509Certificate[0];
            }
        }};
        try {
            SSLContext sSLContext = SSLContext.getInstance("TLS");
            sSLContext.init(null, trustManagerArr, new SecureRandom());
            HttpsURLConnection.setDefaultSSLSocketFactory(sSLContext.getSocketFactory());
            HttpsURLConnection.setDefaultHostnameVerifier(new HostnameVerifier() { // from class: com.bantu.trgame.TRGame.2
                @Override // javax.net.ssl.HostnameVerifier
                public boolean verify(String str, SSLSession sSLSession) {
                    return true;
                }
            });
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static void startGetServerCertificate(final String str) {
        new Thread(new Runnable() { // from class: com.bantu.trgame.TRGame.3
            @Override // java.lang.Runnable
            public void run() {
                TRGame tRGame = TRGame.instance;
                String unused = TRGame.ServerCertificate = TRGame.instance.getCertificateFingerprint(str);
            }
        }).start();
    }

    public static String getServerCertificate() {
        return ServerCertificate;
    }

    public String getCertificateFingerprint(String str) {
        try {
            HttpsURLConnection httpsURLConnection = (HttpsURLConnection) new URL(str).openConnection();
            httpsURLConnection.connect();
            byte[] bArrDigest = MessageDigest.getInstance("SHA-256").digest(httpsURLConnection.getServerCertificates()[0].getEncoded());
            StringBuilder sb = new StringBuilder();
            for (byte b : bArrDigest) {
                sb.append(String.format("%02X", Byte.valueOf(b)));
            }
            return sb.toString();
        } catch (IOException | NoSuchAlgorithmException | CertificateException e) {
            e.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String extractDomainFromCert(X509Certificate x509Certificate) {
        for (String str : x509Certificate.getSubjectDN().getName().split(aa.b)) {
            if (str.startsWith("CN=")) {
                return str.substring(3).trim();
            }
        }
        return null;
    }

    public static PublicKey[] getPublicKeyFromCertificateString() throws Exception {
        String[] strArr = {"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"};
        PublicKey[] publicKeyArr = new PublicKey[2];
        for (int i = 0; i < 2; i++) {
            try {
                publicKeyArr[i] = ((X509Certificate) CertificateFactory.getInstance(RSASignature.d).generateCertificate(new ByteArrayInputStream(Base64.decode(strArr[i], 0)))).getPublicKey();
            } catch (IllegalArgumentException e) {
                throw new Exception("Base64解码失败，证书索引: " + i, e);
            } catch (CertificateException e2) {
                throw new Exception("证书解析失败，证书索引: " + i, e2);
            }
        }
        ArrayList arrayList = new ArrayList();
        for (int i2 = 0; i2 < 2; i2++) {
            PublicKey publicKey = publicKeyArr[i2];
            if (publicKey != null) {
                arrayList.add(publicKey);
            }
        }
        return (PublicKey[]) arrayList.toArray(new PublicKey[0]);
    }

    public static boolean checkServerCertificate(String str) {
        TrustManager[] trustManagerArr = {new X509TrustManager() { // from class: com.bantu.trgame.TRGame.4
            @Override // javax.net.ssl.X509TrustManager
            public void checkClientTrusted(X509Certificate[] x509CertificateArr, String str2) throws CertificateException {
            }

            @Override // javax.net.ssl.X509TrustManager
            public X509Certificate[] getAcceptedIssuers() {
                return new X509Certificate[0];
            }

            @Override // javax.net.ssl.X509TrustManager
            public void checkServerTrusted(X509Certificate[] x509CertificateArr, String str2) throws CertificateException {
                X509Certificate x509Certificate = x509CertificateArr[0];
                TRGame tRGame = TRGame.instance;
                String strExtractDomainFromCert = TRGame.extractDomainFromCert(x509Certificate);
                Log.d("cocos2dx", "checkServerCertificate final url=" + strExtractDomainFromCert);
                if (!strExtractDomainFromCert.contains("xyplay.cn")) {
                    Log.d("cocos2dx", "checkServerCertificate 证书域名不匹配");
                    return;
                }
                try {
                    PublicKey[] publicKeyFromCertificateString = TRGame.getPublicKeyFromCertificateString();
                    if (publicKeyFromCertificateString == null || publicKeyFromCertificateString.length == 0) {
                        throw new CertificateException("没有可用的公钥进行验证");
                    }
                    x509Certificate.getSigAlgName();
                    boolean z = false;
                    for (X509Certificate x509Certificate2 : x509CertificateArr) {
                        PublicKey publicKey = x509Certificate2.getPublicKey();
                        int length = publicKeyFromCertificateString.length;
                        int i = 0;
                        while (true) {
                            if (i >= length) {
                                break;
                            }
                            if (publicKey.equals(publicKeyFromCertificateString[i])) {
                                Log.i("cocos2dx", "公钥验证成功");
                                z = true;
                                break;
                            }
                            i++;
                        }
                    }
                    if (z) {
                        return;
                    }
                    Log.i("cocos2dx", "验证失败 = " + strExtractDomainFromCert);
                    JSONObject jSONObject = new JSONObject();
                    try {
                        jSONObject.put("name", "useGameItem");
                        final String string = jSONObject.toString();
                        TRGame.instance.runOnGLThread(new Runnable() { // from class: com.bantu.trgame.TRGame.4.1
                            @Override // java.lang.Runnable
                            public void run() {
                                TRGame.nativeJavaCallCppBridge(string);
                            }
                        });
                    } catch (JSONException e) {
                        e.printStackTrace();
                        throw new RuntimeException(e);
                    }
                } catch (Exception e2) {
                    throw new RuntimeException(e2);
                }
            }

            private String getPublicKeyIdentifier(PublicKey publicKey) {
                if (publicKey instanceof RSAPublicKey) {
                    return "RSA-" + ((RSAPublicKey) publicKey).getModulus().toString(16).substring(0, 8) + "...";
                }
                return publicKey.getAlgorithm() + "-" + publicKey.getFormat();
            }
        }};
        try {
            SSLContext sSLContext = SSLContext.getInstance("TLS");
            sSLContext.init(null, trustManagerArr, new SecureRandom());
            HttpsURLConnection.setDefaultSSLSocketFactory(sSLContext.getSocketFactory());
            HttpsURLConnection.setDefaultHostnameVerifier(new HostnameVerifier() { // from class: com.bantu.trgame.TRGame.5
                @Override // javax.net.ssl.HostnameVerifier
                public boolean verify(String str2, SSLSession sSLSession) {
                    return true;
                }
            });
        } catch (Exception e) {
            e.printStackTrace();
        }
        return true;
    }

    public static void YDInit(String str, String str2, int i) throws Throwable {
        HTProtect.init(context, str, str2, i, new HTPCallback() { // from class: com.bantu.trgame.TRGame.6
            @Override // com.netease.htprotect.HTPCallback
            public void onReceive(int i2, String str3) {
                if (i2 == 200) {
                    boolean unused = TRGame.yiDunInitSuccess = true;
                }
            }
        });
    }

    public static void YDUpRoleInfo(String str, String str2, String str3, String str4, int i, String str5) {
        HTProtect.setRoleInfo(str, str2, str3, str4, i, str5);
    }

    public static void YDLogout() {
        HTProtect.logOut();
    }

    public static String YDRequestInfo(int i, String str) {
        return HTProtect.ioctl(i, str);
    }

    private static class MyInfoReceiver implements NetHeartBeat.InfoReceiver {
        private MyInfoReceiver() {
        }

        @Override // com.netease.htprotect.NetHeartBeat.InfoReceiver
        public void onReceive(int i, String str) {
            if (i == 1) {
                TRGame.nativeYDHeartInfoCallback(i, str);
            }
            if (i == 2) {
                TRGame.nativeYDHeartInfoCallback(i, str);
            }
            if (i == 3) {
                TRGame.nativeYDHeartInfoCallback(i, str);
            }
        }
    }

    public static void YDRegistHeartInfo() {
        HTProtect.registInfoReceiver(new MyInfoReceiver());
    }

    @Override // android.app.Activity
    protected void onStart() {
        super.onStart();
        if (true == this.isQuickSDKInitResponse) {
            XinyueUser.onStart(this);
        }
    }

    public static void requestGamePermissions() {
        try {
            instance.checkSelfPermission();
        } catch (Exception unused) {
            instance.checkSelfPermission();
        }
    }

    public void checkSelfPermission() {
        noPermissions.clear();
        int i = 0;
        while (true) {
            String[] strArr = permissions;
            if (i >= strArr.length) {
                break;
            }
            if (ContextCompat.checkSelfPermission(context, strArr[i]) != 0) {
                noPermissions.add(permissions[i]);
            }
            i++;
        }
        if (noPermissions.isEmpty()) {
            runOnGLThread(new Runnable() { // from class: com.bantu.trgame.TRGame.7
                @Override // java.lang.Runnable
                public void run() {
                    TRGame.requestPermissionSuccess();
                }
            });
        } else {
            startRequestPermission();
        }
    }

    private static void startRequestPermission() {
        Log.e("cocos2dx", "startRequestPermission");
        isRequestPermission = true;
        List<String> list = noPermissions;
        ActivityCompat.requestPermissions(instance, (String[]) list.toArray(new String[list.size()]), 321);
    }

    private static boolean isGameCouldRunByPackageName() {
        String packageName = instance.getPackageName();
        if (-1 != packageName.indexOf(".mi")) {
            Log.e("cocos2dx", "isGameCouldRunByPackageName find special packageName " + packageName);
        }
        return true;
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        Log.e("cocos2dx", "onRequestPermissionsResult");
        boolean z = true;
        for (int i2 = 0; i2 < strArr.length; i2++) {
            if (iArr[i2] != 0) {
                z = false;
            }
        }
        if (isGameCouldRunByPackageName()) {
            if (isRequestPermission) {
                isRequestPermission = false;
                Log.e("cocos2dx", "onRequestPermissionsResult special channel start game");
                runOnGLThread(new Runnable() { // from class: com.bantu.trgame.TRGame.8
                    @Override // java.lang.Runnable
                    public void run() {
                        TRGame.requestPermissionSuccess();
                    }
                });
                return;
            }
            return;
        }
        if (true == z) {
            isRequestPermission = false;
            Log.e("cocos2dx", "onRequestPermissionsResult all Permissions Get");
            runOnGLThread(new Runnable() { // from class: com.bantu.trgame.TRGame.9
                @Override // java.lang.Runnable
                public void run() {
                    TRGame.requestPermissionSuccess();
                }
            });
        }
    }

    public static int getAllPermissionsStatus() {
        if (isGameCouldRunByPackageName()) {
            return 1;
        }
        noPermissions.clear();
        int i = 0;
        while (true) {
            String[] strArr = permissions;
            if (i >= strArr.length) {
                break;
            }
            if (ContextCompat.checkSelfPermission(context, strArr[i]) != 0) {
                noPermissions.add(permissions[i]);
            }
            i++;
        }
        return noPermissions.isEmpty() ? 1 : 0;
    }

    public static int isShowBantuPrivacy() {
        String packageName = instance.getPackageName();
        if (-1 == packageName.indexOf(".baidu")) {
            return 0;
        }
        Log.e("cocos2dx", "isShowBantuPrivacy find special packageName " + packageName);
        return 1;
    }

    @Override // android.app.Activity
    protected void onRestart() {
        super.onRestart();
        if (true == this.isQuickSDKInitResponse) {
            XinyueUser.onRestart(this);
        }
    }

    @Override // org.cocos2dx.lib.Cocos2dxActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        if (true == this.isQuickSDKInitResponse) {
            XinyueUser.onResume(this);
        }
    }

    @Override // org.cocos2dx.lib.Cocos2dxActivity, android.app.Activity
    protected void onPause() {
        super.onPause();
        if (true == this.isQuickSDKInitResponse) {
            XinyueUser.onPause(this);
        }
    }

    @Override // android.app.Activity
    protected void onStop() {
        super.onStop();
        if (true == this.isQuickSDKInitResponse) {
            XinyueUser.onStop(this);
        }
    }

    @Override // org.cocos2dx.lib.Cocos2dxActivity, android.app.Activity
    protected void onDestroy() {
        Log.e("cocos2dx", "trgame onDestroy");
        nativeGameDestory();
        instance = null;
        super.onDestroy();
        if (true == this.isQuickSDKInitResponse) {
            XinyueUser.onDestroy(this);
        }
    }

    @Override // android.app.Activity
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        if (true == this.isQuickSDKInitResponse) {
            XinyueUser.onNewIntent(intent);
        }
    }

    @Override // org.cocos2dx.lib.Cocos2dxActivity, android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (true == this.isQuickSDKInitResponse) {
            XinyueUser.onActivityResult(this, i, i2, intent);
        }
        if (i2 == -1 && i == 10000) {
            nativeGetHeaderImgCB(intent.getByteArrayExtra("image_data"));
        }
    }

    public static void openBrowserURL(String str) {
        Intent intent = new Intent("android.intent.action.VIEW");
        intent.setData(Uri.parse(str));
        instance.startActivity(intent);
    }

    public static int copyToClipboard(final String str) {
        try {
            instance.runOnUiThread(new Runnable() { // from class: com.bantu.trgame.TRGame.10
                @Override // java.lang.Runnable
                public void run() {
                    ((ClipboardManager) Cocos2dxActivity.getContext().getSystemService("clipboard")).setPrimaryClip(ClipData.newPlainText("Copied Text", str));
                }
            });
            return 1;
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    public static String getDeviceParams(int i) {
        if (i == 0) {
            StringBuilder sb = new StringBuilder();
            if (instance != null) {
                sb.append("platform=android&package_name=").append(instance.getPackageName()).append("&system_version=").append(Build.VERSION.RELEASE);
                try {
                    sb.append("&device_model=").append(URLEncoder.encode(Build.MODEL, "UTF-8")).append("&manufacturer=").append(Build.MANUFACTURER);
                    sb.append("&serial=").append(Build.SERIAL);
                } catch (UnsupportedEncodingException e) {
                    e.printStackTrace();
                }
            }
            return sb.toString();
        }
        if (i == 1) {
            return "android";
        }
        if (i == 2) {
            TRGame tRGame = instance;
            return tRGame != null ? tRGame.getPackageName() : "";
        }
        if (i != 3) {
            if (i != 5) {
                return "";
            }
            TRGame tRGame2 = instance;
            return (tRGame2 == null || !tRGame2.getPackageManager().hasSystemFeature("android.hardware.telephony")) ? "000000" : "1";
        }
        TRGame tRGame3 = instance;
        if (tRGame3 == null) {
            return "1.0";
        }
        try {
            return tRGame3.getPackageManager().getPackageInfo(instance.getPackageName(), 0).versionName;
        } catch (PackageManager.NameNotFoundException e2) {
            e2.printStackTrace();
            return "1.0";
        }
    }

    public static int getQuickChanelTypes() {
        if (instance != null) {
            return Extend.getInstance().getChannelType();
        }
        return 0;
    }

    public static int startAlipay(String str, String str2, String str3, String str4, String str5) {
        return instance == null ? 0 : 1;
    }

    public static int startwxpay(String str, String str2, String str3, String str4, String str5) {
        return instance == null ? 0 : 1;
    }

    public static void GetHeaderImg() {
        instance.startActivityForResult(new Intent(instance, (Class<?>) HeadImgPickerActivity.class), 10000);
    }

    public static void initLebianSDK() {
        setPrivacyChecked(TRApplication.TRInstance, instance);
    }

    public static String getLBChannelID() {
        String extrasConfig = Extend.getInstance().getExtrasConfig("LBChannelID");
        if (!extrasConfig.isEmpty()) {
            return extrasConfig;
        }
        switch (Extend.getInstance().getChannelType()) {
            case 4:
                return "NetDangle";
            case 12:
                return "Net360";
            case 14:
            case 27900:
                return "NetBaidu";
            case 15:
                return "NetXiaomi";
            case 17:
                return "NetVivo";
            case 23:
                return "NetOppo";
            case 32:
                return "NetYyb";
            case SDefine.aJ /* 70 */:
                return "NetMeizu";
            case MiPatchConstants.MI_PATCH_DOWNLOAD_END_FAIL /* 114 */:
                return "NetBilibili";
            case 140:
                return "NetPapa";
            case 445:
                return "NetSanxing";
            case 1382:
                return "NetWufan";
            case 2376:
                return "NetHonor";
            case 8006:
                return "NetUc";
            case 28193:
                return "NetWdj";
            default:
                return "";
        }
    }

    public static String getPackageSign() {
        TRGame tRGame = instance;
        return ApplySigningUtils.getRawSignatureStr(tRGame, tRGame.getPackageName());
    }

    public static void setPrivacyChecked(Application application, Context context2) {
        try {
            Class<?> cls = Class.forName("com.excelliance.lbsdk.LebianSdk");
            cls.getDeclaredMethod("setPrivacyChecked", Application.class, Context.class).invoke(cls, application, context2);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static void initBuglySDK(String str, String str2, String str3, int i) {
        CrashReport.UserStrategy userStrategy = new CrashReport.UserStrategy(instance);
        userStrategy.setAppVersion(str2);
        userStrategy.setAppChannel(getLBChannelID());
        String packageName = instance.getPackageName();
        userStrategy.setAppPackageName(packageName);
        userStrategy.setUploadProcess(getProcessName(Process.myPid()).equals(packageName));
        if (2 == i) {
            CrashReport.initCrashReport(instance, str, false, userStrategy);
            CrashReport.setIsDevelopmentDevice(instance, false);
        } else {
            CrashReport.initCrashReport(instance, str, true, userStrategy);
            CrashReport.setIsDevelopmentDevice(instance, true);
        }
        CrashReport.setAllThreadStackEnable(instance, true, false);
        try {
            CrashReport.putUserData(instance, "AppVersion", instance.getPackageManager().getPackageInfo(instance.getPackageName(), 0).versionName);
        } catch (PackageManager.NameNotFoundException e) {
            e.printStackTrace();
        }
        CrashReport.putUserData(instance, "ChannelCode", str3);
        CrashReport.putUserData(instance, "PhoneNumOrChannelID", "BeforeLoginNotHaveData");
        CrashReport.putUserData(instance, "UTrid", "BeforeLoginNotHaveUTrid");
    }

    public static void BuglyPutUserData(String str, String str2) {
        CrashReport.putUserData(instance, "PhoneNumOrChannelID", str);
        CrashReport.putUserData(instance, "UTrid", str2);
        CrashReport.setUserId(str2);
    }

    private static String getProcessName(int i) {
        BufferedReader bufferedReader;
        try {
            bufferedReader = new BufferedReader(new FileReader("/proc/" + i + "/cmdline"));
            try {
                String line = bufferedReader.readLine();
                if (!TextUtils.isEmpty(line)) {
                    line = line.trim();
                }
                try {
                    bufferedReader.close();
                } catch (IOException e) {
                    e.printStackTrace();
                }
                return line;
            } catch (Throwable th) {
                th = th;
                try {
                    th.printStackTrace();
                    return null;
                } finally {
                    if (bufferedReader != null) {
                        try {
                            bufferedReader.close();
                        } catch (IOException e2) {
                            e2.printStackTrace();
                        }
                    }
                }
            }
        } catch (Throwable th2) {
            th = th2;
            bufferedReader = null;
        }
    }

    public static void initUserCenter(String str, String str2, int i, int i2, String str3, String str4) {
        SDKAppId = str;
        SDKEnvType = i;
        DeviceId = str2;
        XinyueUserConfig xinyueUserConfig = new XinyueUserConfig();
        xinyueUserConfig.env = i;
        xinyueUserConfig.XinyueAppId = str;
        xinyueUserConfig.ShowLog = true;
        if (i == 2 || i == 4) {
            xinyueUserConfig.ShowLog = false;
        }
        xinyueUserConfig.setDeviceId(str2);
        TRGame tRGame = instance;
        XinyueUser.Init(tRGame, xinyueUserConfig, tRGame.mUserCenterCallback);
        SWProtectSDK.InitEx();
    }

    public static void sendEventToDT(final String str) {
        instance.runOnGLThread(new Runnable() { // from class: com.bantu.trgame.TRGame.12
            @Override // java.lang.Runnable
            public void run() {
                try {
                    JSONObject jSONObject = new JSONObject(str);
                    if (jSONObject.getString("event").equals("loginGF")) {
                        SWProtectSDK.setUserInfo("", jSONObject.getString("uuid"), jSONObject.getString("acid"));
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        });
    }

    public static void initGameCenter(String str, String str2) {
        GameCenterConfig.Builder builder = new GameCenterConfig.Builder();
        builder.setAppId(str).setChannel(str2).setLoadLocalWeb(false);
        GameCenter.getInstance().init(builder.build());
    }

    public static void showGameCenter() {
        try {
            GameCenter.getInstance().show(instance);
        } catch (Exception e) {
            Log.e("cocos2dx", "GameCenter fail: " + e.getMessage());
        }
    }

    public static void userCenterLogin() {
        XinyueUser.Login();
    }

    public static void userCenterLogout() {
        XinyueUser.Logout();
    }

    public static boolean isUserCenterShowExitDialog() {
        if (XinyueUser.isShowExitDialog()) {
            userCenterExit();
            return true;
        }
        instance.runOnUiThread(new Runnable() { // from class: com.bantu.trgame.TRGame.13
            @Override // java.lang.Runnable
            public void run() {
                new AlertDialog.Builder(TRGame.instance).setTitle("退出").setMessage("是否退出游戏?").setPositiveButton("确定", new DialogInterface.OnClickListener() { // from class: com.bantu.trgame.TRGame.13.1
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i) {
                        TRGame tRGame = TRGame.instance;
                        TRGame.userCenterExit();
                    }
                }).setNegativeButton("取消", (DialogInterface.OnClickListener) null).show();
            }
        });
        return true;
    }

    public static void userCenterExit() {
        XinyueUser.Exit();
    }

    public static void initPayCenter() {
        XinyuePayV2.Init(mXinyuePayCallback);
    }

    public static void PayGetProductList() {
        XinyuePayV2.GetProductList();
    }

    public static void payCenterBuy(String str, String str2) {
        boolean z = true;
        isPaying = true;
        productPayId = str;
        extPayData = str2;
        List<XinyuePayV2Product> list = mProductList;
        if (list == null || list.size() == 0) {
            PayGetProductList();
            return;
        }
        int i = 0;
        while (true) {
            if (i >= mProductList.size()) {
                z = false;
                break;
            } else {
                if (mProductList.get(i).xinyueProductId.equals(str)) {
                    XinyuePayV2BuyParam xinyuePayV2BuyParam = new XinyuePayV2BuyParam();
                    xinyuePayV2BuyParam.xinyueProduct = mProductList.get(i);
                    xinyuePayV2BuyParam.ext = str2;
                    XinyuePayV2.Buy(xinyuePayV2BuyParam);
                    break;
                }
                i++;
            }
        }
        if (z) {
            return;
        }
        PayGetProductList();
    }
}
