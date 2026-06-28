package com.bantuxiaomi.apiadapter;

import android.app.Activity;
import com.bantuxiaomi.entity.GameRoleInfo;
import com.bantuxiaomi.entity.OrderInfo;

/* JADX INFO: loaded from: classes.dex */
public interface IPayAdapter {
    void charge(Activity activity, OrderInfo orderInfo, GameRoleInfo gameRoleInfo);

    String getPayParams();

    void pay(Activity activity, String str, String str2, OrderInfo orderInfo, GameRoleInfo gameRoleInfo);
}
