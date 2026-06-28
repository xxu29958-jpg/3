package com.bantuxiaomi.notifier;

import com.bantuxiaomi.entity.UserInfo;

/* JADX INFO: loaded from: classes.dex */
public interface LoginNotifier {
    void onCancel();

    void onFailed(String str, String str2);

    void onSuccess(UserInfo userInfo);
}
