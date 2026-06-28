package com.bantuxiaomi.apiadapter.undefined;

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
        return new ActivityAdapter();
    }

    @Override // com.bantuxiaomi.apiadapter.IAdapterFactory
    public IPayAdapter adtPay() {
        return new PayAdapter();
    }

    @Override // com.bantuxiaomi.apiadapter.IAdapterFactory
    public ISdkAdapter adtSdk() {
        return new SdkAdapter();
    }

    @Override // com.bantuxiaomi.apiadapter.IAdapterFactory
    public IUserAdapter adtUser() {
        return UserAdapter.getInstance();
    }

    @Override // com.bantuxiaomi.apiadapter.IAdapterFactory
    public IExtendAdapter adtExtend() {
        return new ExtendAdapter();
    }
}
