package com.xiaomi.gamecenter.sdk.ui;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.util.HashMap;
import java.util.UUID;

/* JADX INFO: loaded from: classes3.dex */
public class ActionTransfor {
    private static HashMap<String, a> a = new HashMap<>();
    public static ChangeQuickRedirect changeQuickRedirect;

    public enum ActionResult {
        ACTION_FAIL,
        ACTION_OK,
        ACTION_CANCEL,
        ACTION_NONE;

        public static ChangeQuickRedirect changeQuickRedirect;

        public static ActionResult valueOf(String str) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1127, new Class[]{String.class}, ActionResult.class);
            return (ActionResult) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : Enum.valueOf(ActionResult.class, str));
        }

        /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
        public static ActionResult[] valuesCustom() {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1126, new Class[0], ActionResult[].class);
            return (ActionResult[]) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : values().clone());
        }
    }

    public static class DataAction implements Parcelable {
        public static final Parcelable.Creator<DataAction> CREATOR = new Parcelable.Creator<DataAction>() { // from class: com.xiaomi.gamecenter.sdk.ui.ActionTransfor.DataAction.1
            public static ChangeQuickRedirect changeQuickRedirect;

            public DataAction a(Parcel parcel) {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 1130, new Class[]{Parcel.class}, DataAction.class);
                if (patchProxyResultProxy.isSupported) {
                    return (DataAction) patchProxyResultProxy.result;
                }
                DataAction dataAction = new DataAction();
                dataAction.a = parcel.readString();
                dataAction.b = ActionResult.valueOf(parcel.readString());
                dataAction.c = parcel.readBundle();
                dataAction.d = parcel.readInt();
                return dataAction;
            }

            public DataAction[] a(int i) {
                return new DataAction[i];
            }

            /* JADX WARN: Type inference failed for: r9v2, types: [com.xiaomi.gamecenter.sdk.ui.ActionTransfor$DataAction, java.lang.Object] */
            @Override // android.os.Parcelable.Creator
            public /* synthetic */ DataAction createFromParcel(Parcel parcel) {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 1132, new Class[]{Parcel.class}, Object.class);
                if (!patchProxyResultProxy.isSupported) {
                    return a(parcel);
                }
                ?? r9 = patchProxyResultProxy.result;
                return r9;
            }

            /* JADX WARN: Type inference failed for: r10v3, types: [com.xiaomi.gamecenter.sdk.ui.ActionTransfor$DataAction[], java.lang.Object[]] */
            @Override // android.os.Parcelable.Creator
            public /* synthetic */ DataAction[] newArray(int i) {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 1131, new Class[]{Integer.TYPE}, Object[].class);
                return patchProxyResultProxy.isSupported ? (Object[]) patchProxyResultProxy.result : a(i);
            }
        };
        public static ChangeQuickRedirect changeQuickRedirect;
        public String a;
        public ActionResult b;
        public Bundle c;
        public int d;

        public DataAction() {
            this.c = new Bundle();
            this.a = UUID.randomUUID().toString();
            this.b = ActionResult.ACTION_NONE;
            this.d = 0;
        }

        public DataAction(Bundle bundle) {
            this.a = UUID.randomUUID().toString();
            this.b = ActionResult.ACTION_NONE;
            this.d = 0;
            this.c = bundle;
        }

        public void a(DataAction dataAction) {
            if (PatchProxy.proxy(new Object[]{dataAction}, this, changeQuickRedirect, false, 1128, new Class[]{DataAction.class}, Void.TYPE).isSupported) {
                return;
            }
            if (dataAction == null) {
                this.a = null;
                this.c = null;
                this.d = -1;
            } else {
                this.a = dataAction.a;
                this.b = dataAction.b;
                this.d = dataAction.d;
                this.c = new Bundle(dataAction.c);
            }
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            if (PatchProxy.proxy(new Object[]{parcel, new Integer(i)}, this, changeQuickRedirect, false, 1129, new Class[]{Parcel.class, Integer.TYPE}, Void.TYPE).isSupported) {
                return;
            }
            parcel.writeString(this.a);
            parcel.writeString(this.b.toString());
            parcel.writeBundle(this.c);
            parcel.writeInt(this.d);
        }
    }

    public interface a {
        void a(DataAction dataAction);
    }

    public static void a(DataAction dataAction) {
        a aVar;
        if (PatchProxy.proxy(new Object[]{dataAction}, null, changeQuickRedirect, true, 1125, new Class[]{DataAction.class}, Void.TYPE).isSupported || (aVar = a.get(dataAction.a)) == null) {
            return;
        }
        a.remove(dataAction.a);
        aVar.a(dataAction);
    }

    private static boolean a(Context context, Class<?> cls, Intent intent) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, cls, intent}, null, changeQuickRedirect, true, 1124, new Class[]{Context.class, Class.class, Intent.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (!(context instanceof Activity)) {
            Logger.d("ActionTransfor_start_Activity_with_new_task_cls:" + cls.getSimpleName());
            intent.addFlags(268435456);
        }
        context.startActivity(intent);
        return true;
    }

    public static boolean a(Context context, Class<?> cls, DataAction dataAction, a aVar, boolean z, MiAppEntry miAppEntry) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, cls, dataAction, aVar, new Byte(z ? (byte) 1 : (byte) 0), miAppEntry}, null, changeQuickRedirect, true, 1123, new Class[]{Context.class, Class.class, DataAction.class, a.class, Boolean.TYPE, MiAppEntry.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        Intent intent = new Intent(context, cls);
        intent.putExtra("isDialog", z);
        intent.putExtra("action_request", dataAction);
        intent.putExtra(BaseMiActivity.a, miAppEntry);
        intent.setFlags(cls.getName().equals("com.xiaomi.gamecenter.sdk.ui.actlayout.ViewLoginVerify") ? 131072 : 65536);
        if (!a(context, cls, intent)) {
            return false;
        }
        a.put(dataAction.a, aVar);
        return true;
    }
}
