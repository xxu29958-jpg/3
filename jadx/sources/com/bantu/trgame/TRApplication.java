package com.bantu.trgame;

import com.bantuxiaomi.GameApplication;

/* JADX INFO: loaded from: classes.dex */
public class TRApplication extends GameApplication {
    public static TRApplication TRInstance;

    @Override // com.bantuxiaomi.GameApplication, com.bantuxiaomi.apiadapter.xiaomi.ChannelApplication, android.app.Application
    public void onCreate() {
        super.onCreate();
        TRInstance = this;
    }

    @Override // android.app.Application
    public void onTerminate() {
        super.onTerminate();
    }
}
