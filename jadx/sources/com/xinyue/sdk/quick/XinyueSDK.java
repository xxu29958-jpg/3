package com.xinyue.sdk.quick;

import android.util.Base64;
import android.util.Log;
import com.alipay.sdk.m.x.c;
import com.loopj.android.http.RequestParams;
import com.xiaomi.gamecenter.sdk.ChannelPreference;
import com.xiaomi.gamecenter.sdk.request.MiHttpUtils;
import com.xiaomi.onetrack.b.l;
import com.xiaomi.onetrack.c.y;
import cz.msebera.android.httpclient.client.methods.HttpPost;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.io.UnsupportedEncodingException;
import java.net.URL;
import java.security.InvalidKeyException;
import java.security.KeyFactory;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.PublicKey;
import java.security.spec.InvalidKeySpecException;
import java.security.spec.X509EncodedKeySpec;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.UUID;
import javax.crypto.BadPaddingException;
import javax.crypto.Cipher;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class XinyueSDK {
    private static final String TAG = "[xinyue]";

    private static void Post(final String str, final HashMap<String, String> map, final String str2, final XinyueHttpListener xinyueHttpListener) {
        new Thread() { // from class: com.xinyue.sdk.quick.XinyueSDK.4
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                String responseMessage;
                super.run();
                XinyueResponse xinyueResponse = new XinyueResponse();
                Log.d("[xinyue]", "post urlString = ");
                Log.d("[xinyue]", "post jsonParam = ");
                try {
                    HttpsURLConnection httpsURLConnection = (HttpsURLConnection) new URL(str).openConnection();
                    httpsURLConnection.setDoOutput(true);
                    httpsURLConnection.setConnectTimeout(MiHttpUtils.a);
                    httpsURLConnection.setDoInput(true);
                    httpsURLConnection.setUseCaches(false);
                    httpsURLConnection.setInstanceFollowRedirects(true);
                    httpsURLConnection.setRequestMethod(HttpPost.METHOD_NAME);
                    httpsURLConnection.setRequestProperty("Content-Type", RequestParams.APPLICATION_JSON);
                    long jCurrentTimeMillis = System.currentTimeMillis() / 1000;
                    String string = UUID.randomUUID().toString();
                    String strMd5 = XinyueSDK.md5(str2);
                    JSONObject jSONObject = new JSONObject();
                    try {
                        jSONObject.put("random", string);
                        jSONObject.put("timestamp", jCurrentTimeMillis);
                        jSONObject.put("md5", strMd5);
                    } catch (JSONException unused) {
                    }
                    String strEncryptString = XinyueSDK.encryptString(jSONObject.toString(), XinyueSDK.parsePublicKey("-----BEGIN PUBLIC KEY-----\nMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEArHcSO8LPKwtvok20dHHh\nqsmvTRZASkVSO7drb+Doqd2bAvOI/aRnl2EXB4MmqWPHGDR/9MuckcjrMPBPJxYi\n2QjxQRFv6POyHPSAmW361eBkE08KcIzqanUEvMjusMU7gOl1hKIQ9VmSvpbTddwU\n2Sa8RY2hXBf4lRQRnJ1sh217z2BnmQjALOBHSFMeWkD1sEVmS4x9Z+P9cnK0njQC\nXTALGjYtm+waXR+07in/6/hInL3YX32Ypydc0EX0qbOU91dNZhVc7Lb2JxLtc4ml\nJWZH5KOMoDQe5h2WAc1KBI71A0FjORO1Khjao4zW0HpYEUmXO/87lIm2Hc/6Y+ui\nkwIDAQAB\n-----END PUBLIC KEY-----"));
                    Log.d("[xinyue]", "run: signature = " + strEncryptString);
                    httpsURLConnection.setRequestProperty("X-Signature", strEncryptString);
                    HashMap map2 = map;
                    if (map2 != null) {
                        for (Map.Entry entry : map2.entrySet()) {
                            httpsURLConnection.setRequestProperty((String) entry.getKey(), (String) entry.getValue());
                        }
                    }
                    OutputStreamWriter outputStreamWriter = new OutputStreamWriter(httpsURLConnection.getOutputStream(), "UTF-8");
                    String str3 = str2;
                    if (str3 != null && str3 != "") {
                        outputStreamWriter.append((CharSequence) str3);
                    }
                    outputStreamWriter.flush();
                    outputStreamWriter.close();
                    if (httpsURLConnection.getResponseCode() == 200) {
                        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(httpsURLConnection.getInputStream(), "UTF-8"));
                        StringBuffer stringBuffer = new StringBuffer();
                        while (true) {
                            String line = bufferedReader.readLine();
                            if (line == null) {
                                break;
                            } else {
                                stringBuffer.append(line);
                            }
                        }
                        bufferedReader.close();
                        Log.d("[xinyue]", "post body = ");
                        xinyueResponse.jsonString = stringBuffer.toString();
                        HashMap<String, Object> map3 = new HashMap<>();
                        try {
                            JSONObject jSONObject2 = new JSONObject(stringBuffer.toString());
                            int i = jSONObject2.getInt(com.xiaomi.onetrack.g.a.d);
                            String string2 = jSONObject2.getString("msg");
                            if (i == 0) {
                                JSONObject jSONObject3 = jSONObject2.getJSONObject("data");
                                Iterator<String> itKeys = jSONObject3.keys();
                                while (itKeys.hasNext()) {
                                    String next = itKeys.next();
                                    map3.put(next, jSONObject3.get(next));
                                }
                                xinyueResponse.code = i;
                                xinyueResponse.message = string2;
                                xinyueResponse.data = map3;
                            } else {
                                xinyueResponse.code = i;
                                xinyueResponse.message = string2;
                                xinyueResponse.data = new HashMap<>();
                            }
                        } catch (JSONException unused2) {
                            xinyueResponse.code = 1;
                            responseMessage = "JSON ERROR !";
                            xinyueResponse.message = responseMessage;
                        }
                        xinyueHttpListener.OnResponse(xinyueResponse);
                    }
                    Log.e("[xinyue]", "post Error = " + httpsURLConnection.getResponseCode());
                    xinyueResponse.code = httpsURLConnection.getResponseCode();
                    responseMessage = httpsURLConnection.getResponseMessage();
                    xinyueResponse.message = responseMessage;
                    xinyueHttpListener.OnResponse(xinyueResponse);
                } catch (Exception e) {
                    xinyueResponse.code = -1;
                    xinyueResponse.message = e.getMessage();
                    xinyueResponse.jsonString = "";
                    xinyueHttpListener.OnResponse(xinyueResponse);
                }
            }
        }.start();
    }

    private static void Post(String str, HashMap<String, String> map, HashMap<String, Object> map2, XinyueHttpListener xinyueHttpListener) {
        Post(str, map, getGeneralParam(map2), xinyueHttpListener);
    }

    private static void Post(String str, HashMap<String, String> map, JSONObject jSONObject, XinyueHttpListener xinyueHttpListener) {
        Post(str, map, jSONObject.toString(), xinyueHttpListener);
    }

    public static void createUid(XinyueHttpListener xinyueHttpListener) {
        String userV3Path = getUserV3Path("/uuid/uid/create");
        HashMap<String, Object> generalParam = getGeneralParam();
        generalParam.put("uuid", Long.valueOf(XinyueUser.getUuid()));
        Post(userV3Path, getUUIDHeader(), generalParam, xinyueHttpListener);
    }

    public static String encryptString(String str, PublicKey publicKey) {
        StringBuilder sbA;
        String message;
        String strEncodeToString = "";
        try {
            Cipher cipher = Cipher.getInstance("RSA/ECB/PKCS1Padding");
            cipher.init(1, publicKey);
            strEncodeToString = Base64.encodeToString(cipher.doFinal(str.getBytes("UTF-8")), 2);
            Log.d("[xinyue]", "encryptString: " + strEncodeToString);
            return strEncodeToString;
        } catch (UnsupportedEncodingException e) {
            sbA = a.a("encryptString: ");
            message = e.getMessage();
            Log.e("[xinyue]", sbA.append(message).toString());
            return strEncodeToString;
        } catch (InvalidKeyException e2) {
            sbA = a.a("encryptString: ");
            message = e2.getMessage();
            Log.e("[xinyue]", sbA.append(message).toString());
            return strEncodeToString;
        } catch (NoSuchAlgorithmException e3) {
            sbA = a.a("encryptString: ");
            message = e3.getMessage();
            Log.e("[xinyue]", sbA.append(message).toString());
            return strEncodeToString;
        } catch (BadPaddingException e4) {
            sbA = a.a("encryptString: ");
            message = e4.getMessage();
            Log.e("[xinyue]", sbA.append(message).toString());
            return strEncodeToString;
        } catch (IllegalBlockSizeException e5) {
            sbA = a.a("encryptString: ");
            message = e5.getMessage();
            Log.e("[xinyue]", sbA.append(message).toString());
            return strEncodeToString;
        } catch (NoSuchPaddingException e6) {
            sbA = a.a("encryptString: ");
            message = e6.getMessage();
            Log.e("[xinyue]", sbA.append(message).toString());
            return strEncodeToString;
        }
    }

    private static String getBaseUrl() {
        return XinyueUser.mConfig.getUrl();
    }

    private static String getGeneralParam(HashMap<String, Object> map) {
        try {
            JSONObject jSONObject = new JSONObject();
            for (Map.Entry<String, Object> entry : map.entrySet()) {
                jSONObject.put(entry.getKey(), entry.getValue());
            }
            return jSONObject.toString();
        } catch (JSONException unused) {
            return "";
        }
    }

    private static HashMap<String, Object> getGeneralParam() {
        return new HashMap<String, Object>() { // from class: com.xinyue.sdk.quick.XinyueSDK.3
            {
                put(y.b, this.val$config.XinyueAppId);
                put(l.m, "Android");
                put("deviceId", this.val$config.getDeviceId());
                put("deviceIdXinyue", this.val$config.getDeviceIdXinyue());
                put("systemName", this.val$config.getSystemName());
                put("systemVersion", this.val$config.getSystemVersion());
                put("manufacturer", this.val$config.getManufacturer());
                put("model", this.val$config.getModel());
                put("deviceLocal", this.val$config.getLocal());
                put("packageName", this.val$config.getPackageName());
                put("sdkVersion", XinyueUser.GetVersion());
            }
        };
    }

    private static String getPath(String str, String str2) {
        return getPath(str, str2, c.d);
    }

    private static String getPath(String str, String str2, String str3) {
        return getBaseUrl() + "/" + str + "/api/" + str3 + str2;
    }

    public static void getProductList(XinyueHttpListener xinyueHttpListener) {
        Post(getPath("service_pay", "/client/products"), getUidHeader(), getGeneralParam(), xinyueHttpListener);
    }

    private static HashMap<String, String> getUUIDHeader() {
        return new HashMap<String, String>() { // from class: com.xinyue.sdk.quick.XinyueSDK.1
            {
                put("Authorization", a.a("Bearer ").append(XinyueUser.getUuidToken()).toString());
            }
        };
    }

    private static HashMap<String, String> getUidHeader() {
        return new HashMap<String, String>() { // from class: com.xinyue.sdk.quick.XinyueSDK.2
            {
                put("Authorization", a.a("Bearer ").append(XinyueUser.getUidToken()).toString());
            }
        };
    }

    public static void getUidList(final XinyueHttpListener xinyueHttpListener) {
        String userV3Path = getUserV3Path("/uuid/uid/list");
        HashMap<String, Object> generalParam = getGeneralParam();
        generalParam.put("uuid", Long.valueOf(XinyueUser.getUuid()));
        Post(userV3Path, getUUIDHeader(), generalParam, new XinyueHttpListener() { // from class: com.xinyue.sdk.quick.XinyueSDK$$ExternalSyntheticLambda2
            @Override // com.xinyue.sdk.quick.XinyueHttpListener
            public final void OnResponse(XinyueResponse xinyueResponse) {
                XinyueSDK.lambda$getUidList$2(xinyueHttpListener, xinyueResponse);
            }
        });
    }

    private static String getUserV3Path(String str) {
        return getPath("service_user", str, "v3");
    }

    static /* synthetic */ void lambda$getUidList$1(XinyueResponse xinyueResponse, XinyueHttpListener xinyueHttpListener, XinyueResponse xinyueResponse2) {
        String string = "";
        if (xinyueResponse.code == 0) {
            try {
                if (xinyueResponse2.data.containsKey("uid")) {
                    string = xinyueResponse2.data.get("uid").toString();
                } else {
                    Log.d("[xinyue]", "创建账号错误！");
                }
            } catch (Exception unused) {
            }
        }
        if (string.isEmpty()) {
            xinyueHttpListener.OnResponse(xinyueResponse2);
        } else {
            uidLogin(string, xinyueHttpListener);
        }
    }

    static /* synthetic */ void lambda$getUidList$2(final XinyueHttpListener xinyueHttpListener, final XinyueResponse xinyueResponse) {
        Log.d("[xinyue]", a.a("uid 列表回调 :").append(xinyueResponse.data.toString()).toString());
        if (xinyueResponse.code != 0) {
            xinyueHttpListener.OnResponse(xinyueResponse);
            return;
        }
        ArrayList arrayList = new ArrayList();
        try {
            JSONArray jSONArray = (JSONArray) xinyueResponse.data.get("list");
            for (int i = 0; i < jSONArray.length(); i++) {
                arrayList.add(jSONArray.getString(i));
            }
        } catch (Exception unused) {
        }
        if (arrayList.isEmpty()) {
            createUid(new XinyueHttpListener() { // from class: com.xinyue.sdk.quick.XinyueSDK$$ExternalSyntheticLambda1
                @Override // com.xinyue.sdk.quick.XinyueHttpListener
                public final void OnResponse(XinyueResponse xinyueResponse2) {
                    XinyueSDK.lambda$getUidList$1(xinyueResponse, xinyueHttpListener, xinyueResponse2);
                }
            });
        } else {
            uidLogin((String) arrayList.get(0), xinyueHttpListener);
        }
    }

    static /* synthetic */ void lambda$sdkLogin$0(XinyueHttpListener xinyueHttpListener, XinyueResponse xinyueResponse) {
        if (xinyueResponse.code != 0) {
            xinyueHttpListener.OnResponse(xinyueResponse);
            return;
        }
        XinyueUser.setUuid(((Integer) xinyueResponse.data.get("uuid")).intValue());
        XinyueUser.setUuidToken(xinyueResponse.data.get("token").toString());
        getUidList(xinyueHttpListener);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String md5(String str) {
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("MD5");
            messageDigest.update(str.getBytes());
            return toHexString(messageDigest.digest());
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException(e);
        }
    }

    public static void orderCreate(XinyuePayV2BuyParam xinyuePayV2BuyParam, XinyueHttpListener xinyueHttpListener) {
        String path = getPath("service_pay", "/client/order/create/quick");
        HashMap<String, Object> generalParam = getGeneralParam();
        generalParam.put("productId", xinyuePayV2BuyParam.xinyueProduct.xinyueProductId);
        generalParam.put("data", xinyuePayV2BuyParam.ext);
        Post(path, getUidHeader(), generalParam, xinyueHttpListener);
    }

    public static PublicKey parsePublicKey(String str) {
        StringBuilder sbA;
        String message;
        try {
            return KeyFactory.getInstance("RSA").generatePublic(new X509EncodedKeySpec(Base64.decode(str.replace("-----BEGIN PUBLIC KEY-----", "").replace("-----END PUBLIC KEY-----", "").replaceAll("\\s", ""), 2)));
        } catch (NoSuchAlgorithmException e) {
            sbA = a.a("parsePublicKey: ");
            message = e.getMessage();
            Log.e("[xinyue]", sbA.append(message).toString());
            return null;
        } catch (InvalidKeySpecException e2) {
            sbA = a.a("parsePublicKey: ");
            message = e2.getMessage();
            Log.e("[xinyue]", sbA.append(message).toString());
            return null;
        } catch (Exception e3) {
            sbA = a.a("parsePublicKey: ");
            message = e3.getMessage();
            Log.e("[xinyue]", sbA.append(message).toString());
            return null;
        }
    }

    public static void sdkInit(XinyueUserConfig xinyueUserConfig, XinyueHttpListener xinyueHttpListener) {
        Log.d("[xinyue]", "初始化 SDK.");
        String userV3Path = getUserV3Path("/client/sdk/init");
        HashMap<String, Object> generalParam = getGeneralParam();
        generalParam.put(y.b, xinyueUserConfig.XinyueAppId);
        Post(userV3Path, (HashMap<String, String>) null, generalParam, xinyueHttpListener);
        Log.d("[xinyue]", "初始化 SDK.");
    }

    public static void sdkLogin(String str, final XinyueHttpListener xinyueHttpListener) {
        thirdLogin(str, new XinyueHttpListener() { // from class: com.xinyue.sdk.quick.XinyueSDK$$ExternalSyntheticLambda0
            @Override // com.xinyue.sdk.quick.XinyueHttpListener
            public final void OnResponse(XinyueResponse xinyueResponse) {
                XinyueSDK.lambda$sdkLogin$0(xinyueHttpListener, xinyueResponse);
            }
        });
    }

    public static void sdkPay(XinyuePayV2BuyParam xinyuePayV2BuyParam, XinyueHttpListener xinyueHttpListener) {
        orderCreate(xinyuePayV2BuyParam, xinyueHttpListener);
    }

    public static void thirdLogin(String str, XinyueHttpListener xinyueHttpListener) {
        String userV3Path = getUserV3Path("/uuid/login/third");
        HashMap<String, Object> generalParam = getGeneralParam();
        generalParam.put(ChannelPreference.a, "quick");
        generalParam.put("payload", str);
        Post(userV3Path, (HashMap<String, String>) null, generalParam, xinyueHttpListener);
    }

    private static String toHexString(byte[] bArr) {
        StringBuilder sb = new StringBuilder();
        for (byte b : bArr) {
            String hexString = Integer.toHexString(b & 255);
            if (hexString.length() == 1) {
                sb.append('0');
            }
            sb.append(hexString);
        }
        return sb.toString();
    }

    public static void uidLogin(String str, XinyueHttpListener xinyueHttpListener) {
        String userV3Path = getUserV3Path("/uuid/uid/login");
        HashMap<String, Object> generalParam = getGeneralParam();
        generalParam.put("uid", str);
        Post(userV3Path, getUUIDHeader(), generalParam, xinyueHttpListener);
    }
}
