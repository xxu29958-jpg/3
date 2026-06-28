package com.xiaomi.gamecenter.sdk.ui.mifloat.report;

import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackEventBean;
import com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo;

/* JADX INFO: loaded from: classes3.dex */
public class MiFloatDataReport {
    private static final String a = Logger.DEF_TAG + ".MifloatDataReport";
    private static MiAppEntry b;
    public static ChangeQuickRedirect changeQuickRedirect;

    public static void a() {
        if (PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1577, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        DataCollectFactory.trackClick(new OneTrackEventBean.Builder().curpageName(SDefine.js).curpageEventName(SDefine.jv).build());
    }

    public static void a(MiAppEntry miAppEntry) {
        b = miAppEntry;
    }

    public static void a(MiFloatMenuItemInfo miFloatMenuItemInfo) {
        if (PatchProxy.proxy(new Object[]{miFloatMenuItemInfo}, null, changeQuickRedirect, true, 1579, new Class[]{MiFloatMenuItemInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        DataCollectFactory.trackClick(new OneTrackEventBean.Builder().curpageName(SDefine.js).curpageEventName(SDefine.jw).curpageEventId(miFloatMenuItemInfo.b()).build());
    }

    public static void a(String str) {
        if (PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1582, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        DataCollectFactory.trackClick(new OneTrackEventBean.Builder().curpageName(SDefine.js).curpageEventName(SDefine.jB).curpageEventId(str).build());
    }

    public static void b() {
        if (PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1578, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        DataCollectFactory.trackClick(new OneTrackEventBean.Builder().curpageName(SDefine.js).curpageEventName(SDefine.jw).build());
    }

    public static void b(String str) {
        if (PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1583, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        DataCollectFactory.trackClick(new OneTrackEventBean.Builder().curpageName(SDefine.js).curpageEventName(SDefine.jC).curpageEventId(str).build());
    }

    public static void c() {
        if (PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1580, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        DataCollectFactory.trackClick(new OneTrackEventBean.Builder().curpageName(SDefine.js).curpageEventName(SDefine.jw).curpageEventId(SDefine.jy).build());
    }

    public static void c(String str) {
        if (PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1584, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        DataCollectFactory.trackClick(new OneTrackEventBean.Builder().curpageName(SDefine.js).curpageEventName(SDefine.jD).curpageEventId(str).build());
    }

    public static void d() {
        if (PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1581, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        DataCollectFactory.trackClick(new OneTrackEventBean.Builder().curpageName(SDefine.js).curpageEventName(SDefine.jz).build());
    }
}
