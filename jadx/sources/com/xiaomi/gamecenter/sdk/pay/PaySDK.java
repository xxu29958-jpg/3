package com.xiaomi.gamecenter.sdk.pay;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.entry.CallModel;
import com.xiaomi.gamecenter.sdk.entry.MiBuyInfo;
import com.xiaomi.gamecenter.sdk.hy.dj.HyDJ;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.ui.PayListActivity;

/* JADX INFO: loaded from: classes3.dex */
public class PaySDK {
    private static volatile PaySDK a;
    public static ChangeQuickRedirect changeQuickRedirect;
    private String b;
    private String c;

    public PaySDK(Context context, String str, String str2) {
        this.b = str;
        this.c = str2;
        HyDJ.a(context, str, str2);
    }

    public static PaySDK a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1003, new Class[0], PaySDK.class);
        if (patchProxyResultProxy.isSupported) {
            return (PaySDK) patchProxyResultProxy.result;
        }
        if (a != null) {
            return a;
        }
        throw new IllegalStateException("please HyAwPay.init() in application before use this method");
    }

    public static void a(Context context, String str, String str2) {
        if (PatchProxy.proxy(new Object[]{context, str, str2}, null, changeQuickRedirect, true, 1002, new Class[]{Context.class, String.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        if (context == null || TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            throw new IllegalStateException("context、appid 、appkey must not be null");
        }
        if (a == null) {
            a = new PaySDK(context, str, str2);
        }
    }

    public void a(Activity activity, MiBuyInfo miBuyInfo, b bVar) {
        if (PatchProxy.proxy(new Object[]{activity, miBuyInfo, bVar}, this, changeQuickRedirect, false, 1004, new Class[]{Activity.class, MiBuyInfo.class, b.class}, Void.TYPE).isSupported) {
            return;
        }
        Logger.d(Logger.DEF_TAG, "开始拉起收银台");
        Intent intent = new Intent(activity, (Class<?>) PayListActivity.class);
        Bundle bundle = new Bundle();
        bundle.setClassLoader(MiBuyInfo.class.getClassLoader());
        bundle.putParcelable("_mibuyinfo", miBuyInfo);
        bundle.putString("_appid", this.b);
        bundle.putString("_appkey", this.c);
        bundle.putLong("_callback", CallModel.add(bVar));
        intent.putExtra("_bundle", bundle);
        activity.startActivity(intent);
        activity.overridePendingTransition(0, 0);
    }
}
