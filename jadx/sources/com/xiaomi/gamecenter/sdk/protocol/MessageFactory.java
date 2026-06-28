package com.xiaomi.gamecenter.sdk.protocol;

import android.content.Context;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.entry.MiRoleInfo;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public final class MessageFactory {
    public static ChangeQuickRedirect changeQuickRedirect;

    public static int a(MiRoleInfo miRoleInfo, MiAppEntry miAppEntry) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{miRoleInfo, miAppEntry}, null, changeQuickRedirect, true, 1030, new Class[]{MiRoleInfo.class, MiAppEntry.class}, Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        JSONObject jSONObjectA = new ReqUploadRoleInfo(miRoleInfo, miAppEntry).a();
        Logger.d("MessageFactory_uploadGameRole_ret::" + jSONObjectA);
        if (jSONObjectA == null) {
            return 0;
        }
        return jSONObjectA.optInt(com.xiaomi.onetrack.g.a.d, 0);
    }

    public static GameLastLoginInfo a(Context context, long j, String str, MiAppEntry miAppEntry) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, new Long(j), str, miAppEntry}, null, changeQuickRedirect, true, 1029, new Class[]{Context.class, Long.TYPE, String.class, MiAppEntry.class}, GameLastLoginInfo.class);
        if (patchProxyResultProxy.isSupported) {
            return (GameLastLoginInfo) patchProxyResultProxy.result;
        }
        JSONObject jSONObjectA = new ReqLoginAppAccount(context, j, str, miAppEntry).a();
        if (jSONObjectA == null) {
            return null;
        }
        return new GameLastLoginInfo(jSONObjectA);
    }

    public static String a(Context context, String str, String str2, int i, String str3) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str, str2, new Integer(i), str3}, null, changeQuickRedirect, true, 1028, new Class[]{Context.class, String.class, String.class, Integer.TYPE, String.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : new MessageRequestGetReward(context, str, str2, i, str3).a();
    }
}
