package com.xinyue.sdk.gamecenter;

import android.app.Activity;
import android.content.Intent;

/* JADX INFO: loaded from: classes.dex */
public class GameCenter {
    private static GameCenter instance;
    protected GameCenterConfig config;
    private boolean isInitialized = false;

    private GameCenter() {
    }

    public static synchronized GameCenter getInstance() {
        if (instance == null) {
            instance = new GameCenter();
        }
        return instance;
    }

    public void init(GameCenterConfig gameCenterConfig) {
        this.config = gameCenterConfig;
        this.isInitialized = true;
    }

    public String getWebUrl() {
        GameCenterConfig gameCenterConfig = this.config;
        if (gameCenterConfig == null) {
            return null;
        }
        return gameCenterConfig.isLoadLocalWeb() ? "file:///android_asset/index.html" : "https://gold.xyplay.cn/app/download/#/";
    }

    public void show(Activity activity) {
        if (!this.isInitialized) {
            throw new IllegalStateException("GameCenter未初始化，请先调用init方法");
        }
        Intent intent = new Intent(activity, (Class<?>) GameCenterWebActivity.class);
        intent.putExtra(GameCenterWebActivity.EXTRA_LOAD_LOCAL, this.config.isLoadLocalWeb());
        intent.putExtra(GameCenterWebActivity.EXTRA_URL, getWebUrl());
        activity.startActivity(intent);
    }

    public void close() {
        if (!this.isInitialized) {
            throw new IllegalStateException("GameCenter未初始化，请先调用init方法");
        }
    }
}
