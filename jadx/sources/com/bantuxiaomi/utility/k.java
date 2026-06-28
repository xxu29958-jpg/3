package com.bantuxiaomi.utility;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.StatFs;
import android.support.annotation.Nullable;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;
import com.bantuxiaomi.ex.ExUtils;
import com.bantuxiaomi.net.Connect;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import cz.msebera.android.httpclient.message.TokenParser;
import java.io.File;
import java.net.URL;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Locale;
import java.util.Map;
import java.util.SortedMap;
import java.util.TreeMap;
import javax.crypto.Cipher;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: compiled from: Utils.java */
/* JADX INFO: loaded from: classes.dex */
public final class k {
    private static final String a = "BaseLib";

    public static String a(String inputStr) {
        char[] hexDigits = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'B', 'C', 'D', 'E', 'F'};
        try {
            byte[] btInput = inputStr.getBytes();
            MessageDigest mdInst = MessageDigest.getInstance("MD5");
            mdInst.update(btInput);
            byte[] md = mdInst.digest();
            int j = md.length;
            char[] str = new char[j * 2];
            int k = 0;
            for (byte byte0 : md) {
                int k2 = k + 1;
                str[k] = hexDigits[(byte0 >>> 4) & 15];
                k = k2 + 1;
                str[k2] = hexDigits[byte0 & 15];
            }
            return new String(str);
        } catch (Exception e) {
            e.printStackTrace();
            return "";
        }
    }

    public static String b(String str) {
        MessageDigest messageDigest = null;
        try {
            messageDigest = MessageDigest.getInstance("MD5");
            messageDigest.reset();
            messageDigest.update(str.getBytes("UTF-8"));
        } catch (Exception e) {
            e.printStackTrace();
        }
        byte[] byteArray = messageDigest.digest();
        StringBuffer md5StrBuff = new StringBuffer();
        for (int i = 0; i < byteArray.length; i++) {
            if (Integer.toHexString(byteArray[i] & 255).length() == 1) {
                md5StrBuff.append(SDefine.p).append(Integer.toHexString(byteArray[i] & 255));
            } else {
                md5StrBuff.append(Integer.toHexString(byteArray[i] & 255));
            }
        }
        return md5StrBuff.toString();
    }

    private static String a(byte[] byteStr) {
        StringBuffer md5StrBuff = new StringBuffer();
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("MD5");
            messageDigest.reset();
            messageDigest.update(byteStr);
            byte[] byteArray = messageDigest.digest();
            for (int i = 0; i < byteArray.length; i++) {
                if (Integer.toHexString(byteArray[i] & 255).length() == 1) {
                    md5StrBuff.append(SDefine.p).append(Integer.toHexString(byteArray[i] & 255));
                } else {
                    md5StrBuff.append(Integer.toHexString(byteArray[i] & 255));
                }
            }
        } catch (NoSuchAlgorithmException e) {
            e.printStackTrace();
        }
        return md5StrBuff.toString();
    }

    @SuppressLint({"TrulyRandom"})
    public static String a(String input, String key) {
        byte[] crypted = null;
        try {
            SecretKeySpec skey = new SecretKeySpec(key.getBytes(), "AES");
            Cipher cipher = Cipher.getInstance("AES/ECB/PKCS5Padding");
            cipher.init(1, skey);
            crypted = cipher.doFinal(input.getBytes());
        } catch (Exception e) {
            System.out.println(e.toString());
        }
        return Base64.encodeToString(crypted, 0);
    }

    public static String b(String input, String key) {
        byte[] output = null;
        try {
            SecretKeySpec skey = new SecretKeySpec(key.getBytes(), "AES");
            Cipher cipher = Cipher.getInstance("AES/ECB/PKCS5Padding");
            cipher.init(2, skey);
            output = cipher.doFinal(Base64.decode(input, 0));
        } catch (Exception e) {
            ExUtils.printThrowableInfo(e);
        }
        return new String(output);
    }

    public static String a(Context context) {
        try {
            return a(context.getPackageManager().getPackageInfo(context.getPackageName(), 64).signatures[0].toByteArray());
        } catch (PackageManager.NameNotFoundException e) {
            e.printStackTrace();
            return "";
        }
    }

    public static String a() {
        return String.valueOf(b()) + "SDK".toLowerCase(Locale.getDefault());
    }

    public static String b() {
        return String.valueOf((String.valueOf("QU") + "IC").toLowerCase(Locale.getDefault())) + "SDK".substring("SDK".length() - 1, "SDK".length()).toLowerCase(Locale.getDefault());
    }

    public static String b(Context context) {
        try {
            PackageManager packageManager = context.getApplicationContext().getPackageManager();
            ApplicationInfo applicationInfo = packageManager.getApplicationInfo(context.getPackageName(), 0);
            return (String) packageManager.getApplicationLabel(applicationInfo);
        } catch (PackageManager.NameNotFoundException e) {
            return "";
        }
    }

    private static void e() {
    }

    private static void b(Context context, String code, String params) {
        try {
            Connect.getInstance().a(context, code, params);
        } catch (Exception e) {
            Log.e("BaseLib", "uploadNode ex:" + e.toString());
        }
    }

    public static void a(Context context, String code, String params, @Nullable String deviceID) {
        try {
            Connect.getInstance().a(context, code, params, deviceID);
        } catch (Exception e) {
            Log.e("BaseLib", " Connect postMsg ex:" + e.toString());
        }
    }

    private static int e(Context context) {
        PackageManager manager = context.getPackageManager();
        try {
            int code = manager.getPackageInfo(context.getPackageName(), 0).versionCode;
            return code;
        } catch (PackageManager.NameNotFoundException e) {
            e.printStackTrace();
            return 0;
        }
    }

    public static String a(Map<String, String> params) {
        SortedMap<String, String> sortedParams = new TreeMap<>(params);
        StringBuilder sb = new StringBuilder();
        for (String key : sortedParams.keySet()) {
            String val = sortedParams.get(key);
            if (val != null) {
                if (!val.isEmpty()) {
                    StringBuilder sbAppend = sb.append(key).append("=");
                    boolean z = val == null || "".equals(val.trim()) || com.bantuxiaomi.a.a.i.equalsIgnoreCase(val.trim()) || "<null>".equalsIgnoreCase(val.trim());
                    if (z) {
                        val = "";
                    }
                    sbAppend.append(val).append(com.alipay.sdk.m.s.a.n);
                }
            } else {
                Log.e("BaseLib", "val=null :" + key);
                sb.append(key).append("=0&");
            }
        }
        String sign = sb.toString();
        return b(String.valueOf(sign.substring(0, sign.length() - 1)) + "&f1e2660db201d70fdc75c09323c86eef");
    }

    private static boolean d(String str) {
        return str == null || "".equals(str.trim()) || com.bantuxiaomi.a.a.i.equalsIgnoreCase(str.trim()) || "<null>".equalsIgnoreCase(str.trim());
    }

    public static String a(String url, Map<String, String> map) {
        String mUrl = url;
        if (!TextUtils.isEmpty(url) && map != null && map.size() > 0) {
            for (Map.Entry<String, String> entry : map.entrySet()) {
                String key = entry.getKey();
                String strEncode = Uri.encode(entry.getValue());
                if (TextUtils.isEmpty(mUrl)) {
                    mUrl = null;
                } else if (mUrl.startsWith("http:") || mUrl.startsWith("https:")) {
                    if (!TextUtils.isEmpty(key) && !TextUtils.isEmpty(strEncode)) {
                        mUrl = String.valueOf(e(mUrl) ? String.valueOf(mUrl) + com.alipay.sdk.m.s.a.n : String.valueOf(mUrl) + "?") + key + "=" + strEncode;
                    }
                }
            }
        }
        return mUrl;
    }

    private static String a(String url, String key, String value) {
        String url2;
        if (TextUtils.isEmpty(url)) {
            return null;
        }
        if ((url.startsWith("http:") || url.startsWith("https:")) && !TextUtils.isEmpty(key) && !TextUtils.isEmpty(value)) {
            if (e(url)) {
                url2 = String.valueOf(url) + com.alipay.sdk.m.s.a.n;
            } else {
                url2 = String.valueOf(url) + "?";
            }
            return String.valueOf(url2) + key + "=" + value;
        }
        return url;
    }

    private static boolean e(String url) {
        try {
            return !TextUtils.isEmpty(new URL(url).getQuery());
        } catch (Exception e) {
            Log.e("quicksdk", "containsParams erro: " + e.toString());
            return false;
        }
    }

    public static int c(Context context) {
        try {
            Intent batteryInfoIntent = context.getApplicationContext().registerReceiver(null, new IntentFilter("android.intent.action.BATTERY_CHANGED"));
            int level = batteryInfoIntent.getIntExtra(com.xiaomi.onetrack.b.a.d, 0);
            int batterySum = batteryInfoIntent.getIntExtra("scale", 100);
            return (level * 100) / batterySum;
        } catch (Exception e) {
            return -1;
        }
    }

    public static String c() {
        try {
            File file = Environment.getDataDirectory();
            StatFs statFs = new StatFs(file.getPath());
            long blockSizeLong = statFs.getBlockSizeLong();
            return String.valueOf((statFs.getBlockCountLong() * blockSizeLong) / 1048576);
        } catch (Exception e) {
            return SDefine.p;
        }
    }

    public static String d() {
        try {
            File file = Environment.getDataDirectory();
            StatFs statFs = new StatFs(file.getPath());
            long availableBlocksLong = statFs.getAvailableBlocksLong();
            long blockSizeLong = statFs.getBlockSizeLong();
            return String.valueOf((availableBlocksLong * blockSizeLong) / 1048576);
        } catch (Exception e) {
            return SDefine.p;
        }
    }

    public static String c(String input) {
        char[] c = input.toCharArray();
        for (int i = 0; i < c.length; i++) {
            if (c[i] == 12288) {
                c[i] = TokenParser.SP;
            } else if (c[i] > 65280 && c[i] < 65375) {
                c[i] = (char) (c[i] - 65248);
            }
        }
        return new String(c);
    }

    public static String d(Context context) {
        try {
            int labelRes = context.getPackageManager().getPackageInfo(context.getPackageName(), 0).applicationInfo.labelRes;
            return context.getResources().getString(labelRes);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public static void a(Context context, String key, String value) {
        SharedPreferences.Editor editor = context.getSharedPreferences("BaseLib", 0).edit();
        editor.putString(key, value);
        editor.apply();
    }

    public static String a(Context context, String key) {
        SharedPreferences preferences = context.getSharedPreferences("BaseLib", 0);
        try {
            String value = preferences.getString(key, "");
            return value;
        } catch (Exception e) {
            return "";
        }
    }

    private static boolean f(Context context) {
        return context.checkSelfPermission("android.permission.READ_PHONE_STATE") == 0;
    }

    private static String g(Context context) {
        String shared_im = a(context, "im");
        if (!shared_im.isEmpty()) {
            return shared_im;
        }
        if ((context.checkSelfPermission("android.permission.READ_PHONE_STATE") == 0) && Build.VERSION.SDK_INT < 29) {
            String im = ((TelephonyManager) context.getSystemService("phone")).getImei();
            a(context, "IM", im);
            return im;
        }
        return SDefine.p;
    }
}
