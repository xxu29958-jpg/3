package com.xiaomi.gamecenter.sdk.ui;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.ui.ActionTransfor;
import java.util.HashMap;

/* JADX INFO: loaded from: classes3.dex */
public class ActionTransferUtils {
    private static HashMap<String, ActionTransfor.a> a = new HashMap<>();
    public static ChangeQuickRedirect changeQuickRedirect;

    public static void a(Context context, Intent intent) {
        if (PatchProxy.proxy(new Object[]{context, intent}, null, changeQuickRedirect, true, 1121, new Class[]{Context.class, Intent.class}, Void.TYPE).isSupported) {
            return;
        }
        context.startActivity(intent);
    }

    public static void a(Context context, String str, ActionTransfor.DataAction dataAction, ActionTransfor.a aVar, boolean z) {
        if (PatchProxy.proxy(new Object[]{context, str, dataAction, aVar, new Byte(z ? (byte) 1 : (byte) 0)}, null, changeQuickRedirect, true, 1120, new Class[]{Context.class, String.class, ActionTransfor.DataAction.class, ActionTransfor.a.class, Boolean.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        Intent intent = new Intent(context, (Class<?>) MiActivity.class);
        intent.putExtra(MiClassKey.a, str);
        intent.putExtra("isDialog", z);
        Bundle bundle = new Bundle();
        bundle.setClassLoader(ActionTransfor.DataAction.class.getClassLoader());
        bundle.putParcelable("action_request", dataAction);
        intent.putExtra("action_bundle", bundle);
        if (!(context instanceof Activity)) {
            intent.addFlags(268435456);
        }
        a.put(dataAction.a, aVar);
        context.startActivity(intent);
    }

    public static void a(ActionTransfor.DataAction dataAction) {
        if (PatchProxy.proxy(new Object[]{dataAction}, null, changeQuickRedirect, true, 1122, new Class[]{ActionTransfor.DataAction.class}, Void.TYPE).isSupported) {
            return;
        }
        ActionTransfor.a aVar = a.get(dataAction.a);
        if (aVar != null) {
            aVar.a(dataAction);
        }
        a.remove(dataAction.a);
    }
}
