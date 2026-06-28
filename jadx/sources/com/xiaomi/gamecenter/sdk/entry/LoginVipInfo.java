package com.xiaomi.gamecenter.sdk.entry;

import android.os.Parcel;
import android.os.Parcelable;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class LoginVipInfo implements Parcelable {
    public static final Parcelable.Creator<LoginVipInfo> CREATOR = new Parcelable.Creator<LoginVipInfo>() { // from class: com.xiaomi.gamecenter.sdk.entry.LoginVipInfo.1
        public static ChangeQuickRedirect changeQuickRedirect;

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public LoginVipInfo createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 608, new Class[]{Parcel.class}, LoginVipInfo.class);
            return patchProxyResultProxy.isSupported ? (LoginVipInfo) patchProxyResultProxy.result : new LoginVipInfo(parcel);
        }

        /* JADX WARN: Type inference failed for: r9v2, types: [com.xiaomi.gamecenter.sdk.entry.LoginVipInfo, java.lang.Object] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ LoginVipInfo createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 610, new Class[]{Parcel.class}, Object.class);
            if (!patchProxyResultProxy.isSupported) {
                return createFromParcel(parcel);
            }
            ?? r9 = patchProxyResultProxy.result;
            return r9;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public LoginVipInfo[] newArray(int i) {
            return new LoginVipInfo[i];
        }

        /* JADX WARN: Type inference failed for: r10v3, types: [com.xiaomi.gamecenter.sdk.entry.LoginVipInfo[], java.lang.Object[]] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ LoginVipInfo[] newArray(int i) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 609, new Class[]{Integer.TYPE}, Object[].class);
            return patchProxyResultProxy.isSupported ? (Object[]) patchProxyResultProxy.result : newArray(i);
        }
    };
    public static ChangeQuickRedirect changeQuickRedirect;
    private boolean needShow;
    private int retCode;

    public LoginVipInfo(Parcel parcel) {
        this.retCode = parcel.readInt();
        this.needShow = parcel.readByte() != 0;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public int getRetCode() {
        return this.retCode;
    }

    public boolean isNeedShow() {
        return this.needShow;
    }

    public String toString() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 607, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("retCode", this.retCode);
            jSONObject.put("needShow", this.needShow);
            return jSONObject.toString();
        } catch (JSONException unused) {
            return "LoginVipInfo{retCode=" + this.retCode + ", needShow=" + this.needShow + '}';
        }
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        if (PatchProxy.proxy(new Object[]{parcel, new Integer(i)}, this, changeQuickRedirect, false, 606, new Class[]{Parcel.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        parcel.writeInt(this.retCode);
        parcel.writeByte(this.needShow ? (byte) 1 : (byte) 0);
    }
}
