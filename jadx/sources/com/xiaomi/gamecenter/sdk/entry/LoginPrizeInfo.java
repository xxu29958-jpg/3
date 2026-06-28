package com.xiaomi.gamecenter.sdk.entry;

import android.os.Parcel;
import android.os.Parcelable;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.onetrack.g.a;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class LoginPrizeInfo implements Parcelable {
    public static final Parcelable.Creator<LoginPrizeInfo> CREATOR = new Parcelable.Creator<LoginPrizeInfo>() { // from class: com.xiaomi.gamecenter.sdk.entry.LoginPrizeInfo.1
        public static ChangeQuickRedirect changeQuickRedirect;

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public LoginPrizeInfo createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 596, new Class[]{Parcel.class}, LoginPrizeInfo.class);
            return patchProxyResultProxy.isSupported ? (LoginPrizeInfo) patchProxyResultProxy.result : new LoginPrizeInfo(parcel);
        }

        /* JADX WARN: Type inference failed for: r9v2, types: [com.xiaomi.gamecenter.sdk.entry.LoginPrizeInfo, java.lang.Object] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ LoginPrizeInfo createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 598, new Class[]{Parcel.class}, Object.class);
            if (!patchProxyResultProxy.isSupported) {
                return createFromParcel(parcel);
            }
            ?? r9 = patchProxyResultProxy.result;
            return r9;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public LoginPrizeInfo[] newArray(int i) {
            return new LoginPrizeInfo[i];
        }

        /* JADX WARN: Type inference failed for: r10v3, types: [com.xiaomi.gamecenter.sdk.entry.LoginPrizeInfo[], java.lang.Object[]] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ LoginPrizeInfo[] newArray(int i) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 597, new Class[]{Integer.TYPE}, Object[].class);
            return patchProxyResultProxy.isSupported ? (Object[]) patchProxyResultProxy.result : newArray(i);
        }
    };
    public static ChangeQuickRedirect changeQuickRedirect;
    private final int code;
    private final boolean emptyFlag;
    private final String msg;
    public String rawData;

    public LoginPrizeInfo(Parcel parcel) {
        this.code = parcel.readInt();
        this.msg = parcel.readString();
        this.rawData = parcel.readString();
        this.emptyFlag = parcel.readByte() != 0;
    }

    private LoginPrizeInfo(JSONObject jSONObject) {
        this.rawData = jSONObject.toString().replace(" ", "");
        this.code = jSONObject.optInt(a.d);
        this.msg = jSONObject.optString("msg");
        this.emptyFlag = jSONObject.optBoolean("dataEmptyFlag");
    }

    public static LoginPrizeInfo fromJson(JSONObject jSONObject) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{jSONObject}, null, changeQuickRedirect, true, 593, new Class[]{JSONObject.class}, LoginPrizeInfo.class);
        if (patchProxyResultProxy.isSupported) {
            return (LoginPrizeInfo) patchProxyResultProxy.result;
        }
        if (jSONObject == null) {
            return null;
        }
        return new LoginPrizeInfo(jSONObject);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public int getCode() {
        return this.code;
    }

    public String getMsg() {
        return this.msg;
    }

    public boolean isEmptyFlag() {
        return this.emptyFlag;
    }

    public String toString() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 595, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put(a.d, this.code);
            jSONObject.put("msg", this.msg);
            jSONObject.put("emptyFlag", this.emptyFlag);
            jSONObject.put("rawData", this.rawData);
            return jSONObject.toString();
        } catch (JSONException unused) {
            return "LoginPrizeInfo{code=" + this.code + ", msg='" + this.msg + "', emptyFlag=" + this.emptyFlag + ", rawData='" + this.rawData + '}';
        }
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        if (PatchProxy.proxy(new Object[]{parcel, new Integer(i)}, this, changeQuickRedirect, false, 594, new Class[]{Parcel.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        parcel.writeInt(this.code);
        parcel.writeString(this.msg);
        parcel.writeString(this.rawData);
        parcel.writeByte(this.emptyFlag ? (byte) 1 : (byte) 0);
    }
}
