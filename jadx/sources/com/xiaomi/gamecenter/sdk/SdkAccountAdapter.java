package com.xiaomi.gamecenter.sdk;

import android.content.Context;
import com.xiaomi.gamecenter.sdk.entry.AccountStatus;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class SdkAccountAdapter {
    public static ChangeQuickRedirect changeQuickRedirect;
    private Context a;
    private AccountStatus b = AccountStatus.LOCAL;
    private PaymentType c = PaymentType.NOTYPE;

    public enum PaymentType {
        LOCALPAY,
        SERVICEPAY,
        NOTYPE;

        public static ChangeQuickRedirect changeQuickRedirect;

        public static PaymentType valueOf(String str) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 359, new Class[]{String.class}, PaymentType.class);
            return (PaymentType) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : Enum.valueOf(PaymentType.class, str));
        }

        /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
        public static PaymentType[] valuesCustom() {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 358, new Class[0], PaymentType[].class);
            return (PaymentType[]) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : values().clone());
        }
    }

    public SdkAccountAdapter(Context context) {
        this.a = context;
    }

    public void a(AccountStatus accountStatus) {
        PaymentType paymentType;
        this.b = accountStatus;
        if (accountStatus == AccountStatus.LOCAL) {
            paymentType = PaymentType.LOCALPAY;
        } else if (accountStatus != AccountStatus.SERVICE) {
            return;
        } else {
            paymentType = PaymentType.SERVICEPAY;
        }
        this.c = paymentType;
    }

    public boolean a() {
        return this.b == AccountStatus.LOCAL;
    }

    public boolean b() {
        return this.b == AccountStatus.SERVICE;
    }

    public boolean c() {
        return this.c == PaymentType.LOCALPAY;
    }

    public boolean d() {
        return this.c == PaymentType.SERVICEPAY;
    }
}
