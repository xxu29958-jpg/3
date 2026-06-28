package com.xiaomi.gamecenter.sdk.paysdk;

import android.os.Parcel;
import android.os.Parcelable;
import android.util.Log;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class MiPaySDKError implements Parcelable {
    public static final Parcelable.Creator<MiPaySDKError> CREATOR = new Parcelable.Creator<MiPaySDKError>() { // from class: com.xiaomi.gamecenter.sdk.paysdk.MiPaySDKError.1
        public static ChangeQuickRedirect changeQuickRedirect;

        public MiPaySDKError a(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 1014, new Class[]{Parcel.class}, MiPaySDKError.class);
            return patchProxyResultProxy.isSupported ? (MiPaySDKError) patchProxyResultProxy.result : new MiPaySDKError(parcel);
        }

        public MiPaySDKError[] a(int i) {
            return new MiPaySDKError[i];
        }

        /* JADX WARN: Type inference failed for: r9v2, types: [com.xiaomi.gamecenter.sdk.paysdk.MiPaySDKError, java.lang.Object] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ MiPaySDKError createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 1016, new Class[]{Parcel.class}, Object.class);
            if (!patchProxyResultProxy.isSupported) {
                return a(parcel);
            }
            ?? r9 = patchProxyResultProxy.result;
            return r9;
        }

        /* JADX WARN: Type inference failed for: r10v3, types: [com.xiaomi.gamecenter.sdk.paysdk.MiPaySDKError[], java.lang.Object[]] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ MiPaySDKError[] newArray(int i) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 1015, new Class[]{Integer.TYPE}, Object[].class);
            return patchProxyResultProxy.isSupported ? (Object[]) patchProxyResultProxy.result : a(i);
        }
    };
    public static ChangeQuickRedirect changeQuickRedirect;
    final int a;
    final int b;
    final String c;

    public MiPaySDKError(int i, int i2) {
        this.a = i;
        this.b = i2;
        this.c = "";
    }

    public MiPaySDKError(int i, int i2, String str) {
        this.a = i;
        this.b = i2;
        this.c = str;
    }

    public MiPaySDKError(int i, String str) {
        this.a = i;
        this.b = 0;
        this.c = str;
    }

    public MiPaySDKError(Parcel parcel) {
        this.a = parcel.readInt();
        this.b = parcel.readInt();
        this.c = parcel.readString();
    }

    public String a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1011, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("errorCode", this.a);
            jSONObject.put("subErrorCode", this.b);
            jSONObject.put("message", this.c);
        } catch (JSONException e) {
            Log.e("MiPaySDkErr", "toJsonStr", e);
        }
        return jSONObject.toString();
    }

    public int b() {
        return this.a;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String toString() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1013, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        return "MiPaySDKError{errorCode=" + this.a + ", subErrorCode='" + this.b + "', message='" + this.c + "'}";
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        if (PatchProxy.proxy(new Object[]{parcel, new Integer(i)}, this, changeQuickRedirect, false, 1012, new Class[]{Parcel.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        parcel.writeInt(this.a);
        parcel.writeInt(this.b);
        parcel.writeString(this.c);
    }
}
