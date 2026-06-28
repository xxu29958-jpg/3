package com.xiaomi.gamecenter.sdk.id;

import android.content.Context;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public final class PlainDeviceIdUtil {
    public static ChangeQuickRedirect changeQuickRedirect;

    public static final class PlainDeviceIdUtilImplDefault implements b {
        public static ChangeQuickRedirect changeQuickRedirect;

        @Override // com.xiaomi.gamecenter.sdk.id.PlainDeviceIdUtil.b
        public String a(Context context) {
            return Client.c;
        }
    }

    public static class a {
        private static volatile b a = new PlainDeviceIdUtilImplDefault();
        public static ChangeQuickRedirect changeQuickRedirect;

        private a() {
        }
    }

    public interface b {
        String a(Context context);
    }

    public static b a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 848, new Class[0], b.class);
        return patchProxyResultProxy.isSupported ? (b) patchProxyResultProxy.result : a.a;
    }

    public static void a(b bVar) {
        if (PatchProxy.proxy(new Object[]{bVar}, null, changeQuickRedirect, true, 849, new Class[]{b.class}, Void.TYPE).isSupported) {
            return;
        }
        b unused = a.a = bVar;
    }
}
