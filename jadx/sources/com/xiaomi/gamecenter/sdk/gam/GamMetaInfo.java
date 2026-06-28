package com.xiaomi.gamecenter.sdk.gam;

import android.os.Parcel;
import android.os.Parcelable;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class GamMetaInfo implements Parcelable {
    public static final Parcelable.Creator<GamMetaInfo> CREATOR = new Parcelable.Creator<GamMetaInfo>() { // from class: com.xiaomi.gamecenter.sdk.gam.GamMetaInfo.1
        public static ChangeQuickRedirect changeQuickRedirect;

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public GamMetaInfo createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 676, new Class[]{Parcel.class}, GamMetaInfo.class);
            if (patchProxyResultProxy.isSupported) {
                return (GamMetaInfo) patchProxyResultProxy.result;
            }
            GamMetaInfo gamMetaInfo = new GamMetaInfo();
            gamMetaInfo.os = parcel.readString();
            gamMetaInfo.executeurl = parcel.readString();
            return gamMetaInfo;
        }

        /* JADX WARN: Type inference failed for: r9v2, types: [com.xiaomi.gamecenter.sdk.gam.GamMetaInfo, java.lang.Object] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ GamMetaInfo createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 678, new Class[]{Parcel.class}, Object.class);
            if (!patchProxyResultProxy.isSupported) {
                return createFromParcel(parcel);
            }
            ?? r9 = patchProxyResultProxy.result;
            return r9;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public GamMetaInfo[] newArray(int i) {
            return new GamMetaInfo[i];
        }

        /* JADX WARN: Type inference failed for: r10v3, types: [com.xiaomi.gamecenter.sdk.gam.GamMetaInfo[], java.lang.Object[]] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ GamMetaInfo[] newArray(int i) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 677, new Class[]{Integer.TYPE}, Object[].class);
            return patchProxyResultProxy.isSupported ? (Object[]) patchProxyResultProxy.result : newArray(i);
        }
    };
    public static ChangeQuickRedirect changeQuickRedirect;
    private String executeurl;
    private String os;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getExecuteurl() {
        return this.executeurl;
    }

    public String getOs() {
        return this.os;
    }

    public void setExecuteurl(String str) {
        this.executeurl = str;
    }

    public void setOs(String str) {
        this.os = str;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        if (PatchProxy.proxy(new Object[]{parcel, new Integer(i)}, this, changeQuickRedirect, false, 675, new Class[]{Parcel.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        parcel.writeString(this.os);
        parcel.writeString(this.executeurl);
    }
}
