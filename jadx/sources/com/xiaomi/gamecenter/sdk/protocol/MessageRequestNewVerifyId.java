package com.xiaomi.gamecenter.sdk.protocol;

import android.content.Context;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.oauth.jar.BuildConfig;
import com.xiaomi.gamecenter.sdk.request.MiHttpUtils;
import com.xiaomi.gamecenter.sdk.request.QHttpRequest;
import com.xiaomi.gamecenter.sdk.request.QHttpResponse;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import com.xiaomi.gamecenter.sdk.utils.MD5;
import com.xiaomi.gamecenter.sdk.utils.ParamEntry;
import com.xiaomi.gamecenter.sdk.utils.SocketTouch;
import com.xiaomi.gamecenter.sdk.utils.f;
import com.xiaomi.onetrack.c.y;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes3.dex */
public class MessageRequestNewVerifyId {
    public static ChangeQuickRedirect changeQuickRedirect;
    ArrayList<ParamEntry> a = new ArrayList<>(4);
    private Context b;
    private String c;
    private String d;
    private String e;
    private String f;
    private String g;

    public MessageRequestNewVerifyId(Context context, String str, String str2, String str3, String str4, String str5) {
        this.b = context;
        this.c = str;
        this.d = str3;
        this.e = str4;
        this.f = str2;
        this.g = str5;
    }

    private String b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1037, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : DebugUtils.b() ? "http://tj-g-vm-staging-migc-bill014.kscn/rn/verify" : "https://hysdk.game.xiaomi.com/rn/verify";
    }

    private String c() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1038, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : DebugUtils.b() ? "KtmpVJRHtNgeMz7i" : "lDhModTw8IufDtiE";
    }

    public String a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1036, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (this.c == null) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        String string = this.c.toString();
        String strB = SocketTouch.b();
        String str = Client.g;
        this.a.add(new ParamEntry("pid", "7010"));
        this.a.add(new ParamEntry("uid", this.d));
        this.a.add(new ParamEntry("session", this.e));
        this.a.add(new ParamEntry("actionType", string));
        this.a.add(new ParamEntry(y.b, this.f));
        this.a.add(new ParamEntry("nonce", strB));
        this.a.add(new ParamEntry(OneTrackParams.CommonParams.UA, str));
        this.a.add(new ParamEntry("ver", BuildConfig.m));
        this.a.add(new ParamEntry("openId", this.g));
        String strA = f.a(this.a);
        Logger.d("verify param====" + strA + "&key=" + c());
        String strA2 = MD5.a(strA + "&key=" + c());
        sb.append(strA);
        StringBuilder sb2 = new StringBuilder("&sign=");
        sb2.append(strA2);
        sb.append(sb2.toString());
        Logger.d("verifyid request>>>>>" + sb.toString());
        try {
            QHttpResponse qHttpResponseA = new MiHttpUtils().a(QHttpRequest.a(b(), QHttpRequest.RequestMethod.POST, sb.toString().getBytes(), null, false), false);
            if (qHttpResponseA == null) {
                return "";
            }
            String str2 = new String(qHttpResponseA.a());
            Logger.e("verifyid response=".concat(str2));
            if (!TextUtils.isEmpty(str2)) {
                return str2;
            }
        } catch (Exception unused) {
        }
        return "";
    }
}
