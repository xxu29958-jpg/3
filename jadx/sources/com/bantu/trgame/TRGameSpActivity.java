package com.bantu.trgame;

import android.content.Intent;
import android.util.Log;
import com.bantuxiaomi.GameSplashActivity;

/* JADX INFO: loaded from: classes.dex */
public class TRGameSpActivity extends GameSplashActivity {
    @Override // com.bantuxiaomi.GameSplashActivity
    public int getBackgroundColor() {
        return -1;
    }

    @Override // com.bantuxiaomi.GameSplashActivity
    public void onSplashStop() {
        if ((getIntent().getFlags() & 4194304) != 0) {
            Log.d("cocos2dx", "TRGameSpActivity onSplashStop is FLAG_ACTIVITY_BROUGHT_TO_FRONT");
            finish();
        } else {
            Intent intent = new Intent(this, (Class<?>) TRGame.class);
            intent.addFlags(268468224);
            startActivity(intent);
            finish();
        }
    }
}
