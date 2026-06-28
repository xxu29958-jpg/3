package com.xinyue.sdk.quick;

import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public interface XinyuePayV2Listener {
    void BuyProductCallback(XinyuePayV2BuyResult xinyuePayV2BuyResult);

    void GetProductListCallback(int i, String str, List<XinyuePayV2Product> list);

    void InitCallback(int i, String str);
}
