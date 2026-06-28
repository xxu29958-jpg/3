package com.xiaomi.gamecenter.sdk.entry;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;

/* JADX INFO: loaded from: classes3.dex */
public class PaytypeModel {
    public static ChangeQuickRedirect changeQuickRedirect;
    private int logo;
    private String name;
    private PayType payType;

    public int getLogo() {
        return this.logo;
    }

    public String getName() {
        return this.name;
    }

    public PayType getPayType() {
        return this.payType;
    }

    public void setLogo(int i) {
        this.logo = i;
    }

    public void setName(String str) {
        this.name = str;
    }

    public void setPayType(PayType payType) {
        this.payType = payType;
    }
}
