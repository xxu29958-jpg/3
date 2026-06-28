package com.xiaomi.gamecenter.sdk;

import android.app.Activity;
import android.content.Context;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class ServiceClient {
    private static Client a;
    public static ChangeQuickRedirect changeQuickRedirect;

    public interface Client {
        void action(Context context, String str, String str2);

        void finishAllActivities();

        Activity getForeGroundActivity();

        long getServiceVersionCode();

        void startAntiByService(String str);
    }

    public static long a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 364, new Class[0], Long.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Long) patchProxyResultProxy.result).longValue();
        }
        Client client = a;
        if (client != null) {
            return client.getServiceVersionCode();
        }
        return 0L;
    }

    public static void a(Context context, String str, String str2) {
        Client client;
        if (PatchProxy.proxy(new Object[]{context, str, str2}, null, changeQuickRedirect, true, 367, new Class[]{Context.class, String.class, String.class}, Void.TYPE).isSupported || (client = a) == null) {
            return;
        }
        client.action(context, str, str2);
    }

    public static void a(Client client) {
        a = client;
    }

    public static void a(String str) {
        Client client;
        if (PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 368, new Class[]{String.class}, Void.TYPE).isSupported || (client = a) == null) {
            return;
        }
        client.startAntiByService(str);
    }

    public static Activity b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 365, new Class[0], Activity.class);
        if (patchProxyResultProxy.isSupported) {
            return (Activity) patchProxyResultProxy.result;
        }
        Client client = a;
        if (client != null) {
            return client.getForeGroundActivity();
        }
        return null;
    }

    public static void c() {
        Client client;
        if (PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 366, new Class[0], Void.TYPE).isSupported || (client = a) == null) {
            return;
        }
        client.finishAllActivities();
    }
}
