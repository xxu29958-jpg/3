package com.bantuxiaomi;

import android.content.Context;
import android.support.multidex.MultiDex;
import android.util.Log;
import com.bantuxiaomi.a.a;
import com.bantuxiaomi.apiadapter.IAdapterFactory;
import com.bantuxiaomi.apiadapter.xiaomi.ChannelApplication;
import com.bantuxiaomi.ex.ExCollector;
import com.bantuxiaomi.plugin.PluginManager;
import com.bantuxiaomi.plugin.PluginNode;
import com.bantuxiaomi.plugin.PluginStatus;
import com.bantuxiaomi.utility.AppConfig;
import java.io.File;

/* JADX INFO: compiled from: QuickSdkApplication.java */
/* JADX INFO: loaded from: classes.dex */
public class GameApplication extends ChannelApplication {
    private IAdapterFactory a = null;

    @Override // android.content.ContextWrapper
    protected void attachBaseContext(Context base) {
        Log.d(a.k, "QuickSdkApplication attachBaseContext");
        AppConfig.getInstance().init(base);
        ExCollector.a(base);
        super.attachBaseContext(base);
        try {
            MultiDex.install(this);
        } catch (Exception e) {
            e.printStackTrace();
            Log.e(a.k, "QuickSdkApplication attachBaseContext");
        }
    }

    @Override // com.bantuxiaomi.apiadapter.xiaomi.ChannelApplication, android.app.Application
    public void onCreate() {
        Log.d(a.k, "QuickSdkApplication onCreate");
        this.a = com.bantuxiaomi.utility.a.a();
        this.a.adtActivity().onApplicationInit(this);
        PluginManager.a().a(this);
        PluginManager.a().a(PluginNode.ONAPPLICATION_ONCREATE, this, PluginStatus.ONAPPLICATION_ONCREATE);
        super.onCreate();
        loadLib();
    }

    public void loadLib() {
        if (new File(String.valueOf(getApplicationInfo().nativeLibraryDir) + File.separator + "libqkcheck.so").exists()) {
            System.loadLibrary("qkcheck");
        }
    }
}
