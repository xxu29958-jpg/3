package com.bantuxiaomi.apiadapter;

import android.app.Activity;
import com.bantuxiaomi.entity.GameRoleInfo;
import com.bantuxiaomi.entity.UserInfo;

/* JADX INFO: loaded from: classes.dex */
public interface IUserAdapter {
    UserInfo getUserInfo(Activity activity);

    void login(Activity activity);

    void logout(Activity activity);

    void setGameRoleInfo(Activity activity, GameRoleInfo gameRoleInfo, boolean z);
}
