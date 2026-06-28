package com.xiaomi.gamecenter.sdk;

import android.content.Context;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.MiPatchCallbackV2;
import com.xiaomi.gamecenter.sdk.robust.MiPatchInfoProviderV2;
import com.xiaomi.gamecenter.sdk.robust.MiPatchManager;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.util.HashMap;

/* JADX INFO: loaded from: classes3.dex */
public class a {
    private static final String a = "7c0412fdc836095f1b008e45b84a134c";
    private static final String b = "cad34f8d7c22b82110763103c6af99e5";
    public static ChangeQuickRedirect changeQuickRedirect;

    a() {
    }

    public static void a(Context context, String str) {
        if (PatchProxy.proxy(new Object[]{context, str}, null, changeQuickRedirect, true, 240, new Class[]{Context.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        new MiPatchManager().init(context, new MiPatchInfoProviderV2() { // from class: com.xiaomi.gamecenter.sdk.a.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.gamecenter.sdk.robust.MiPatchInfoProviderV2
            public boolean canReadOaid() {
                return Client.p;
            }

            @Override // com.xiaomi.gamecenter.sdk.robust.MiPatchInfoProvider
            public String getAppId() {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 242, new Class[0], String.class);
                return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : DebugUtils.b() ? a.b : a.a;
            }

            @Override // com.xiaomi.gamecenter.sdk.robust.MiPatchInfoProvider
            public String getExtra() {
                return null;
            }

            @Override // com.xiaomi.gamecenter.sdk.robust.MiPatchInfoProvider
            public HashMap<String, String> getProperties() {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 243, new Class[0], HashMap.class);
                if (patchProxyResultProxy.isSupported) {
                    return (HashMap) patchProxyResultProxy.result;
                }
                if (TextUtils.isEmpty(Client.getOAID())) {
                    return null;
                }
                HashMap<String, String> map = new HashMap<>();
                map.put("oaid", Client.c());
                return map;
            }

            @Override // com.xiaomi.gamecenter.sdk.robust.MiPatchInfoProvider
            public String getVersionCode() {
                return PluginVersionCode.b;
            }

            @Override // com.xiaomi.gamecenter.sdk.robust.MiPatchInfoProvider
            public boolean isTestEnvironment() {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 241, new Class[0], Boolean.TYPE);
                return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : DebugUtils.b();
            }
        }, new MiPatchCallbackV2() { // from class: com.xiaomi.gamecenter.sdk.a.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.gamecenter.sdk.robust.MiPatchCallbackV2, com.xiaomi.gamecenter.sdk.robust.MiPatchCallback
            public void log(String str2, String str3) {
                if (PatchProxy.proxy(new Object[]{str2, str3}, this, changeQuickRedirect, false, 244, new Class[]{String.class, String.class}, Void.TYPE).isSupported) {
                    return;
                }
                Logger.d(str2, str3);
            }
        });
    }
}
