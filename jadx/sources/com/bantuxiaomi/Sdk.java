package com.bantuxiaomi;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.text.TextUtils;
import android.util.Log;
import com.bantuxiaomi.apiadapter.IAdapterFactory;
import com.bantuxiaomi.apiadapter.channel.check.v;
import com.bantuxiaomi.b.a;
import com.bantuxiaomi.ex.ExCollector;
import com.bantuxiaomi.ex.ExNode;
import com.bantuxiaomi.ex.ExUtils;
import com.bantuxiaomi.net.Connect;
import com.bantuxiaomi.plugin.PluginManager;
import com.bantuxiaomi.plugin.PluginNode;
import com.bantuxiaomi.utility.AppConfig;
import com.bantuxiaomi.utility.g;
import com.bantuxiaomi.utility.k;

/* JADX INFO: loaded from: classes.dex */
public class Sdk {
    private static final String c = "BaseLib.Sdk";
    private static Sdk d = null;
    private static a e = null;
    private IAdapterFactory f;
    private Activity g;
    private Context h = null;
    private boolean i = true;
    public boolean a = true;
    public boolean b = true;
    private boolean j = true;
    private boolean k = true;
    private boolean l = true;
    private boolean m = true;
    private boolean n = true;

    private Sdk() {
        this.f = null;
        this.f = com.bantuxiaomi.utility.a.a();
    }

    public static Sdk getInstance() {
        if (d == null) {
            d = new Sdk();
        }
        return d;
    }

    public void init(Activity activity) {
        a(activity, AppConfig.getInstance().getProductCode(), AppConfig.getInstance().getProductKey());
    }

    public void init(Activity activity, String productCode, String productKey) {
        if (!TextUtils.isEmpty(AppConfig.getInstance().getProductCode()) && AppConfig.getInstance().getChannelType() != 0) {
            productCode = AppConfig.getInstance().getProductCode();
        }
        if (!TextUtils.isEmpty(AppConfig.getInstance().getProductKey()) && AppConfig.getInstance().getChannelType() != 0) {
            productKey = AppConfig.getInstance().getProductKey();
        }
        a(activity, productCode, productKey);
    }

    @SuppressLint({"HandlerLeak"})
    private void a(Activity activity, String productCode, String productKey) {
        this.g = activity;
        PluginManager.a().a(PluginNode.BEFORE_INIT, activity);
        try {
            Platform.getInstance().setIsLandScape(activity.getResources().getConfiguration().orientation == 2);
            AppConfig.getInstance().setProductCode(productCode);
            AppConfig.getInstance().setProductKey(productKey);
            AppConfig.getInstance().setSdkSubVersion(this.f.adtSdk().getSdkSubVersion());
            AppConfig.getInstance().setChannelSdkVersion(this.f.adtSdk().getChannelSdkVersion());
            if (this.i) {
                this.i = false;
            }
            Connect.getInstance().a();
            ExCollector.a();
            this.f.adtSdk().init(this.g);
        } catch (Exception ex) {
            Log.e(c, "=>init Exception = " + ex.getMessage());
            ExUtils.printThrowableInfo(ex);
            ExCollector.reportError(ex, ExNode.INIT);
        }
    }

    public boolean isSDKShowExitDialog() {
        return this.f.adtSdk().isShowExitDialog();
    }

    public void exit(Activity activity) {
        try {
            PluginManager.a().a(PluginNode.BEFORE_EXIT, activity);
            g.c().a();
            if (this.j) {
                this.j = false;
            }
            this.f.adtSdk().exit(activity);
        } catch (Exception ex) {
            Log.e(c, "exit Exception = " + ex.getMessage());
            ExUtils.printThrowableInfo(ex);
        }
    }

    public void onCreate(Activity activity) {
        this.f.adtActivity().onCreate(activity);
        PluginManager.a().a(PluginNode.ON_CREATE, activity);
    }

    public void onPause(Activity activity) {
        this.f.adtActivity().onPause(activity);
        PluginManager.a().a(PluginNode.ON_PAUSE, activity);
    }

    public void onResume(Activity activity) {
        this.f.adtActivity().onResume(activity);
        PluginManager.a().a(PluginNode.ON_RESUME, activity);
    }

    public void onStop(Activity activity) {
        if (this.l) {
            this.l = false;
        }
        if (Payment.getInstance().a && this.n) {
            this.n = false;
        }
        this.f.adtActivity().onStop(activity);
        PluginManager.a().a(PluginNode.ON_STOP, activity);
    }

    public void onRestart(Activity activity) {
        if (this.k) {
            this.k = false;
        }
        if (Payment.getInstance().a && this.m) {
            this.m = false;
        }
        Payment.getInstance().a = false;
        this.f.adtActivity().onRestart(activity);
        PluginManager.a().a(PluginNode.ON_RESTART, activity);
    }

    public void onStart(Activity activity) {
        this.g = activity;
        this.f.adtActivity().onStart(activity);
        PluginManager.a().a(PluginNode.ON_START, activity);
    }

    public void onDestroy(Activity activity) {
        this.f.adtActivity().onDestroy(activity);
        PluginManager.a().a(PluginNode.ON_DESTROY, activity);
    }

    public void registerGlobalReceiver(Context context) {
        if (context != null && e == null) {
            this.h = context;
            e = new a();
            IntentFilter filter = new IntentFilter();
            filter.addAction("android.net.conn.CONNECTIVITY_CHANGE");
            context.registerReceiver(e, filter);
        }
    }

    public void unregisterGlobalReceiver() {
        if (this.h != null && e != null) {
            try {
                this.h.unregisterReceiver(e);
                e = null;
            } catch (Exception e2) {
                e = null;
            }
        }
    }

    public void onActivityResult(Activity activity, int requestCode, int resultCode, Intent data) {
        this.f.adtActivity().onActivityResult(activity, requestCode, resultCode, data);
        PluginManager.a().a(PluginNode.ON_ACTIVITY_RESULT, activity);
    }

    public void onNewIntent(Intent intent) {
        this.f.adtActivity().onNewIntent(intent);
        PluginManager.a().a(PluginNode.ON_NEW_INTENT, "");
    }

    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] grantResults) {
        this.f.adtActivity().onRequestPermissionsResult(requestCode, permissions, grantResults);
    }

    public void onConfigurationChanged(Configuration newConfig) {
        this.f.adtActivity().onConfigurationChanged(newConfig);
    }

    public void onWindowFocusChanged(boolean hasFocus) {
        this.f.adtActivity().onWindowFocusChanged(hasFocus);
    }

    public ClassLoader getClassLoader() {
        return this.f.adtActivity().getClassLoader();
    }

    public Resources getResources() {
        return this.f.adtActivity().getResources();
    }

    public Activity getActivity() {
        return this.g;
    }

    public void startActivity(Intent intent) {
        this.f.adtActivity().startActivity(intent);
    }

    public void startActivityForResult(Intent intent, int requestCode) {
        this.f.adtActivity().startActivityForResult(intent, requestCode);
    }

    public void showPrivace(final Activity activity, final BaseCallBack callBack) {
        if (k.a(activity, "showPrivace").equals("")) {
            v privaceDialog = new v.a(activity).a("用户协议和隐私政策").a("同意", new DialogInterface.OnClickListener() { // from class: com.bantuxiaomi.Sdk.1
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialog, int which) {
                    dialog.dismiss();
                    k.a(activity, "showPrivace", "1");
                    callBack.onSuccess("");
                }
            }).b("不同意", new DialogInterface.OnClickListener() { // from class: com.bantuxiaomi.Sdk.2
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialog, int which) {
                    dialog.dismiss();
                    callBack.onFailed("");
                }
            }).a();
            privaceDialog.setCancelable(false);
            privaceDialog.show();
            return;
        }
        callBack.onSuccess("");
    }
}
