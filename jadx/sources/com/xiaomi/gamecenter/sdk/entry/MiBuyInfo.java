package com.xiaomi.gamecenter.sdk.entry;

import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class MiBuyInfo implements Parcelable {
    public static final Parcelable.Creator<MiBuyInfo> CREATOR = new Parcelable.Creator<MiBuyInfo>() { // from class: com.xiaomi.gamecenter.sdk.entry.MiBuyInfo.1
        public static ChangeQuickRedirect changeQuickRedirect;

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public MiBuyInfo createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 630, new Class[]{Parcel.class}, MiBuyInfo.class);
            if (patchProxyResultProxy.isSupported) {
                return (MiBuyInfo) patchProxyResultProxy.result;
            }
            MiBuyInfo miBuyInfo = new MiBuyInfo();
            miBuyInfo.setMiBuyInfoVersion(parcel.readInt());
            miBuyInfo.setCpOrderId(parcel.readString());
            miBuyInfo.setProductCode(parcel.readString());
            miBuyInfo.setCount(parcel.readInt());
            miBuyInfo.setCpUserInfo(parcel.readString());
            miBuyInfo.setAmount(parcel.readInt());
            miBuyInfo.setExtraInfo(parcel.readBundle());
            if (miBuyInfo.miBuyInfoVersion > 0) {
                miBuyInfo.setPurchaseName(parcel.readString());
            }
            return miBuyInfo;
        }

        /* JADX WARN: Type inference failed for: r9v2, types: [com.xiaomi.gamecenter.sdk.entry.MiBuyInfo, java.lang.Object] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ MiBuyInfo createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 632, new Class[]{Parcel.class}, Object.class);
            if (!patchProxyResultProxy.isSupported) {
                return createFromParcel(parcel);
            }
            ?? r9 = patchProxyResultProxy.result;
            return r9;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public MiBuyInfo[] newArray(int i) {
            return new MiBuyInfo[i];
        }

        /* JADX WARN: Type inference failed for: r10v3, types: [com.xiaomi.gamecenter.sdk.entry.MiBuyInfo[], java.lang.Object[]] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ MiBuyInfo[] newArray(int i) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 631, new Class[]{Integer.TYPE}, Object[].class);
            return patchProxyResultProxy.isSupported ? (Object[]) patchProxyResultProxy.result : newArray(i);
        }
    };
    public static ChangeQuickRedirect changeQuickRedirect;
    private int count;
    private String cpOrderId;
    private String cpUserInfo;
    private Bundle extraInfo;
    private String productCode;
    private String purchaseName;
    private int miBuyInfoVersion = 1;
    private int amount = 0;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public int getAmount() {
        return this.amount;
    }

    public int getCount() {
        return this.count;
    }

    public String getCpOrderId() {
        return this.cpOrderId;
    }

    public String getCpUserInfo() {
        return this.cpUserInfo;
    }

    public Bundle getExtraInfo() {
        return this.extraInfo;
    }

    public int getMiBuyInfoVersion() {
        return this.miBuyInfoVersion;
    }

    public String getProductCode() {
        return this.productCode;
    }

    public String getPurchaseName() {
        return this.purchaseName;
    }

    public boolean isValid() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 627, new Class[0], Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : !TextUtils.isEmpty(this.cpOrderId);
    }

    public void setAmount(int i) {
        this.amount = i;
    }

    public void setCount(int i) {
        this.count = i;
    }

    public void setCpOrderId(String str) {
        this.cpOrderId = str;
    }

    public void setCpUserInfo(String str) {
        this.cpUserInfo = str;
    }

    public void setExtraInfo(Bundle bundle) {
        this.extraInfo = bundle;
    }

    public void setMiBuyInfoVersion(int i) {
        this.miBuyInfoVersion = i;
    }

    public void setProductCode(String str) {
        this.productCode = str;
    }

    public void setPurchaseName(String str) {
        this.purchaseName = str;
    }

    public String toString() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 629, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        return "MiBuyInfo{miBuyInfoVersion=" + this.miBuyInfoVersion + ", cpOrderId='" + this.cpOrderId + "', productCode='" + this.productCode + "', count=" + this.count + ", cpUserInfo='" + this.cpUserInfo + "', amount=" + this.amount + ", purchaseName='" + this.purchaseName + "'}";
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        if (PatchProxy.proxy(new Object[]{parcel, new Integer(i)}, this, changeQuickRedirect, false, 628, new Class[]{Parcel.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        parcel.writeInt(this.miBuyInfoVersion);
        parcel.writeString(this.cpOrderId);
        parcel.writeString(this.productCode);
        parcel.writeInt(this.count);
        parcel.writeString(this.cpUserInfo);
        parcel.writeInt(this.amount);
        parcel.writeBundle(this.extraInfo);
        if (this.miBuyInfoVersion > 0) {
            parcel.writeString(this.purchaseName);
        }
    }
}
