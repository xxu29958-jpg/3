package com.xiaomi.gamecenter.sdk.milink;

import android.os.Parcel;
import android.os.Parcelable;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.utils.AccountType;

/* JADX INFO: loaded from: classes3.dex */
public class LoginEvent {

    public static class LoginCancelEvent {
    }

    public static class OAuthResultEvent implements Parcelable {
        public static final Parcelable.Creator<OAuthResultEvent> CREATOR = new Parcelable.Creator<OAuthResultEvent>() { // from class: com.xiaomi.gamecenter.sdk.milink.LoginEvent.OAuthResultEvent.1
            public static ChangeQuickRedirect changeQuickRedirect;

            public OAuthResultEvent a(Parcel parcel) {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 965, new Class[]{Parcel.class}, OAuthResultEvent.class);
                if (patchProxyResultProxy.isSupported) {
                    return (OAuthResultEvent) patchProxyResultProxy.result;
                }
                OAuthResultEvent oAuthResultEvent = new OAuthResultEvent();
                oAuthResultEvent.a = parcel.readInt();
                oAuthResultEvent.d = parcel.readString();
                oAuthResultEvent.f = parcel.readString();
                oAuthResultEvent.e = parcel.readString();
                oAuthResultEvent.b = parcel.readString();
                oAuthResultEvent.c = parcel.readString();
                oAuthResultEvent.g = Boolean.valueOf(parcel.readString()).booleanValue();
                oAuthResultEvent.h = AccountType.valueOf(parcel.readString());
                return oAuthResultEvent;
            }

            public OAuthResultEvent[] a(int i) {
                return new OAuthResultEvent[i];
            }

            /* JADX WARN: Type inference failed for: r9v2, types: [com.xiaomi.gamecenter.sdk.milink.LoginEvent$OAuthResultEvent, java.lang.Object] */
            @Override // android.os.Parcelable.Creator
            public /* synthetic */ OAuthResultEvent createFromParcel(Parcel parcel) {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{parcel}, this, changeQuickRedirect, false, 967, new Class[]{Parcel.class}, Object.class);
                if (!patchProxyResultProxy.isSupported) {
                    return a(parcel);
                }
                ?? r9 = patchProxyResultProxy.result;
                return r9;
            }

            /* JADX WARN: Type inference failed for: r10v3, types: [com.xiaomi.gamecenter.sdk.milink.LoginEvent$OAuthResultEvent[], java.lang.Object[]] */
            @Override // android.os.Parcelable.Creator
            public /* synthetic */ OAuthResultEvent[] newArray(int i) {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 966, new Class[]{Integer.TYPE}, Object[].class);
                return patchProxyResultProxy.isSupported ? (Object[]) patchProxyResultProxy.result : a(i);
            }
        };
        public static ChangeQuickRedirect changeQuickRedirect;
        private int a;
        private String b;
        private String c;
        private String d;
        private String e;
        private String f;
        private boolean g;
        private AccountType h;

        private OAuthResultEvent() {
        }

        public OAuthResultEvent(int i, String str, String str2, String str3, String str4, String str5, boolean z, AccountType accountType) {
            this.a = i;
            this.d = str;
            this.f = str2;
            this.e = str3;
            this.b = str4;
            this.c = str5;
            this.g = z;
            this.h = accountType;
        }

        public int a() {
            return this.a;
        }

        public String b() {
            return this.d;
        }

        public String c() {
            return this.f;
        }

        public String d() {
            return this.e;
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public String e() {
            return this.b;
        }

        public String f() {
            return this.c;
        }

        public boolean g() {
            return this.g;
        }

        public AccountType h() {
            return this.h;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            if (PatchProxy.proxy(new Object[]{parcel, new Integer(i)}, this, changeQuickRedirect, false, 964, new Class[]{Parcel.class, Integer.TYPE}, Void.TYPE).isSupported) {
                return;
            }
            parcel.writeInt(this.a);
            parcel.writeString(this.d);
            parcel.writeString(this.f);
            parcel.writeString(this.e);
            parcel.writeString(this.b);
            parcel.writeString(this.c);
            parcel.writeString(String.valueOf(this.g));
            parcel.writeString(String.valueOf(this.h));
        }
    }

    public static class SSOResultEvent {
        public static ChangeQuickRedirect changeQuickRedirect;
        private int a = 4;
        private long b;
        private String c;
        private AccountType d;

        public SSOResultEvent(long j, String str, AccountType accountType) {
            this.b = j;
            this.c = str;
            this.d = accountType;
        }

        public int a() {
            return this.a;
        }

        public long b() {
            return this.b;
        }

        public String c() {
            return this.c;
        }

        public AccountType d() {
            return this.d;
        }
    }
}
