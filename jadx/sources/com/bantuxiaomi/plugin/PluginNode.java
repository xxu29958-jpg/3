package com.bantuxiaomi.plugin;

/* JADX INFO: loaded from: classes.dex */
public enum PluginNode {
    CALL_AD,
    AT_CALL_EXTEND_FUNCTION,
    ONAPPLICATION_ONCREATE,
    BEFORE_INIT,
    BEFOER_CHANNEL_INIT,
    AFTER_INIT,
    BEFORE_LOGIN,
    BEFORE_CHANNEL_LOGIN,
    AFTER_LOGIN,
    AFTER_SWITCH,
    BEFORE_LOGOUT,
    BEFORE_CHANNEL_LOGOUT,
    AFTER_LOGOUT,
    BEFORE_PAY,
    BEFOER_CHANNEL_PAY,
    AFTER_PAY,
    BEFORE_EXIT,
    BEFORE_CHANNEL_EXIT,
    AFTER_EXIT,
    ON_CREATE,
    ON_START,
    ON_RESTART,
    ON_PAUSE,
    ON_RESUME,
    ON_STOP,
    ON_DESTROY,
    ON_NEW_INTENT,
    ON_ACTIVITY_RESULT,
    SET_GAME_ROLE;

    /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
    public static PluginNode[] valuesCustom() {
        PluginNode[] pluginNodeArrValuesCustom = values();
        int length = pluginNodeArrValuesCustom.length;
        PluginNode[] pluginNodeArr = new PluginNode[length];
        System.arraycopy(pluginNodeArrValuesCustom, 0, pluginNodeArr, 0, length);
        return pluginNodeArr;
    }
}
