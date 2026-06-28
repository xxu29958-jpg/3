package com.xiaomi.gamecenter.sdk.utils;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public enum AccountType {
    AccountType_NOACCOUNT,
    AccountType_XIAOMIClOUD,
    AccountType_MITALK,
    AccountType_LOCAL,
    AccountType_MI,
    AccountType_WX,
    AccountType_QQ,
    AccountType_WB,
    AccountType_CANCEL;

    public static ChangeQuickRedirect changeQuickRedirect;

    public static AccountType fromInt(int i) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, null, changeQuickRedirect, true, 1741, new Class[]{Integer.TYPE}, AccountType.class);
        if (patchProxyResultProxy.isSupported) {
            return (AccountType) patchProxyResultProxy.result;
        }
        AccountType accountType = AccountType_XIAOMIClOUD;
        if (accountType.ordinal() != i) {
            AccountType accountType2 = AccountType_MITALK;
            if (accountType2.ordinal() == i) {
                return accountType2;
            }
            AccountType accountType3 = AccountType_NOACCOUNT;
            if (accountType3.ordinal() == i) {
                return accountType3;
            }
            AccountType accountType4 = AccountType_LOCAL;
            if (accountType4.ordinal() == i) {
                return accountType4;
            }
            AccountType accountType5 = AccountType_MI;
            if (accountType5.ordinal() == i) {
                return accountType5;
            }
            AccountType accountType6 = AccountType_WX;
            if (accountType6.ordinal() == i) {
                return accountType6;
            }
            AccountType accountType7 = AccountType_QQ;
            if (accountType7.ordinal() == i) {
                return accountType7;
            }
            AccountType accountType8 = AccountType_WB;
            if (accountType8.ordinal() == i) {
                return accountType8;
            }
            AccountType accountType9 = AccountType_CANCEL;
            if (accountType9.ordinal() == i) {
                return accountType9;
            }
        }
        return accountType;
    }

    public static AccountType valueOf(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1740, new Class[]{String.class}, AccountType.class);
        return (AccountType) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : Enum.valueOf(AccountType.class, str));
    }

    /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
    public static AccountType[] valuesCustom() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1739, new Class[0], AccountType[].class);
        return (AccountType[]) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : values().clone());
    }
}
