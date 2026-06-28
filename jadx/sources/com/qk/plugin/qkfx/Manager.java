package com.qk.plugin.qkfx;

import android.util.Log;
import com.quicksdk.plugin.IPluginInit;
import com.quicksdk.plugin.PluginManager;
import com.quicksdk.plugin.PluginNode;

/* JADX INFO: loaded from: classes2.dex */
public class Manager implements IPluginInit {
    public static final String TAG = "plugin.qkfx";

    public void registerPlugins(PluginManager pluginManager) {
        Log.d(TAG, "registerPlugins");
        pluginManager.registerPlugin(PluginNode.SET_GAME_ROLE, new SetGameRolePlugin());
    }
}
