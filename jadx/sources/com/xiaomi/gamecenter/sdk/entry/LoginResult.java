package com.xiaomi.gamecenter.sdk.entry;

import android.os.Parcel;
import android.os.Parcelable;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class LoginResult implements Parcelable {
    public static final Parcelable.Creator<LoginResult> CREATOR = new Parcelable.Creator<LoginResult>() { // from class: com.xiaomi.gamecenter.sdk.entry.LoginResult.1
        public static ChangeQuickRedirect changeQuickRedirect;

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public LoginResult createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 601, new Class[]{Parcel.class}, LoginResult.class);
            if (patchProxyResultProxy.isSupported) {
                return (LoginResult) patchProxyResultProxy.result;
            }
            LoginResult loginResult = new LoginResult();
            loginResult.errcode = parcel.readInt();
            loginResult.account = (MiAccountInfo) parcel.readParcelable(LoginResult.class.getClassLoader());
            loginResult.headUrl = parcel.readString();
            loginResult.userName = parcel.readString();
            loginResult.session = parcel.readString();
            return loginResult;
        }

        /* JADX WARN: Type inference failed for: r9v2, types: [com.xiaomi.gamecenter.sdk.entry.LoginResult, java.lang.Object] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ LoginResult createFromParcel(Parcel parcel) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 603, new Class[]{Parcel.class}, Object.class);
            if (!patchProxyResultProxy.isSupported) {
                return createFromParcel(parcel);
            }
            ?? r9 = patchProxyResultProxy.result;
            return r9;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public LoginResult[] newArray(int i) {
            return new LoginResult[i];
        }

        /* JADX WARN: Type inference failed for: r10v3, types: [com.xiaomi.gamecenter.sdk.entry.LoginResult[], java.lang.Object[]] */
        @Override // android.os.Parcelable.Creator
        public /* synthetic */ LoginResult[] newArray(int i) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 602, new Class[]{Integer.TYPE}, Object[].class);
            return patchProxyResultProxy.isSupported ? (Object[]) patchProxyResultProxy.result : newArray(i);
        }
    };
    public static ChangeQuickRedirect changeQuickRedirect;
    private MiAccountInfo account;
    private int errcode;
    private String headUrl;
    private boolean needWriteExtent = false;
    private String session;
    private String userName;

    public LoginResult() {
    }

    public LoginResult(int i, MiAccountInfo miAccountInfo) {
        this.errcode = i;
        this.account = miAccountInfo;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public MiAccountInfo getAccount() {
        return this.account;
    }

    public int getErrcode() {
        return this.errcode;
    }

    public String getHeadUrl() {
        return this.headUrl;
    }

    public String getSession() {
        return this.session;
    }

    public String getUserName() {
        return this.userName;
    }

    public boolean isNeedWriteExtent() {
        return this.needWriteExtent;
    }

    public void setAccount(MiAccountInfo miAccountInfo) {
        this.account = miAccountInfo;
    }

    public void setErrcode(int i) {
        this.errcode = i;
    }

    public void setHeadUrl(String str) {
        this.headUrl = str;
    }

    public void setNeedWriteExtent(boolean z) {
        this.needWriteExtent = z;
    }

    public void setSession(String str) {
        this.session = str;
    }

    public void setUserName(String str) {
        this.userName = str;
    }

    public String toString() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 600, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        return "LoginResult{errcode=" + this.errcode + ", account=" + this.account + ", needWriteExtent=" + this.needWriteExtent + ", headUrl='" + this.headUrl + "', userName='" + this.userName + "', session='" + this.session + "'}";
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        if (PatchProxy.proxy(new Object[]{parcel, new Integer(i)}, this, changeQuickRedirect, false, 599, new Class[]{Parcel.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        parcel.writeInt(this.errcode);
        parcel.writeParcelable(this.account, 0);
        if (this.needWriteExtent) {
            parcel.writeString(this.headUrl);
            parcel.writeString(this.userName);
            parcel.writeString(this.session);
        }
    }
}
