package com.xiaomi.gamecenter.sdk.entry;

import android.os.Parcel;
import android.os.Parcelable;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class MiReportOrder implements Parcelable {
    public static final Parcelable.Creator<MiReportOrder> CREATOR = new Parcelable.Creator<MiReportOrder>() { // from class: com.xiaomi.gamecenter.sdk.entry.MiReportOrder.1
        public static ChangeQuickRedirect changeQuickRedirect;

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public MiReportOrder createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 646, new Class[]{Parcel.class}, MiReportOrder.class);
            if (patchProxyResultProxy.isSupported) {
                return (MiReportOrder) patchProxyResultProxy.result;
            }
            MiReportOrder miReportOrder = new MiReportOrder();
            miReportOrder.setCpOrderId(parcel.readString());
            miReportOrder.setDelivery(parcel.readByte() != 0);
            miReportOrder.setErrMsg(parcel.readString());
            return miReportOrder;
        }

        /* JADX WARN: Type inference failed for: r9v2, types: [com.xiaomi.gamecenter.sdk.entry.MiReportOrder, java.lang.Object] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ MiReportOrder createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 648, new Class[]{Parcel.class}, Object.class);
            if (!patchProxyResultProxy.isSupported) {
                return createFromParcel(parcel);
            }
            ?? r9 = patchProxyResultProxy.result;
            return r9;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public MiReportOrder[] newArray(int i) {
            return new MiReportOrder[i];
        }

        /* JADX WARN: Type inference failed for: r10v3, types: [com.xiaomi.gamecenter.sdk.entry.MiReportOrder[], java.lang.Object[]] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ MiReportOrder[] newArray(int i) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 647, new Class[]{Integer.TYPE}, Object[].class);
            return patchProxyResultProxy.isSupported ? (Object[]) patchProxyResultProxy.result : newArray(i);
        }
    };
    public static ChangeQuickRedirect changeQuickRedirect;
    private String cpOrderId;
    private String errMsg;
    private boolean isDelivery;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getCpOrderId() {
        return this.cpOrderId;
    }

    public String getErrMsg() {
        return this.errMsg;
    }

    public boolean isDelivery() {
        return this.isDelivery;
    }

    public void setCpOrderId(String str) {
        this.cpOrderId = str;
    }

    public void setDelivery(boolean z) {
        this.isDelivery = z;
    }

    public void setErrMsg(String str) {
        this.errMsg = str;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        if (PatchProxy.proxy(new Object[]{parcel, new Integer(i)}, this, changeQuickRedirect, false, 645, new Class[]{Parcel.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        parcel.writeString(this.cpOrderId);
        parcel.writeByte(this.isDelivery ? (byte) 1 : (byte) 0);
        parcel.writeString(this.errMsg);
    }
}
