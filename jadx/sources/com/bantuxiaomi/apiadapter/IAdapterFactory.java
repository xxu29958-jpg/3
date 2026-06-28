package com.bantuxiaomi.apiadapter;

/* JADX INFO: loaded from: classes.dex */
public interface IAdapterFactory {
    IActivityAdapter adtActivity();

    IExtendAdapter adtExtend();

    IPayAdapter adtPay();

    ISdkAdapter adtSdk();

    IUserAdapter adtUser();
}
