package com.xiaomi.gamecenter.sdk.hy.dj;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import com.xiaomi.gamecenter.sdk.hy.dj.http.RestClient;
import com.xiaomi.gamecenter.sdk.hy.dj.model.AppInfo;
import com.xiaomi.gamecenter.sdk.hy.dj.model.CallModel;
import com.xiaomi.gamecenter.sdk.hy.dj.purchase.Purchase;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class HyDJ {
    private static volatile HyDJ c;
    public static ChangeQuickRedirect changeQuickRedirect;
    private String a;
    private String b;
    private Context d;

    public HyDJ(Context context, String str, String str2) {
        this.a = str;
        this.b = str2;
        this.d = context;
        RestClient.a(context);
    }

    public static HyDJ a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 694, new Class[0], HyDJ.class);
        if (patchProxyResultProxy.isSupported) {
            return (HyDJ) patchProxyResultProxy.result;
        }
        if (c != null) {
            return c;
        }
        throw new IllegalStateException("please HyDJ.init() in application before use this method");
    }

    public static void a(Context context, String str, String str2) {
        if (!PatchProxy.proxy(new Object[]{context, str, str2}, null, changeQuickRedirect, true, 693, new Class[]{Context.class, String.class, String.class}, Void.TYPE).isSupported && c == null) {
            c = new HyDJ(context, str, str2);
        }
    }

    public void a(Activity activity, Purchase purchase, a aVar) {
        if (PatchProxy.proxy(new Object[]{activity, purchase, aVar}, this, changeQuickRedirect, false, 695, new Class[]{Activity.class, Purchase.class, a.class}, Void.TYPE).isSupported) {
            return;
        }
        Intent intent = new Intent(activity, (Class<?>) HyDjActivity.class);
        AppInfo appInfo = new AppInfo();
        appInfo.a(this.a);
        appInfo.b(this.b);
        appInfo.a(CallModel.a(aVar));
        appInfo.a(1);
        Bundle bundle = new Bundle();
        bundle.putSerializable("_appinfo", appInfo);
        bundle.putSerializable("_purchase", purchase);
        intent.putExtra("_bundle", bundle);
        activity.startActivity(intent);
    }

    public void b(Activity activity, Purchase purchase, a aVar) {
        if (PatchProxy.proxy(new Object[]{activity, purchase, aVar}, this, changeQuickRedirect, false, 696, new Class[]{Activity.class, Purchase.class, a.class}, Void.TYPE).isSupported) {
            return;
        }
        Intent intent = new Intent(activity, (Class<?>) HyDjActivity.class);
        AppInfo appInfo = new AppInfo();
        appInfo.a(this.a);
        appInfo.b(this.b);
        appInfo.a(CallModel.a(aVar));
        appInfo.a(2);
        Bundle bundle = new Bundle();
        bundle.putSerializable("_appinfo", appInfo);
        bundle.putSerializable("_purchase", purchase);
        intent.putExtra("_bundle", bundle);
        activity.startActivity(intent);
    }
}
