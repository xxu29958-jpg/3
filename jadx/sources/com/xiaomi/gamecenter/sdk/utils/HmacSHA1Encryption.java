package com.xiaomi.gamecenter.sdk.utils;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: loaded from: classes3.dex */
public final class HmacSHA1Encryption {
    private static final String a = "HmacSHA1";
    private static final String b = "UTF-8";
    public static ChangeQuickRedirect changeQuickRedirect;

    public static String a(String str, String str2) throws Exception {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2}, null, changeQuickRedirect, true, 1816, new Class[]{String.class, String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        SecretKeySpec secretKeySpec = new SecretKeySpec(str2.getBytes("UTF-8"), a);
        Mac mac = Mac.getInstance(a);
        mac.init(secretKeySpec);
        return a(mac.doFinal(str.getBytes("UTF-8"))).toString();
    }

    public static String a(byte[] bArr, String str) throws Exception {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{bArr, str}, null, changeQuickRedirect, true, 1817, new Class[]{byte[].class, String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        SecretKeySpec secretKeySpec = new SecretKeySpec(str.getBytes("UTF-8"), a);
        Mac mac = Mac.getInstance(a);
        mac.init(secretKeySpec);
        return a(mac.doFinal(bArr)).toString();
    }

    public static StringBuilder a(byte[] bArr) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{bArr}, null, changeQuickRedirect, true, 1818, new Class[]{byte[].class}, StringBuilder.class);
        if (patchProxyResultProxy.isSupported) {
            return (StringBuilder) patchProxyResultProxy.result;
        }
        if (bArr == null) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        for (byte b2 : bArr) {
            sb.append(String.format("%02x", Byte.valueOf(b2)));
        }
        return sb;
    }

    public static String b(byte[] bArr, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{bArr, str}, null, changeQuickRedirect, true, 1819, new Class[]{byte[].class, String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        try {
            SecretKeySpec secretKeySpec = new SecretKeySpec(str.getBytes("UTF-8"), a);
            Mac mac = Mac.getInstance(a);
            mac.init(secretKeySpec);
            return a.a(mac.doFinal(bArr));
        } catch (Exception unused) {
            return null;
        }
    }
}
