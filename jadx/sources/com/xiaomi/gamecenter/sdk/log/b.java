package com.xiaomi.gamecenter.sdk.log;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class b {
    public static String a = "http://migame-manager-staging.g.mi.srv/sdkservice/api/log/reportsdkonlinelog";
    public static String b = "https://hysdkservice.g.mi.com/sdkservice/api/log/reportsdkonlinelog";
    public static String c = "http://migame-manager-staging.g.mi.srv/sdkservice/api/log/reportmonitordata";
    public static ChangeQuickRedirect changeQuickRedirect = null;
    public static String d = "https://hysdkservice.g.mi.com/sdkservice/api/log/reportmonitordata";
    private static b e;

    private b() {
    }

    public static b a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 894, new Class[0], b.class);
        if (patchProxyResultProxy.isSupported) {
            return (b) patchProxyResultProxy.result;
        }
        if (e == null) {
            synchronized (b.class) {
                if (e == null) {
                    e = new b();
                }
            }
        }
        return e;
    }

    public c a(UploadJsonPayMonitorEntity uploadJsonPayMonitorEntity) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{uploadJsonPayMonitorEntity}, this, changeQuickRedirect, false, 896, new Class[]{UploadJsonPayMonitorEntity.class}, c.class);
        if (patchProxyResultProxy.isSupported) {
            return (c) patchProxyResultProxy.result;
        }
        BasicAuthConnection basicAuthConnection = new BasicAuthConnection(DebugUtils.b() ? c : d);
        basicAuthConnection.a(false);
        return basicAuthConnection.a(uploadJsonPayMonitorEntity.c().toString());
    }

    public c a(e eVar) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{eVar}, this, changeQuickRedirect, false, 895, new Class[]{e.class}, c.class);
        if (patchProxyResultProxy.isSupported) {
            return (c) patchProxyResultProxy.result;
        }
        BasicAuthConnection basicAuthConnection = new BasicAuthConnection(DebugUtils.b() ? a : b);
        basicAuthConnection.a(false);
        return basicAuthConnection.a(eVar.b());
    }

    public c a(e eVar, int i) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{eVar, new Integer(i)}, this, changeQuickRedirect, false, 897, new Class[]{e.class, Integer.TYPE}, c.class);
        if (patchProxyResultProxy.isSupported) {
            return (c) patchProxyResultProxy.result;
        }
        BasicAuthConnection basicAuthConnection = new BasicAuthConnection(DebugUtils.b() ? a : b);
        basicAuthConnection.a(false);
        return basicAuthConnection.a(eVar.b(), i);
    }
}
