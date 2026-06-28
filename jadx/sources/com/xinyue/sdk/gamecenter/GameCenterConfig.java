package com.xinyue.sdk.gamecenter;

/* JADX INFO: loaded from: classes.dex */
public class GameCenterConfig {
    private String appId;
    private String channel;
    private boolean loadLocalWeb;
    private String packageName;

    private GameCenterConfig() {
        this.loadLocalWeb = true;
    }

    public static Builder builder() {
        return new Builder();
    }

    public boolean isLoadLocalWeb() {
        return this.loadLocalWeb;
    }

    public void setLoadLocalWeb(boolean z) {
        this.loadLocalWeb = z;
    }

    public String getAppId() {
        return this.appId;
    }

    public String getChannel() {
        return this.channel;
    }

    public String getPackageName() {
        return this.packageName;
    }

    public static class Builder {
        private String appId;
        private String channel;
        private boolean loadLocalWeb = true;
        private String packageName;

        public Builder setLoadLocalWeb(boolean z) {
            this.loadLocalWeb = z;
            return this;
        }

        public Builder setAppId(String str) {
            this.appId = str;
            return this;
        }

        public Builder setChannel(String str) {
            this.channel = str;
            return this;
        }

        public Builder setPackageName(String str) {
            this.packageName = str;
            return this;
        }

        public GameCenterConfig build() {
            GameCenterConfig gameCenterConfig = new GameCenterConfig();
            gameCenterConfig.loadLocalWeb = this.loadLocalWeb;
            gameCenterConfig.appId = this.appId;
            gameCenterConfig.channel = this.channel;
            gameCenterConfig.packageName = this.packageName;
            return gameCenterConfig;
        }
    }
}
