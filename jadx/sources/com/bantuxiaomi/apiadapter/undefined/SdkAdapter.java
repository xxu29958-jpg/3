package com.bantuxiaomi.apiadapter.undefined;

import android.app.Activity;
import android.content.DialogInterface;
import android.util.Log;
import com.alipay.sdk.m.x.d;
import com.bantuxiaomi.Platform;
import com.bantuxiaomi.apiadapter.ISdkAdapter;
import com.bantuxiaomi.apiadapter.channel.check.g;
import com.bantuxiaomi.apiadapter.channel.check.n;
import com.bantuxiaomi.apiadapter.channel.check.z;

/* JADX INFO: loaded from: classes.dex */
public class SdkAdapter implements ISdkAdapter {
    private static boolean c = false;
    private final String a = "quicksdk apiadapter.undefined";
    private n b;

    @Override // com.bantuxiaomi.apiadapter.ISdkAdapter
    public void init(Activity activity) {
        Log.d("quicksdk apiadapter.undefined", "init");
        z.a(activity);
        g.o().g();
        if (Platform.getInstance().getInitNotifier() != null) {
            Platform.getInstance().getInitNotifier().onSuccess();
        }
    }

    @Override // com.bantuxiaomi.apiadapter.ISdkAdapter
    public void checkUpdate(Activity activity) {
        Log.d("quicksdk apiadapter.undefined", "checkUpdate");
    }

    @Override // com.bantuxiaomi.apiadapter.ISdkAdapter
    public void exit(Activity activity) {
        Log.d("quicksdk apiadapter.undefined", d.z);
        g.o().l();
        if (Platform.getInstance().isShowExitDialog()) {
            this.b = new n.a(activity).a("QuickSDK退出").b("模拟渠道退出框，通过悬浮框上的退出切换，可以设置渠道是否有退出框。当渠道有退出框时，应显示QuickSDK的退出框；当渠道没有退出框时，应显示游戏的退出框。").b("取消", new DialogInterface.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.undefined.SdkAdapter.1
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface arg0, int arg1) {
                    if (Platform.getInstance().getExitNotifier() != null) {
                        Platform.getInstance().getExitNotifier().onFailed("", "");
                    }
                }
            }).a("退出", new DialogInterface.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.undefined.SdkAdapter.2
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface arg0, int arg1) {
                    z.c();
                    if (Platform.getInstance().getExitNotifier() != null) {
                        Platform.getInstance().getExitNotifier().onSuccess();
                    }
                }
            }).a(new DialogInterface.OnCancelListener() { // from class: com.bantuxiaomi.apiadapter.undefined.SdkAdapter.3
                @Override // android.content.DialogInterface.OnCancelListener
                public final void onCancel(DialogInterface arg0) {
                    if (Platform.getInstance().getExitNotifier() != null) {
                        Platform.getInstance().getExitNotifier().onFailed("", "");
                    }
                }
            }).a();
            this.b.show();
        } else {
            z.c();
            if (Platform.getInstance().getExitNotifier() != null) {
                Platform.getInstance().getExitNotifier().onSuccess();
            }
        }
    }

    @Override // com.bantuxiaomi.apiadapter.ISdkAdapter
    public String getSdkSubVersion() {
        return "0.0.1";
    }

    @Override // com.bantuxiaomi.apiadapter.ISdkAdapter
    public String getChannelSdkVersion() {
        return "0.0.2";
    }

    @Override // com.bantuxiaomi.apiadapter.ISdkAdapter
    public boolean isShowExitDialog() {
        return c;
    }

    public static void setChannelHasExitDialog(boolean b) {
        c = b;
    }
}
