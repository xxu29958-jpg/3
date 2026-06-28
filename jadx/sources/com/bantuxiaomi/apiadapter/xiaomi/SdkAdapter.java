package com.bantuxiaomi.apiadapter.xiaomi;

import android.app.Activity;
import android.util.Log;
import com.alipay.sdk.m.x.d;
import com.bantuxiaomi.Platform;
import com.bantuxiaomi.apiadapter.ISdkAdapter;
import com.bantuxiaomi.ex.ExCollector;
import com.bantuxiaomi.ex.ExNode;
import com.bantuxiaomi.ex.ExUtils;
import com.bantuxiaomi.notifier.ExitNotifier;
import com.bantuxiaomi.notifier.InitNotifier;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.OnExitListner;
import java.io.PrintWriter;
import java.io.StringWriter;

/* JADX INFO: loaded from: classes.dex */
public class SdkAdapter implements ISdkAdapter {
    private static final String TAG = "channel.xiaomi";

    @Override // com.bantuxiaomi.apiadapter.ISdkAdapter
    public void checkUpdate(Activity activity) {
    }

    @Override // com.bantuxiaomi.apiadapter.ISdkAdapter
    public boolean isShowExitDialog() {
        return true;
    }

    @Override // com.bantuxiaomi.apiadapter.ISdkAdapter
    public void init(Activity activity) {
        try {
            Log.d("channel.xiaomi", "init and call UserAgreed1");
            MiCommplatform.getInstance().onUserAgreed(activity);
            initSuccessed();
        } catch (Exception e) {
            Log.e("channel.xiaomi", "init Exception");
            ExUtils.printThrowableInfo(e);
            ExCollector.reportError(e, ExNode.INIT);
            initFailed(e);
        }
    }

    @Override // com.bantuxiaomi.apiadapter.ISdkAdapter
    public void exit(Activity activity) {
        Log.d("channel.xiaomi", d.z);
        try {
            MiCommplatform.getInstance().miAppExit(activity, new OnExitListner() { // from class: com.bantuxiaomi.apiadapter.xiaomi.SdkAdapter.1
                @Override // com.xiaomi.gamecenter.sdk.OnExitListner
                public void onExit(int i) {
                    Log.d("channel.xiaomi", "onExit: " + i);
                    if (i == 10001) {
                        SdkAdapter.this.exitSuccessed();
                    } else {
                        SdkAdapter.this.exitFailed("");
                    }
                }
            });
        } catch (Exception e) {
            Log.e("channel.xiaomi", "exit Exception");
            ExUtils.printThrowableInfo(e);
            ExCollector.reportError(e, ExNode.EXIT);
        }
    }

    public static SdkAdapter getInstance() {
        return AdapterHolder.adapter;
    }

    private static class AdapterHolder {
        private static SdkAdapter adapter = new SdkAdapter();

        private AdapterHolder() {
        }
    }

    @Override // com.bantuxiaomi.apiadapter.ISdkAdapter
    public String getSdkSubVersion() {
        return "28";
    }

    @Override // com.bantuxiaomi.apiadapter.ISdkAdapter
    public String getChannelSdkVersion() {
        return "3.4.5";
    }

    public void initSuccessed() {
        Log.d("channel.xiaomi", "init successed");
        if (Platform.getInstance().getInitNotifier() != null) {
            Platform.getInstance().getInitNotifier().onSuccess();
        }
    }

    public void initFailed(Throwable th) {
        Log.e("channel.xiaomi", "init failed");
        printThrowableInfo(th);
        if (Platform.getInstance().getInitNotifier() != null) {
            Platform.getInstance().getInitNotifier().onFailed(th.getMessage(), "");
        }
    }

    public void initFailed(String str) {
        Log.e("channel.xiaomi", "init failed:" + str);
        if (Platform.getInstance().getInitNotifier() != null) {
            InitNotifier initNotifier = Platform.getInstance().getInitNotifier();
            if (str == null) {
                str = "";
            }
            initNotifier.onFailed(str, "");
        }
    }

    public void exitSuccessed() {
        Log.d("channel.xiaomi", "exit successed");
        if (Platform.getInstance().getExitNotifier() != null) {
            Platform.getInstance().getExitNotifier().onSuccess();
        }
    }

    public void exitFailed(Throwable th) {
        Log.e("channel.xiaomi", "exit failed");
        printThrowableInfo(th);
        if (Platform.getInstance().getExitNotifier() != null) {
            Platform.getInstance().getExitNotifier().onFailed(th.getMessage(), "");
        }
    }

    public void exitFailed(String str) {
        Log.e("channel.xiaomi", "exit failed :" + str);
        if (Platform.getInstance().getExitNotifier() != null) {
            ExitNotifier exitNotifier = Platform.getInstance().getExitNotifier();
            if (str == null) {
                str = "";
            }
            exitNotifier.onFailed(str, "");
        }
    }

    public static void printThrowableInfo(Throwable th) {
        Log.e("channel.xiaomi", "====printThrowableInfo begin====");
        StringWriter stringWriter = new StringWriter();
        th.printStackTrace(new PrintWriter(stringWriter));
        Log.e("channel.xiaomi", stringWriter.toString());
        Log.e("channel.xiaomi", "====printThrowableInfo end====");
    }
}
