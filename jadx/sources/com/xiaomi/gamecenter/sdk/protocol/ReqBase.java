package com.xiaomi.gamecenter.sdk.protocol;

import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.request.QHttpResponse;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.utils.AESEncryption;
import com.xiaomi.gamecenter.sdk.utils.HmacSHA1Encryption;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ReqBase {
    private static final String a = Logger.DEF_TAG + ".ReqBase";
    public static ChangeQuickRedirect changeQuickRedirect;

    public String a(byte[] bArr, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{bArr, str}, this, changeQuickRedirect, false, 1044, new Class[]{byte[].class, String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (str == null) {
            str = "";
        }
        try {
            return HmacSHA1Encryption.b(bArr, str);
        } catch (Exception unused) {
            return null;
        }
    }

    public JSONObject a(QHttpResponse qHttpResponse) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{qHttpResponse}, this, changeQuickRedirect, false, 1045, new Class[]{QHttpResponse.class}, JSONObject.class);
        if (patchProxyResultProxy.isSupported) {
            return (JSONObject) patchProxyResultProxy.result;
        }
        try {
            String str = new String(AESEncryption.d(com.xiaomi.gamecenter.sdk.utils.a.a(new String(qHttpResponse.a(), "UTF-8")), ProDefine.I.getBytes()), "UTF-8");
            Logger.d(a, "Menu Info response = ".concat(str));
            return new JSONObject(str);
        } catch (Exception unused) {
            return null;
        }
    }
}
