package com.xiaomi.gamecenter.sdk.ui;

import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class c {
    private static final String a = "UIInterruptReport";
    private static Map<String, Boolean> b = new HashMap();
    private static boolean c = false;
    public static ChangeQuickRedirect changeQuickRedirect;

    private c() {
    }

    public static synchronized void a(String str) {
        if (PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1288, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        b.put(str, false);
    }

    public static synchronized boolean a(boolean z, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Byte(z ? (byte) 1 : (byte) 0), str}, null, changeQuickRedirect, true, 1287, new Class[]{Boolean.TYPE, String.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        DataCollectFactory.trackNum((z ? new OneTrackNumBean.Builder().num(SDefine.er).eventType(OneTrackParams.OneTrackEventType.EVENT_PAY) : new OneTrackNumBean.Builder().num(SDefine.ep)).build());
        Boolean bool = b.get(str);
        if (bool == null) {
            return false;
        }
        return bool.booleanValue();
    }

    public static synchronized void b(String str) {
        if (PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1289, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        b.put(str, true);
    }
}
