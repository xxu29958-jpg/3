package com.xiaomi.gamecenter.sdk.hy.dj.utils;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.util.Date;
import java.util.Random;
import java.util.UUID;
import javax.crypto.Cipher;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: loaded from: classes3.dex */
public class AESUtils {
    public static ChangeQuickRedirect changeQuickRedirect;

    public static String a(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 796, new Class[]{String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        String strA = null;
        try {
            int iNextInt = new Random(new Date().getTime()).nextInt(10);
            String str2 = iNextInt + UUID.randomUUID().toString().replace("-", "").substring(0, iNextInt);
            strA = a(str2, str);
            return str2 + strA;
        } catch (Exception unused) {
            return strA;
        }
    }

    public static String a(String str, String str2) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2}, null, changeQuickRedirect, true, 793, new Class[]{String.class, String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (str2 == null || str2.equals("")) {
            return "";
        }
        byte[] bArrDoFinal = new byte[0];
        try {
            SecretKeySpec secretKeySpecC = c(str);
            Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
            cipher.init(1, secretKeySpecC, new IvParameterSpec("0102030405060708".getBytes()));
            bArrDoFinal = cipher.doFinal(str2.getBytes("UTF-8"));
        } catch (Exception unused) {
        }
        return Base64Utils.a(bArrDoFinal);
    }

    public static String b(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 797, new Class[]{String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        try {
            int iIntValue = Integer.valueOf(str.substring(0, 1)).intValue();
            int i = iIntValue + 1;
            return b(iIntValue + str.substring(1, i), str.substring(i));
        } catch (Exception unused) {
            return null;
        }
    }

    public static String b(String str, String str2) throws Exception {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2}, null, changeQuickRedirect, true, 794, new Class[]{String.class, String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        SecretKeySpec secretKeySpecC = c(str);
        Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
        cipher.init(2, secretKeySpecC, new IvParameterSpec("0102030405060708".getBytes()));
        new Base64Utils();
        return new String(cipher.doFinal(Base64Utils.a(str2)));
    }

    private static SecretKeySpec c(String str) throws Exception {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 795, new Class[]{String.class}, SecretKeySpec.class);
        if (patchProxyResultProxy.isSupported) {
            return (SecretKeySpec) patchProxyResultProxy.result;
        }
        byte[] bytes = str.getBytes("UTF-8");
        byte[] bArr = new byte[16];
        for (int i = 0; i < bytes.length && i < 16; i++) {
            bArr[i] = bytes[i];
        }
        return new SecretKeySpec(bArr, "AES");
    }
}
