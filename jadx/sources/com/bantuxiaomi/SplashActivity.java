package com.bantuxiaomi;

import android.content.Intent;

/* JADX INFO: loaded from: classes.dex */
public class SplashActivity extends GameSplashActivity {
    @Override // com.bantuxiaomi.GameSplashActivity
    public int getBackgroundColor() {
        return -1;
    }

    @Override // com.bantuxiaomi.GameSplashActivity
    public void onSplashStop() {
        Intent intent = new Intent();
        intent.setAction("game.intent.action.qk.MAIN");
        intent.setPackage(getPackageName());
        startActivity(intent);
        finish();
    }
}
