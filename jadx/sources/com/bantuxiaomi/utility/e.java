package com.bantuxiaomi.utility;

import javax.crypto.Cipher;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: compiled from: DES.java */
/* JADX INFO: loaded from: classes.dex */
public final class e {
    public static final String a = "DES/ECB/PKCS5Padding";

    private static String a(String encryptString, String encryptKey) throws Exception {
        SecretKeySpec key = new SecretKeySpec(encryptKey.getBytes(), "DES");
        Cipher cipher = Cipher.getInstance(a);
        cipher.init(1, key);
        return d.a(cipher.doFinal(encryptString.getBytes()));
    }

    private static String b(String decryptString, String decryptKey) throws Exception {
        byte[] byteMi = d.a(decryptString);
        SecretKeySpec key = new SecretKeySpec(decryptKey.getBytes(), "DES");
        Cipher cipher = Cipher.getInstance(a);
        cipher.init(2, key);
        byte[] decryptedData = cipher.doFinal(byteMi);
        return new String(decryptedData);
    }
}
