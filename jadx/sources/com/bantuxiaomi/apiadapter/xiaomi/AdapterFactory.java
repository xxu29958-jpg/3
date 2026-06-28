package com.bantuxiaomi.apiadapter.xiaomi;

import com.bantuxiaomi.apiadapter.IActivityAdapter;
import com.bantuxiaomi.apiadapter.IAdapterFactory;
import com.bantuxiaomi.apiadapter.IExtendAdapter;
import com.bantuxiaomi.apiadapter.IPayAdapter;
import com.bantuxiaomi.apiadapter.ISdkAdapter;
import com.bantuxiaomi.apiadapter.IUserAdapter;

/* JADX INFO: loaded from: classes.dex */
public class AdapterFactory implements IAdapterFactory {
    @Override // com.bantuxiaomi.apiadapter.IAdapterFactory
    public IActivityAdapter adtActivity() {
        return ActivityAdapter.getInstance();
    }

    @Override // com.bantuxiaomi.apiadapter.IAdapterFactory
    public IPayAdapter adtPay() {
        return PayAdapter.getInstance();
    }

    @Override // com.bantuxiaomi.apiadapter.IAdapterFactory
    public ISdkAdapter adtSdk() {
        return SdkAdapter.getInstance();
    }

    @Override // com.bantuxiaomi.apiadapter.IAdapterFactory
    public IUserAdapter adtUser() {
        return UserAdapter.getInstance();
    }

    @Override // com.bantuxiaomi.apiadapter.IAdapterFactory
    public IExtendAdapter adtExtend() {
        return ExtendAdapter.getInstance();
    }
}
