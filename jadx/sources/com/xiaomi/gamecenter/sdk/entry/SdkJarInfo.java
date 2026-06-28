package com.xiaomi.gamecenter.sdk.entry;

import android.os.Parcel;
import android.os.Parcelable;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class SdkJarInfo implements Parcelable {
    public static final Parcelable.Creator<SdkJarInfo> CREATOR = new Parcelable.Creator<SdkJarInfo>() { // from class: com.xiaomi.gamecenter.sdk.entry.SdkJarInfo.1
        public static ChangeQuickRedirect changeQuickRedirect;

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public SdkJarInfo createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 660, new Class[]{Parcel.class}, SdkJarInfo.class);
            if (patchProxyResultProxy.isSupported) {
                return (SdkJarInfo) patchProxyResultProxy.result;
            }
            SdkJarInfo sdkJarInfo = new SdkJarInfo();
            sdkJarInfo.sdkVersion = parcel.readString();
            sdkJarInfo.packageName = parcel.readString();
            sdkJarInfo.appVersionCode = parcel.readInt();
            sdkJarInfo.appVersionName = parcel.readString();
            sdkJarInfo.appInfo = (MiAppInfo) parcel.readParcelable(MiAppInfo.class.getClassLoader());
            return sdkJarInfo;
        }

        /* JADX WARN: Type inference failed for: r9v2, types: [com.xiaomi.gamecenter.sdk.entry.SdkJarInfo, java.lang.Object] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ SdkJarInfo createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 662, new Class[]{Parcel.class}, Object.class);
            if (!patchProxyResultProxy.isSupported) {
                return createFromParcel(parcel);
            }
            ?? r9 = patchProxyResultProxy.result;
            return r9;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public SdkJarInfo[] newArray(int i) {
            return new SdkJarInfo[i];
        }

        /* JADX WARN: Type inference failed for: r10v3, types: [com.xiaomi.gamecenter.sdk.entry.SdkJarInfo[], java.lang.Object[]] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ SdkJarInfo[] newArray(int i) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 661, new Class[]{Integer.TYPE}, Object[].class);
            return patchProxyResultProxy.isSupported ? (Object[]) patchProxyResultProxy.result : newArray(i);
        }
    };
    public static ChangeQuickRedirect changeQuickRedirect;
    private MiAppInfo appInfo;
    private int appVersionCode;
    private String appVersionName;
    private String packageName;
    private String sdkVersion;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public MiAppInfo getAppInfo() {
        return this.appInfo;
    }

    public int getAppVersionCode() {
        return this.appVersionCode;
    }

    public String getAppVersionName() {
        return this.appVersionName;
    }

    public String getPackageName() {
        return this.packageName;
    }

    public String getSdkVersion() {
        return this.sdkVersion;
    }

    public void setAppInfo(MiAppInfo miAppInfo) {
        this.appInfo = miAppInfo;
    }

    public void setAppVersionCode(int i) {
        this.appVersionCode = i;
    }

    public void setAppVersionName(String str) {
        this.appVersionName = str;
    }

    public void setPackageName(String str) {
        this.packageName = str;
    }

    public void setSdkVersion(String str) {
        this.sdkVersion = str;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        if (PatchProxy.proxy(new Object[]{parcel, new Integer(i)}, this, changeQuickRedirect, false, 659, new Class[]{Parcel.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        parcel.writeString(this.sdkVersion);
        parcel.writeString(this.packageName);
        parcel.writeInt(this.appVersionCode);
        parcel.writeString(this.appVersionName);
        parcel.writeParcelable(this.appInfo, i);
    }
}
