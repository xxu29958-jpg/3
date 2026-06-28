package com.xiaomi.gamecenter.reportsdk.utils;

import android.text.TextUtils;
import cn.thinkingdata.core.router.TRouterMap;
import java.util.Random;

/* JADX INFO: loaded from: classes3.dex */
public class ReportUtils {
    public static final byte[] URL_KEY = "_&L^W%&*20120724#$U%I)M%I^@".getBytes();

    public static String decryptUrl(String str) {
        return new String(encryptUrl(Base64.decode(str)));
    }

    public static byte[] encrypt(byte[] bArr, byte[] bArr2) {
        if (bArr == null) {
            return null;
        }
        if (bArr2 == null) {
            return bArr;
        }
        int length = bArr.length;
        int length2 = bArr2.length;
        byte[] bArr3 = new byte[length];
        for (int i = 0; i < length; i += length2) {
            for (int i2 = 0; i2 < length2; i2++) {
                int i3 = i + i2;
                if (i3 < length) {
                    bArr3[i3] = (byte) (bArr[i3] ^ bArr2[i2]);
                }
            }
        }
        return bArr3;
    }

    public static String encryptUrl(String str) {
        return (str == null || str.length() < 1) ? "" : Base64.encode(encryptUrl(str.getBytes()));
    }

    public static byte[] encryptUrl(byte[] bArr) {
        return encrypt(bArr, URL_KEY);
    }

    public static String[] getSecurityParameters(String str, String str2, String str3) {
        StringBuilder sb = new StringBuilder();
        if (!TextUtils.isEmpty(str)) {
            sb.append(str);
            sb.append("_");
        }
        if (!TextUtils.isEmpty(str2)) {
            sb.append(str2);
            sb.append("_");
        }
        if (!TextUtils.isEmpty(str3)) {
            sb.append(str3);
            sb.append("_");
        }
        if (sb.length() > 0) {
            sb.deleteCharAt(sb.length() - 1);
            String string = sb.toString();
            if (string.length() == 0) {
                return null;
            }
            try {
                byte[] bytes = string.getBytes("UTF-8");
                if (bytes != null && bytes.length > 0) {
                    String md5 = MD5.getMD5(bytes);
                    if (!TextUtils.isEmpty(md5)) {
                        int length = md5.length();
                        Random random = new Random(System.currentTimeMillis());
                        int iNextInt = random.nextInt(length - 3);
                        int iNextInt2 = iNextInt + 1 + random.nextInt((length - iNextInt) - 1);
                        return new String[]{md5.substring(iNextInt, iNextInt2), iNextInt + TRouterMap.DOT + (iNextInt2 - iNextInt)};
                    }
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
        return null;
    }
}
