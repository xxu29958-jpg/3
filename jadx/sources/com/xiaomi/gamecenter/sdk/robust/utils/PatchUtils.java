package com.xiaomi.gamecenter.sdk.robust.utils;

import android.content.Context;
import android.os.Build;
import android.os.Process;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.Constants;
import com.xiaomi.gamecenter.sdk.robust.MiPatchConstants;
import com.xiaomi.gamecenter.sdk.robust.MiPatchInfoProvider;
import com.xiaomi.gamecenter.sdk.robust.report.OneTrackImpl;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import com.xiaomi.onetrack.c.y;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileReader;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HashMap;
import javax.crypto.Cipher;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: loaded from: classes3.dex */
public class PatchUtils {
    private static char[] base64EncodeChars = {'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', Constants.OBJECT_TYPE, 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', 'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z', '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '+', '/'};

    private PatchUtils() {
    }

    private static String encode(byte[] bArr) {
        String str;
        StringBuffer stringBuffer = new StringBuffer();
        int length = bArr.length;
        int i = 0;
        while (i < length) {
            int i2 = i + 1;
            byte b = bArr[i];
            int i3 = b & 255;
            if (i2 == length) {
                stringBuffer.append(base64EncodeChars[i3 >>> 2]);
                stringBuffer.append(base64EncodeChars[(b & 3) << 4]);
                str = "==";
            } else {
                int i4 = i + 2;
                byte b2 = bArr[i2];
                if (i4 == length) {
                    stringBuffer.append(base64EncodeChars[i3 >>> 2]);
                    stringBuffer.append(base64EncodeChars[((b & 3) << 4) | ((b2 & 240) >>> 4)]);
                    stringBuffer.append(base64EncodeChars[(b2 & 15) << 2]);
                    str = "=";
                } else {
                    i += 3;
                    byte b3 = bArr[i4];
                    stringBuffer.append(base64EncodeChars[i3 >>> 2]);
                    stringBuffer.append(base64EncodeChars[((b & 3) << 4) | ((b2 & 240) >>> 4)]);
                    stringBuffer.append(base64EncodeChars[((b2 & 15) << 2) | ((b3 & 192) >>> 6)]);
                    stringBuffer.append(base64EncodeChars[b3 & 63]);
                }
            }
            stringBuffer.append(str);
            break;
        }
        return stringBuffer.toString();
    }

    private static byte[] encryptAesEcb(String str, byte[] bArr) {
        if (bArr != null) {
            try {
                if (bArr.length != 0) {
                    if (bArr.length != 16 && bArr.length != 32) {
                        throw new IllegalArgumentException("Key length != 16");
                    }
                    SecretKeySpec secretKeySpec = new SecretKeySpec(bArr, "AES");
                    Cipher cipher = Cipher.getInstance("AES/ECB/PKCS5Padding");
                    cipher.init(1, secretKeySpec);
                    return cipher.doFinal(str.getBytes());
                }
            } catch (Exception unused) {
                return null;
            }
        }
        throw new IllegalArgumentException("Key is null");
    }

    public static String file2MD5(File file) {
        int i;
        try {
            byte[] bArr = new byte[8192];
            MessageDigest messageDigest = MessageDigest.getInstance("MD5");
            FileInputStream fileInputStream = new FileInputStream(file);
            while (true) {
                int i2 = fileInputStream.read(bArr);
                if (i2 == -1) {
                    break;
                }
                messageDigest.update(bArr, 0, i2);
            }
            byte[] bArrDigest = messageDigest.digest();
            StringBuilder sb = new StringBuilder(bArrDigest.length * 2);
            for (byte b : bArrDigest) {
                int i3 = b & 255;
                if (i3 < 16) {
                    sb.append(SDefine.p);
                }
                sb.append(Integer.toHexString(i3));
            }
            return sb.toString();
        } catch (UnsupportedEncodingException e) {
            throw new RuntimeException("UnsupportedEncodingException", e);
        } catch (IOException e2) {
            e2.printStackTrace();
            return "";
        } catch (NoSuchAlgorithmException e3) {
            throw new RuntimeException("NoSuchAlgorithmException", e3);
        }
    }

    private static String getAESOaid(MiPatchInfoProvider miPatchInfoProvider) {
        String oaid = OneTrackImpl.getOAID();
        if (!TextUtils.isEmpty(oaid)) {
            return encode(encryptAesEcb(oaid, "629C32F1BA753C1E".getBytes(StandardCharsets.UTF_8)));
        }
        PatchReportUtils.reportByWorkThread(402, miPatchInfoProvider);
        return oaid;
    }

    public static String getCurrentProcessName(Context context) {
        try {
            BufferedReader bufferedReader = new BufferedReader(new FileReader(new File("/proc/" + Process.myPid() + "/cmdline")));
            String strTrim = bufferedReader.readLine().trim();
            bufferedReader.close();
            return strTrim;
        } catch (Throwable unused) {
            return context.getPackageName();
        }
    }

    public static HashMap<String, String> getRequestParams(Context context, MiPatchInfoProvider miPatchInfoProvider) {
        HashMap<String, String> map = new HashMap<>();
        if (context == null || miPatchInfoProvider == null) {
            PatchReportUtils.reportByWorkThread(401, miPatchInfoProvider);
            return map;
        }
        String currentDate = DeviceUtils.getCurrentDate();
        map.put(y.b, miPatchInfoProvider.getAppId());
        map.put("versionCode", miPatchInfoProvider.getVersionCode());
        map.put("androidApi", Build.VERSION.SDK_INT + "");
        map.put("deviceName", DeviceUtils.getUserAgent());
        map.put("osVersion", DeviceUtils.getOSVersion());
        map.put("oaid", getAESOaid(miPatchInfoProvider));
        map.put("timeStamp", currentDate);
        map.put(OneTrackParams.CommonParams.EXTRA, miPatchInfoProvider.getExtra());
        HashMap<String, String> properties = miPatchInfoProvider.getProperties();
        if (properties != null && !properties.isEmpty()) {
            for (String str : properties.keySet()) {
                map.put(str, properties.get(str));
            }
        }
        map.put("sign", DeviceUtils.getSign(miPatchInfoProvider.getAppId(), currentDate));
        return map;
    }

    public static String getServerUrl(boolean z) {
        return z ? MiPatchConstants.PATCH_SERVER_TEST : MiPatchConstants.PATCH_SERVER;
    }
}
