package com.xiaomi.gamecenter.sdk.anti.core.reporter;

import android.os.Parcel;
import android.os.Parcelable;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class ReportLimitCache implements Parcelable {
    public static final Parcelable.Creator<ReportLimitCache> CREATOR = new Parcelable.Creator<ReportLimitCache>() { // from class: com.xiaomi.gamecenter.sdk.anti.core.reporter.ReportLimitCache.1
        public static ChangeQuickRedirect changeQuickRedirect;

        public ReportLimitCache a(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 514, new Class[]{Parcel.class}, ReportLimitCache.class);
            return patchProxyResultProxy.isSupported ? (ReportLimitCache) patchProxyResultProxy.result : new ReportLimitCache(parcel);
        }

        public ReportLimitCache[] a(int i) {
            return new ReportLimitCache[i];
        }

        /* JADX WARN: Type inference failed for: r9v2, types: [com.xiaomi.gamecenter.sdk.anti.core.reporter.ReportLimitCache, java.lang.Object] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ ReportLimitCache createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 516, new Class[]{Parcel.class}, Object.class);
            if (!patchProxyResultProxy.isSupported) {
                return a(parcel);
            }
            ?? r9 = patchProxyResultProxy.result;
            return r9;
        }

        /* JADX WARN: Type inference failed for: r10v3, types: [com.xiaomi.gamecenter.sdk.anti.core.reporter.ReportLimitCache[], java.lang.Object[]] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ ReportLimitCache[] newArray(int i) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 515, new Class[]{Integer.TYPE}, Object[].class);
            return patchProxyResultProxy.isSupported ? (Object[]) patchProxyResultProxy.result : a(i);
        }
    };
    public static ChangeQuickRedirect changeQuickRedirect;
    private int a;
    private ReportResult b;

    public ReportLimitCache() {
    }

    public ReportLimitCache(int i, ReportResult reportResult) {
        this.a = i;
        this.b = reportResult;
    }

    public ReportLimitCache(Parcel parcel) {
        this.a = parcel.readInt();
        this.b = (ReportResult) parcel.readParcelable(ReportResult.class.getClassLoader());
    }

    public int a() {
        return this.a;
    }

    public ReportResult b() {
        return this.b;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        if (PatchProxy.proxy(new Object[]{parcel, new Integer(i)}, this, changeQuickRedirect, false, 513, new Class[]{Parcel.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        parcel.writeInt(this.a);
        parcel.writeParcelable(this.b, i);
    }
}
