package com.xiaomi.gamecenter.sdk.anti.ui;

import android.os.Parcel;
import android.os.Parcelable;
import android.view.View;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class AntiClickListener implements Parcelable, View.OnClickListener {
    public static final Parcelable.Creator<AntiClickListener> CREATOR = new Parcelable.Creator<AntiClickListener>() { // from class: com.xiaomi.gamecenter.sdk.anti.ui.AntiClickListener.1
        public static ChangeQuickRedirect changeQuickRedirect;

        public AntiClickListener a(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 523, new Class[]{Parcel.class}, AntiClickListener.class);
            return patchProxyResultProxy.isSupported ? (AntiClickListener) patchProxyResultProxy.result : new AntiClickListener(parcel);
        }

        public AntiClickListener[] a(int i) {
            return new AntiClickListener[i];
        }

        /* JADX WARN: Type inference failed for: r9v2, types: [com.xiaomi.gamecenter.sdk.anti.ui.AntiClickListener, java.lang.Object] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ AntiClickListener createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 525, new Class[]{Parcel.class}, Object.class);
            if (!patchProxyResultProxy.isSupported) {
                return a(parcel);
            }
            ?? r9 = patchProxyResultProxy.result;
            return r9;
        }

        /* JADX WARN: Type inference failed for: r10v3, types: [com.xiaomi.gamecenter.sdk.anti.ui.AntiClickListener[], java.lang.Object[]] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ AntiClickListener[] newArray(int i) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 524, new Class[]{Integer.TYPE}, Object[].class);
            return patchProxyResultProxy.isSupported ? (Object[]) patchProxyResultProxy.result : a(i);
        }
    };
    public static ChangeQuickRedirect changeQuickRedirect;

    public AntiClickListener() {
    }

    public AntiClickListener(Parcel parcel) {
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
    }
}
