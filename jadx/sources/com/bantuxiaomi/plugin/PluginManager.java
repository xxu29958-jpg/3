package com.bantuxiaomi.plugin;

import android.app.Activity;
import android.content.Context;
import android.util.Log;
import com.bantuxiaomi.BaseCallBack;
import com.bantuxiaomi.ex.ExUtils;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class PluginManager {
    private static final String a = "channel.PM";
    private static PluginManager b = null;
    private HashMap<PluginNode, ArrayList<IPlugin>> c = new HashMap<>();
    private List<String> d = new ArrayList();

    private PluginManager() {
    }

    public static PluginManager a() {
        if (b == null) {
            synchronized (PluginManager.class) {
                if (b == null) {
                    b = new PluginManager();
                }
            }
        }
        return b;
    }

    public static void b() {
        b = null;
    }

    public final void a(Context activity) {
        if (activity == null) {
            Log.e(a, "IP error, activity is null");
            return;
        }
        try {
            for (String str : activity.getAssets().list("")) {
                if (str.startsWith("com.qk.plugin") && !this.d.contains(str)) {
                    this.d.add(str);
                }
            }
        } catch (IOException e) {
            this.d = null;
            ExUtils.printThrowableInfo(e);
        }
        try {
            if (this.d == null || this.d.size() <= 0) {
                Log.d(a, "no plugin");
                return;
            }
            for (String str2 : this.d) {
                Log.d(a, "pluginName = " + str2);
                Class<?> cls = Class.forName(str2);
                cls.getDeclaredMethod("registerPlugins", PluginManager.class).invoke(cls.newInstance(), a());
            }
        } catch (Exception e2) {
            ExUtils.printThrowableInfo(e2);
        }
    }

    private void b(Context activity) {
        try {
            for (String fileName : activity.getAssets().list("")) {
                if (fileName.startsWith("com.qk.plugin") && !this.d.contains(fileName)) {
                    this.d.add(fileName);
                }
            }
        } catch (IOException ex) {
            this.d = null;
            ExUtils.printThrowableInfo(ex);
        }
    }

    private void c() {
        try {
            if (this.d != null && this.d.size() > 0) {
                for (String pluginName : this.d) {
                    Log.d(a, "pluginName = " + pluginName);
                    Class<?> refClass = Class.forName(pluginName);
                    Object instance = refClass.newInstance();
                    refClass.getDeclaredMethod("registerPlugins", PluginManager.class).invoke(instance, a());
                }
                return;
            }
            Log.d(a, "no plugin");
        } catch (Exception e) {
            ExUtils.printThrowableInfo(e);
        }
    }

    public void registerPlugin(PluginNode node, IPlugin plugin) {
        try {
            if (!this.c.containsKey(node)) {
                this.c.put(node, new ArrayList<>());
            }
            this.c.get(node).add(plugin);
        } catch (Exception e) {
            ExUtils.printThrowableInfo(e);
        }
    }

    public final void a(Activity activity, PluginNode node, int funcType, String adParams, BaseCallBack callBack, Object... infos) {
        try {
            ArrayList<IPlugin> pluginList = this.c.get(node);
            if (pluginList != null && pluginList.size() > 0) {
                Iterator<IPlugin> it = pluginList.iterator();
                while (it.hasNext()) {
                    it.next().callAD(activity, funcType, adParams, callBack, infos);
                }
            }
        } catch (Exception ex) {
            Log.e(a, "callPlugin erro: " + ex.toString());
            ExUtils.printThrowableInfo(ex);
        }
    }

    public final void a(PluginNode node, Object... objs) {
        try {
            ArrayList<IPlugin> pluginList = this.c.get(node);
            if (pluginList != null && pluginList.size() > 0) {
                Iterator<IPlugin> it = pluginList.iterator();
                while (it.hasNext()) {
                    it.next().callPlugin(objs);
                }
            }
        } catch (Exception ex) {
            Log.e(a, "callPlugin erro: " + ex.toString());
            ExUtils.printThrowableInfo(ex);
        }
    }

    public final void a(PluginNode node, BaseCallBack callBack, Object... objs) {
        try {
            ArrayList<IPlugin> pluginList = this.c.get(node);
            if (pluginList != null && pluginList.size() > 0) {
                Iterator<IPlugin> it = pluginList.iterator();
                while (it.hasNext()) {
                    it.next().callPlugin(callBack, objs);
                }
            }
        } catch (Exception ex) {
            Log.e(a, "callPlugin erro: " + ex.toString());
            ExUtils.printThrowableInfo(ex);
        }
    }

    private String b(PluginNode node, Object... objs) {
        try {
            ArrayList<IPlugin> pluginList = this.c.get(node);
            if (pluginList != null && pluginList.size() > 0) {
                Iterator<IPlugin> it = pluginList.iterator();
                while (it.hasNext()) {
                    it.next().callPlugin(objs);
                }
                return "";
            }
            return "";
        } catch (Exception ex) {
            Log.e("quick", "callPlugin erro: " + ex.toString());
            ExUtils.printThrowableInfo(ex);
            return "";
        }
    }
}
