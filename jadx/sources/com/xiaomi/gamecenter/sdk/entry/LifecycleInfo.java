package com.xiaomi.gamecenter.sdk.entry;

import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class LifecycleInfo implements Parcelable {
    public static final Parcelable.Creator<LifecycleInfo> CREATOR = new Parcelable.Creator<LifecycleInfo>() { // from class: com.xiaomi.gamecenter.sdk.entry.LifecycleInfo.1
        public static ChangeQuickRedirect changeQuickRedirect;

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public LifecycleInfo createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 588, new Class[]{Parcel.class}, LifecycleInfo.class);
            if (patchProxyResultProxy.isSupported) {
                return (LifecycleInfo) patchProxyResultProxy.result;
            }
            LifecycleInfo lifecycleInfo = new LifecycleInfo();
            lifecycleInfo.setPackageName(parcel.readString());
            lifecycleInfo.setActivity(parcel.readString());
            lifecycleInfo.setBundle(parcel.readBundle());
            lifecycleInfo.setType(LifecycleType.valuesCustom()[parcel.readInt()]);
            lifecycleInfo.setIsMainAcitivity(parcel.readInt() == 1);
            return lifecycleInfo;
        }

        /* JADX WARN: Type inference failed for: r9v2, types: [com.xiaomi.gamecenter.sdk.entry.LifecycleInfo, java.lang.Object] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ LifecycleInfo createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 590, new Class[]{Parcel.class}, Object.class);
            if (!patchProxyResultProxy.isSupported) {
                return createFromParcel(parcel);
            }
            ?? r9 = patchProxyResultProxy.result;
            return r9;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public LifecycleInfo[] newArray(int i) {
            return new LifecycleInfo[i];
        }

        /* JADX WARN: Type inference failed for: r10v3, types: [com.xiaomi.gamecenter.sdk.entry.LifecycleInfo[], java.lang.Object[]] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ LifecycleInfo[] newArray(int i) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 589, new Class[]{Integer.TYPE}, Object[].class);
            return patchProxyResultProxy.isSupported ? (Object[]) patchProxyResultProxy.result : newArray(i);
        }
    };
    public static ChangeQuickRedirect changeQuickRedirect;
    private String activity;
    private Bundle bundle;
    private boolean isMainAcitivity;
    private String packageName;
    private LifecycleType type;

    public enum LifecycleType {
        onActivityCreated,
        onActivityStarted,
        onActivityResumed,
        onActivityPaused,
        onActivityStopped,
        onActivityDestroyed,
        onActivitySaveInstanceState;

        public static ChangeQuickRedirect changeQuickRedirect;

        public static LifecycleType valueOf(String str) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 592, new Class[]{String.class}, LifecycleType.class);
            return (LifecycleType) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : Enum.valueOf(LifecycleType.class, str));
        }

        /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
        public static LifecycleType[] valuesCustom() {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 591, new Class[0], LifecycleType[].class);
            return (LifecycleType[]) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : values().clone());
        }
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getActivity() {
        return this.activity;
    }

    public Bundle getBundle() {
        return this.bundle;
    }

    public String getPackageName() {
        return this.packageName;
    }

    public LifecycleType getType() {
        return this.type;
    }

    public boolean isMainAcitivity() {
        return this.isMainAcitivity;
    }

    public void setActivity(String str) {
        this.activity = str;
    }

    public void setBundle(Bundle bundle) {
        this.bundle = bundle;
    }

    public void setIsMainAcitivity(boolean z) {
        this.isMainAcitivity = z;
    }

    public void setPackageName(String str) {
        this.packageName = str;
    }

    public void setType(LifecycleType lifecycleType) {
        this.type = lifecycleType;
    }

    public String toString() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 587, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        return "LifecycleInfo{packageName='" + this.packageName + "', activity='" + this.activity + "', bundle=" + this.bundle + ", type=" + this.type + ", isMainAcitivity=" + this.isMainAcitivity + '}';
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        if (PatchProxy.proxy(new Object[]{parcel, new Integer(i)}, this, changeQuickRedirect, false, 586, new Class[]{Parcel.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        parcel.writeString(getPackageName());
        parcel.writeString(getActivity());
        parcel.writeBundle(getBundle());
        parcel.writeInt(getType().ordinal());
        parcel.writeInt(isMainAcitivity() ? 1 : 0);
    }
}
