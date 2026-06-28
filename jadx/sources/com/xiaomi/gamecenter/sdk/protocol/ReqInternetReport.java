package com.xiaomi.gamecenter.sdk.protocol;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.anti.bean.GameInfo;
import com.xiaomi.gamecenter.sdk.anti.bean.UserInfo;
import com.xiaomi.gamecenter.sdk.anti.core.d;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.request.MiHttpUtils;
import com.xiaomi.gamecenter.sdk.request.QHttpRequest;
import com.xiaomi.gamecenter.sdk.request.QHttpResponse;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.utils.AESEncryption;
import java.net.URLEncoder;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ReqInternetReport extends ReqBase {
    public static ChangeQuickRedirect changeQuickRedirect;
    byte[] a;
    private final Context b;

    public ReqInternetReport(Context context, MiAppEntry miAppEntry) {
        this.a = null;
        this.b = context;
        StringBuilder sb = new StringBuilder();
        UserInfo userInfoK = d.a().k();
        GameInfo gameInfoH = d.a().h();
        if (userInfoK != null) {
            long j = Long.parseLong(userInfoK.a());
            sb.append("fuid=");
            sb.append(j);
            sb.append("&visitor=");
            sb.append(userInfoK.d() ? 2 : 0);
        }
        if (gameInfoH != null && !TextUtils.isEmpty(gameInfoH.b())) {
            sb.append("&gameId=");
            sb.append(gameInfoH.b());
        }
        try {
            String strA = com.xiaomi.gamecenter.sdk.utils.a.a(AESEncryption.b(sb.toString(), ProDefine.I.getBytes()));
            this.a = ("p=" + URLEncoder.encode(strA, "UTF-8") + "&devAppId=" + miAppEntry.getAppId() + "&sign=" + URLEncoder.encode(a(strA.getBytes(), miAppEntry.getAppKey()), "UTF-8")).getBytes("UTF-8");
        } catch (Exception unused) {
        }
    }

    static long a(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1048, new Class[]{Context.class}, Long.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Long) patchProxyResultProxy.result).longValue();
        }
        try {
            return Build.VERSION.SDK_INT >= 28 ? context.getPackageManager().getPackageInfo("com.miui.securitycenter", 0).getLongVersionCode() : r9.versionCode;
        } catch (Exception unused) {
            return 0L;
        }
    }

    static String a(Context context, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str}, null, changeQuickRedirect, true, 1047, new Class[]{Context.class, String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        try {
            return context.getPackageManager().getPackageInfo(str, 0).versionName;
        } catch (Exception unused) {
            return null;
        }
    }

    public JSONObject a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1046, new Class[0], JSONObject.class);
        if (patchProxyResultProxy.isSupported) {
            return (JSONObject) patchProxyResultProxy.result;
        }
        try {
            QHttpResponse qHttpResponseA = new MiHttpUtils().a(QHttpRequest.a(Constants.c(), QHttpRequest.RequestMethod.POST, this.a, null, true), false);
            if (qHttpResponseA == null) {
                return null;
            }
            return a(qHttpResponseA);
        } catch (Exception unused) {
            return null;
        }
    }
}
