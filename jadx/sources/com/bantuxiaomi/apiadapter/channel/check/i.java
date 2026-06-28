package com.bantuxiaomi.apiadapter.channel.check;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.os.Build;
import android.os.Bundle;
import android.os.Looper;
import com.bantuxiaomi.GameSplashActivity;
import com.bantuxiaomi.entity.GameRoleInfo;
import com.bantuxiaomi.utility.AppConfig;
import java.util.List;

/* JADX INFO: compiled from: CheckTool.java */
/* JADX INFO: loaded from: classes.dex */
public final class i {
    private static final int c = 1;
    private static final int d = 2;
    private Context a;
    private f b;
    private boolean e = false;

    public i(Context context, f counter) {
        this.a = context;
        this.b = counter;
    }

    @SuppressLint({"NewApi"})
    private void a(Context context) {
        if (Build.VERSION.SDK_INT >= 14) {
            ((Application) context).registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() { // from class: com.bantuxiaomi.apiadapter.channel.check.i.1
                @Override // android.app.Application.ActivityLifecycleCallbacks
                public final void onActivityStopped(Activity arg0) {
                }

                @Override // android.app.Application.ActivityLifecycleCallbacks
                public final void onActivityStarted(Activity arg0) {
                }

                @Override // android.app.Application.ActivityLifecycleCallbacks
                public final void onActivitySaveInstanceState(Activity arg0, Bundle arg1) {
                }

                @Override // android.app.Application.ActivityLifecycleCallbacks
                public final void onActivityResumed(Activity arg0) {
                }

                @Override // android.app.Application.ActivityLifecycleCallbacks
                public final void onActivityPaused(Activity arg0) {
                }

                @Override // android.app.Application.ActivityLifecycleCallbacks
                public final void onActivityDestroyed(Activity activity) {
                    boolean z;
                    Class<?> superclass = activity.getClass();
                    while (true) {
                        if (superclass.getSuperclass() == null) {
                            z = false;
                            break;
                        } else {
                            if (superclass.getSuperclass().getName().equals(GameSplashActivity.class.getName())) {
                                z = true;
                                break;
                            }
                            superclass = superclass.getSuperclass();
                        }
                    }
                    if (z) {
                        i.this.e = true;
                    }
                }

                @Override // android.app.Application.ActivityLifecycleCallbacks
                public final void onActivityCreated(Activity activity, Bundle arg1) {
                }
            });
        }
    }

    private static /* synthetic */ boolean b(Class cls) {
        while (cls.getSuperclass() != null) {
            if (cls.getSuperclass().getName().equals(GameSplashActivity.class.getName())) {
                return true;
            }
            cls = cls.getSuperclass();
        }
        return false;
    }

    private static boolean a(Class<?> clazz) {
        while (clazz.getSuperclass() != null) {
            if (clazz.getSuperclass().getName().equals(GameSplashActivity.class.getName())) {
                return true;
            }
            clazz = clazz.getSuperclass();
        }
        return false;
    }

    public final void a(List<String> list) {
        if (this.b.o() > 1) {
            list.add("初始化被多次调用");
        }
    }

    public final void b(List<String> list) {
        try {
            if (this.a.getApplicationInfo().targetSdkVersion > 19) {
                list.add("为了保证渠道sdk能够在6.0机型上正常运行，targetVersion应设置为19");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public final void c(List<String> list) {
        try {
            if (this.a.getResources().getConfiguration().orientation == 2) {
                if (!AppConfig.getInstance().isLandScape()) {
                    list.add("setIsLandScape是否设置为true，并且在调用初始化接口之前被调用");
                }
            } else if (AppConfig.getInstance().isLandScape()) {
                list.add("setIsLandScape是否设置为false，并且在调用初始化接口之前被调用");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public final void d(List<String> list) {
        if (this.b.q() == 0) {
            list.add("setGameRoleInfo接口没有被调用");
        }
    }

    public final void e(List<String> list) {
        String tmp = "";
        if (this.b.m() == 0) {
            tmp = "onCreate";
        }
        if (this.b.n() == 0) {
            tmp = String.valueOf(tmp) + ("".equals(tmp) ? "onStart" : " onStart");
        }
        if (!"".equals(tmp)) {
            list.add(String.valueOf(tmp) + "接口未被调用，请检查生命周期接口是否接入");
        }
    }

    public final void f(List<String> list) {
        if (this.b.o() == 0) {
            list.add("init接口应在Activity的onCreate方法中被调用");
        }
    }

    public static void a(List<String> list, String position) {
        if (!(Thread.currentThread() == Looper.getMainLooper().getThread())) {
            list.add(String.valueOf(position) + "接口应在UI线程上调用");
        }
    }

    public static void a(List<String> list, GameRoleInfo roleInfo) {
        a(list, roleInfo, 2);
    }

    public static void b(List<String> list, GameRoleInfo roleInfo) {
        a(list, roleInfo, 1);
    }

    private static void a(List<String> list, GameRoleInfo info, int type) {
        String sub = "";
        switch (type) {
            case 1:
                sub = "支付参数";
                break;
            case 2:
                sub = "上传角色信息参数";
                break;
        }
        if (info.getGameRoleID() == null || "".equals(info.getGameRoleID())) {
            list.add(String.valueOf(sub) + "gameRoleID不能为null或空字符串");
        }
        if (info.getGameRoleLevel() == null || "".equals(info.getGameRoleLevel())) {
            list.add(String.valueOf(sub) + "gameRoleLevel不能为null或空字符串");
        }
        if (info.getGameRoleName() == null || "".equals(info.getGameRoleName())) {
            list.add(String.valueOf(sub) + "gameRoleName不能为null或空字符串");
        }
        if (info.getServerID() == null || "".equals(info.getServerID())) {
            list.add(String.valueOf(sub) + "serverID不能为null或空字符串");
        }
        if (info.getServerName() != null) {
            if (!"".equals(Boolean.valueOf(info.getServerName() == null))) {
                return;
            }
        }
        list.add(String.valueOf(sub) + "serverName不能为null或空字符串");
    }
}
