package com.xiaomi.gamecenter.sdk.protocol;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.ChannelPreference;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.request.MiHttpUtils;
import com.xiaomi.gamecenter.sdk.request.QHttpRequest;
import com.xiaomi.gamecenter.sdk.request.QHttpResponse;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.utils.AESEncryption;
import com.xiaomi.gamecenter.sdk.utils.HyUtils;
import java.net.URLEncoder;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ReqSdkInit extends ReqBase {
    public static ChangeQuickRedirect changeQuickRedirect;
    byte[] a;
    private final Context b;

    public ReqSdkInit(Context context, MiAppEntry miAppEntry) {
        this.a = null;
        this.b = context;
        StringBuilder sb = new StringBuilder("devAppId=");
        String str = Client.d;
        str = TextUtils.isEmpty(str) ? "" : str;
        String strA = a(context, HyUtils.a);
        sb.append(miAppEntry.getAppId());
        sb.append("&packageName=");
        sb.append(context.getPackageName());
        sb.append("&appKey=");
        sb.append(miAppEntry.getAppKey());
        sb.append("&imei=");
        sb.append(str);
        sb.append("&sdkVersion=SDK_MI_SP_3.4.7&channel=");
        sb.append(Client.i(context));
        sb.append("&ua=");
        sb.append(Client.g);
        sb.append("&currentChannel=");
        sb.append(Client.i(context));
        sb.append("&imeiMd5=");
        sb.append(Client.f);
        sb.append("&firstChannel=");
        sb.append(ChannelPreference.a(context, miAppEntry.getAppId()));
        sb.append("&oaid=");
        sb.append(Client.getOAID());
        sb.append("&safeCenterVer=");
        sb.append(a(context));
        sb.append("&isMulti=1");
        if (!TextUtils.isEmpty(strA)) {
            sb.append("&extraSDKVersion=");
            sb.append("SDK_TY_" + strA);
        }
        try {
            String strA2 = com.xiaomi.gamecenter.sdk.utils.a.a(AESEncryption.b(sb.toString(), ProDefine.I.getBytes()));
            this.a = ("p=" + URLEncoder.encode(strA2, "UTF-8") + "&devAppId=" + miAppEntry.getAppId() + "&sign=" + URLEncoder.encode(a(strA2.getBytes(), miAppEntry.getAppKey()), "UTF-8")).getBytes("UTF-8");
        } catch (Exception unused) {
        }
    }

    static long a(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1053, new Class[]{Context.class}, Long.TYPE);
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
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str}, null, changeQuickRedirect, true, 1052, new Class[]{Context.class, String.class}, String.class);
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
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1051, new Class[0], JSONObject.class);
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
