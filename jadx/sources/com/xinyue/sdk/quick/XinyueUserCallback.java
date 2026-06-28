package com.xinyue.sdk.quick;

/* JADX INFO: loaded from: classes.dex */
public interface XinyueUserCallback {
    void ExitCallback(int i, String str);

    void GameTimeOut(int i, String str);

    void InitCallback(int i, String str);

    void LoginCallback(int i, String str);

    void LogoutCallback(int i, String str);
}
