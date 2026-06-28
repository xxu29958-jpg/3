package com.xiaomi.gamecenter.sdk.verifyid;

import android.os.Parcel;
import android.os.Parcelable;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class MessageVerifyId implements Parcelable {
    public static final Parcelable.Creator<MessageVerifyId> CREATOR = new Parcelable.Creator<MessageVerifyId>() { // from class: com.xiaomi.gamecenter.sdk.verifyid.MessageVerifyId.1
        public static ChangeQuickRedirect changeQuickRedirect;

        public MessageVerifyId a(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 2129, new Class[]{Parcel.class}, MessageVerifyId.class);
            return patchProxyResultProxy.isSupported ? (MessageVerifyId) patchProxyResultProxy.result : new MessageVerifyId(parcel);
        }

        public MessageVerifyId[] a(int i) {
            return new MessageVerifyId[i];
        }

        /* JADX WARN: Type inference failed for: r9v2, types: [com.xiaomi.gamecenter.sdk.verifyid.MessageVerifyId, java.lang.Object] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ MessageVerifyId createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 2131, new Class[]{Parcel.class}, Object.class);
            if (!patchProxyResultProxy.isSupported) {
                return a(parcel);
            }
            ?? r9 = patchProxyResultProxy.result;
            return r9;
        }

        /* JADX WARN: Type inference failed for: r10v3, types: [com.xiaomi.gamecenter.sdk.verifyid.MessageVerifyId[], java.lang.Object[]] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ MessageVerifyId[] newArray(int i) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 2130, new Class[]{Integer.TYPE}, Object[].class);
            return patchProxyResultProxy.isSupported ? (Object[]) patchProxyResultProxy.result : a(i);
        }
    };
    public static ChangeQuickRedirect changeQuickRedirect;
    protected int a;
    protected boolean b;
    protected String c;
    protected String d;
    protected String e;
    protected int f;
    protected String g;
    protected String h;
    protected JSONObject i;

    public MessageVerifyId() {
        this.g = "";
        this.h = "";
    }

    public MessageVerifyId(Parcel parcel) {
        this.g = "";
        this.h = "";
        this.a = parcel.readInt();
        this.b = parcel.readByte() != 0;
        this.c = parcel.readString();
        this.d = parcel.readString();
        this.e = parcel.readString();
        this.f = parcel.readInt();
        this.g = parcel.readString();
        this.h = parcel.readString();
    }

    public MessageVerifyId(JSONObject jSONObject) {
        this.g = "";
        this.h = "";
        if (jSONObject == null) {
            return;
        }
        this.a = jSONObject.optInt("errorCode", -1);
        if (jSONObject.has("isAdult")) {
            this.b = jSONObject.optBoolean("isAdult", false);
        }
        this.c = jSONObject.optString("pid");
        this.d = jSONObject.optString("bgUrl");
        this.e = jSONObject.optString("extention");
        this.f = jSONObject.optInt("confId", -1);
        this.g = jSONObject.optString("pi", "");
        this.h = jSONObject.optString("openSession");
    }

    public int a() {
        return this.a;
    }

    public void a(int i) {
        this.a = i;
    }

    public void a(String str) {
        this.c = str;
    }

    public void a(JSONObject jSONObject) {
        this.i = jSONObject;
    }

    public void a(boolean z) {
        this.b = z;
    }

    public void b(int i) {
        this.f = i;
    }

    public void b(String str) {
        this.e = str;
    }

    public boolean b() {
        return this.b;
    }

    public String c() {
        return this.c;
    }

    public String d() {
        return this.e;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public int e() {
        return this.f;
    }

    public JSONObject f() {
        return this.i;
    }

    public String g() {
        return this.d;
    }

    public String h() {
        return this.g;
    }

    public String i() {
        return this.h;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        if (PatchProxy.proxy(new Object[]{parcel, new Integer(i)}, this, changeQuickRedirect, false, 2128, new Class[]{Parcel.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        parcel.writeInt(this.a);
        parcel.writeByte(this.b ? (byte) 1 : (byte) 0);
        parcel.writeString(this.c);
        parcel.writeString(this.d);
        parcel.writeString(this.e);
        parcel.writeInt(this.f);
        parcel.writeString(this.g);
        parcel.writeString(this.h);
    }
}
