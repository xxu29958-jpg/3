package com.bantuxiaomi.notifier;

import android.app.Activity;
import android.text.TextUtils;
import android.util.Log;
import android.view.View;
import com.bantuxiaomi.Sdk;
import com.bantuxiaomi.User;
import com.bantuxiaomi.apiadapter.channel.check.AlertDialog;
import com.bantuxiaomi.apiadapter.channel.check.LimitAlertDialogLayout;
import com.bantuxiaomi.entity.UserInfo;
import com.bantuxiaomi.ex.ExUtils;
import com.bantuxiaomi.plugin.PluginManager;
import com.bantuxiaomi.plugin.PluginNode;
import com.bantuxiaomi.plugin.PluginStatus;
import com.bantuxiaomi.utility.AppConfig;
import com.bantuxiaomi.utility.j;
import com.bantuxiaomi.utility.k;

/* JADX INFO: compiled from: BaseLoginNotifier.java */
/* JADX INFO: loaded from: classes.dex */
public final class c implements LoginNotifier {
    private static final String a = "BaseLib.BLIN";
    private LoginNotifier b;

    public c(LoginNotifier loginNotifier) {
        this.b = null;
        this.b = loginNotifier;
    }

    @Override // com.bantuxiaomi.notifier.LoginNotifier
    public final void onSuccess(UserInfo userInfo) {
        Log.d(a, "=>BLIN onSuccess");
        User.getInstance().setUserInfo(userInfo);
        Activity activity = Sdk.getInstance().getActivity();
        PluginManager.a().a(PluginNode.AFTER_LOGIN, activity, PluginStatus.LOGIN_SUCCESS, userInfo);
        if (User.getInstance().a) {
            Sdk.getInstance().getActivity();
            User.getInstance().a = false;
        }
        if (this.b != null) {
            this.b.onSuccess(userInfo);
        }
        try {
            if (activity == null) {
                Log.e(a, "=>CLR but activity is null error");
            } else {
                j.a().a(new AnonymousClass1());
            }
        } catch (Exception e) {
            ExUtils.printThrowableInfo(e);
        }
    }

    private void a(Activity activity) {
        try {
            if (activity == null) {
                Log.e(a, "=>CLR but activity is null error");
            } else {
                j.a().a(new AnonymousClass1());
            }
        } catch (Exception e) {
            ExUtils.printThrowableInfo(e);
        }
    }

    /* JADX INFO: renamed from: com.bantuxiaomi.notifier.c$1, reason: invalid class name */
    /* JADX INFO: compiled from: BaseLoginNotifier.java */
    final class AnonymousClass1 implements Runnable {
        AnonymousClass1() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            String channelType = String.valueOf(AppConfig.getInstance().getChannelType());
            if (channelType == null || TextUtils.isEmpty(channelType) || com.bantuxiaomi.a.a.m == null || TextUtils.isEmpty(com.bantuxiaomi.a.a.m)) {
            }
        }
    }

    @Override // com.bantuxiaomi.notifier.LoginNotifier
    public final void onCancel() {
        Log.d(a, "=>BLIN onCancel");
        if (this.b != null) {
            this.b.onCancel();
        }
        PluginManager.a().a(PluginNode.AFTER_LOGIN, Sdk.getInstance().getActivity(), PluginStatus.LOGIN_CANCEL);
        if (User.getInstance().c) {
            Sdk.getInstance().getActivity();
            User.getInstance().c = false;
        }
    }

    @Override // com.bantuxiaomi.notifier.LoginNotifier
    public final void onFailed(final String message, String trace) {
        int index;
        Log.d(a, "=>BLIN onFailed message = " + message + ", trace = " + trace);
        Activity activity = Sdk.getInstance().getActivity();
        if (trace != null && !trace.equalsIgnoreCase(com.bantuxiaomi.a.a.i) && !TextUtils.isEmpty(trace) && (index = trace.indexOf("=")) != -1 && trace.substring(index + 1, trace.length()).equals(com.bantuxiaomi.a.a.j) && message != null && !message.equalsIgnoreCase(com.bantuxiaomi.a.a.i) && !TextUtils.isEmpty(message)) {
            activity.runOnUiThread(new Runnable() { // from class: com.bantuxiaomi.notifier.c.2
                @Override // java.lang.Runnable
                public final void run() {
                    LimitAlertDialogLayout limitAlertDialogLayout = new LimitAlertDialogLayout(Sdk.getInstance().getActivity());
                    limitAlertDialogLayout.setContent(k.c(message));
                    limitAlertDialogLayout.showBottomBtns();
                    limitAlertDialogLayout.getRightBtn().setOnClickListener(new View.OnClickListener() { // from class: com.bantuxiaomi.notifier.c.2.1
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View arg0) {
                            Sdk.getInstance().getActivity().finish();
                            System.exit(0);
                        }
                    });
                    limitAlertDialogLayout.getLeftBtn().setVisibility(8);
                    AlertDialog warnAlertDialog = new AlertDialog(limitAlertDialogLayout) { // from class: com.bantuxiaomi.notifier.c.2.2
                        @Override // com.bantuxiaomi.apiadapter.channel.check.AlertDialog
                        public final void onDismiss() {
                        }
                    };
                    warnAlertDialog.setCancelable(true);
                    warnAlertDialog.show();
                }
            });
            return;
        }
        if (this.b != null) {
            this.b.onFailed(message, trace);
        }
        PluginManager.a().a(PluginNode.AFTER_LOGIN, activity, PluginStatus.LOGIN_FAILED);
        if (User.getInstance().b) {
            Sdk.getInstance().getActivity();
            User.getInstance().b = false;
        }
    }
}
