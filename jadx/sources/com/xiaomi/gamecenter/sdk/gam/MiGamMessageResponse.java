package com.xiaomi.gamecenter.sdk.gam;

import android.os.Parcel;
import android.os.Parcelable;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class MiGamMessageResponse implements Parcelable {
    public static final Parcelable.Creator<MiGamMessageResponse> CREATOR = new Parcelable.Creator<MiGamMessageResponse>() { // from class: com.xiaomi.gamecenter.sdk.gam.MiGamMessageResponse.1
        public static ChangeQuickRedirect changeQuickRedirect;

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public MiGamMessageResponse createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 680, new Class[]{Parcel.class}, MiGamMessageResponse.class);
            if (patchProxyResultProxy.isSupported) {
                return (MiGamMessageResponse) patchProxyResultProxy.result;
            }
            MiGamMessageResponse miGamMessageResponse = new MiGamMessageResponse();
            miGamMessageResponse.index = parcel.readInt();
            miGamMessageResponse.sdkStatus = parcel.readInt();
            miGamMessageResponse.msgResult = parcel.readString();
            miGamMessageResponse.heartToken = parcel.readString();
            miGamMessageResponse.miliaoInfo = (MiliaoInfo) parcel.readParcelable(MiliaoInfo.class.getClassLoader());
            return miGamMessageResponse;
        }

        /* JADX WARN: Type inference failed for: r9v2, types: [com.xiaomi.gamecenter.sdk.gam.MiGamMessageResponse, java.lang.Object] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ MiGamMessageResponse createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 682, new Class[]{Parcel.class}, Object.class);
            if (!patchProxyResultProxy.isSupported) {
                return createFromParcel(parcel);
            }
            ?? r9 = patchProxyResultProxy.result;
            return r9;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public MiGamMessageResponse[] newArray(int i) {
            return new MiGamMessageResponse[i];
        }

        /* JADX WARN: Type inference failed for: r10v3, types: [com.xiaomi.gamecenter.sdk.gam.MiGamMessageResponse[], java.lang.Object[]] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ MiGamMessageResponse[] newArray(int i) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 681, new Class[]{Integer.TYPE}, Object[].class);
            return patchProxyResultProxy.isSupported ? (Object[]) patchProxyResultProxy.result : newArray(i);
        }
    };
    public static ChangeQuickRedirect changeQuickRedirect;
    private MiliaoInfo miliaoInfo;
    private String msgResult;
    private int sdkStatus;
    private int index = 0;
    private String heartToken = "";

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getHeartToken() {
        return this.heartToken;
    }

    public MiliaoInfo getMiliaoInfo() {
        return this.miliaoInfo;
    }

    public String getMsgResult() {
        return this.msgResult;
    }

    public int getSdkStatus() {
        return this.sdkStatus;
    }

    public void setMsgResult(String str) {
        this.msgResult = str;
    }

    public void setSdkStatus(int i) {
        this.sdkStatus = i;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        if (PatchProxy.proxy(new Object[]{parcel, new Integer(i)}, this, changeQuickRedirect, false, 679, new Class[]{Parcel.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        parcel.writeInt(this.index);
        parcel.writeInt(this.sdkStatus);
        parcel.writeString(this.msgResult);
        parcel.writeString(this.heartToken);
        parcel.writeParcelable(this.miliaoInfo, 0);
    }
}
