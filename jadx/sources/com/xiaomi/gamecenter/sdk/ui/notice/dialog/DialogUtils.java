package com.xiaomi.gamecenter.sdk.ui.notice.dialog;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.TextView;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.MiErrorCode;
import com.xiaomi.gamecenter.sdk.OnLoginProcessListener;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.protocol.result.NoticeConfig;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.ui.notice.listener.a;
import com.xiaomi.gamecenter.sdk.ui.notice.listener.b;
import com.xiaomi.gamecenter.sdk.ui.notice.widget.NoticeDialog;
import com.xiaomi.gamecenter.sdk.ui.notice.widget.NoticeImageDialogView;
import com.xiaomi.gamecenter.sdk.ui.notice.widget.NoticeTextDialogView;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;

/* JADX INFO: loaded from: classes3.dex */
public class DialogUtils {
    private static final String a = "DialogUtils";
    private static AlertDialog b;
    public static ChangeQuickRedirect changeQuickRedirect;

    public static synchronized void a() {
        if (PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1657, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        AlertDialog alertDialog = b;
        if (alertDialog != null && alertDialog.isShowing()) {
            b.dismiss();
        }
    }

    public static void a(final Activity activity) {
        if (PatchProxy.proxy(new Object[]{activity}, null, changeQuickRedirect, true, 1658, new Class[]{Activity.class}, Void.TYPE).isSupported || activity == null || activity.isFinishing() || activity.isDestroyed()) {
            return;
        }
        activity.runOnUiThread(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.notice.dialog.DialogUtils$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                DialogUtils.b(activity);
            }
        });
    }

    public static void a(final Activity activity, final OnLoginProcessListener onLoginProcessListener) {
        if (PatchProxy.proxy(new Object[]{activity, onLoginProcessListener}, null, changeQuickRedirect, true, 1659, new Class[]{Activity.class, OnLoginProcessListener.class}, Void.TYPE).isSupported || activity == null || activity.isFinishing() || activity.isDestroyed() || onLoginProcessListener == null) {
            return;
        }
        activity.runOnUiThread(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.notice.dialog.DialogUtils$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                DialogUtils.b(activity, onLoginProcessListener);
            }
        });
    }

    private static void a(AlertDialog alertDialog) {
        if (PatchProxy.proxy(new Object[]{alertDialog}, null, changeQuickRedirect, true, 1651, new Class[]{AlertDialog.class}, Void.TYPE).isSupported || alertDialog == null) {
            return;
        }
        Window window = alertDialog.getWindow();
        window.setDimAmount(0.8f);
        window.getDecorView().setPadding(0, 0, 0, 0);
        window.getDecorView().setBackgroundColor(0);
        window.setGravity(17);
        WindowManager.LayoutParams attributes = window.getAttributes();
        attributes.width = -1;
        window.setAttributes(attributes);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(AlertDialog alertDialog, View view) {
        if (PatchProxy.proxy(new Object[]{alertDialog, view}, null, changeQuickRedirect, true, 1664, new Class[]{AlertDialog.class, View.class}, Void.TYPE).isSupported) {
            return;
        }
        MiCommplatform.finishLoginProcess(MiErrorCode.MI_XIAOMI_ERROR_NETWORK_ERROR, null);
        if (alertDialog.isShowing()) {
            alertDialog.dismiss();
        }
    }

    public static void a(Context context, NoticeConfig noticeConfig, b bVar, a aVar) {
        if (PatchProxy.proxy(new Object[]{context, noticeConfig, bVar, aVar}, null, changeQuickRedirect, true, 1653, new Class[]{Context.class, NoticeConfig.class, b.class, a.class}, Void.TYPE).isSupported) {
            return;
        }
        Logger.d(a, "showNoticeDialog : " + noticeConfig);
        if (noticeConfig == null) {
            return;
        }
        int iB = noticeConfig.b();
        if (iB == 0) {
            b(context, noticeConfig, bVar, aVar);
        } else if (iB == 2) {
            c(context, noticeConfig, bVar, aVar);
        } else if (iB == 1) {
            d(context, noticeConfig, bVar, aVar);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(OnLoginProcessListener onLoginProcessListener, AlertDialog alertDialog, View view) {
        if (PatchProxy.proxy(new Object[]{onLoginProcessListener, alertDialog, view}, null, changeQuickRedirect, true, 1661, new Class[]{OnLoginProcessListener.class, AlertDialog.class, View.class}, Void.TYPE).isSupported) {
            return;
        }
        onLoginProcessListener.finishLoginProcess(-102, null);
        if (alertDialog.isShowing()) {
            alertDialog.dismiss();
        }
    }

    private static boolean a(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1650, new Class[]{Context.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        Logger.d(a, "checkContext " + context);
        if (context == null) {
            return false;
        }
        if (context instanceof Activity) {
            StringBuilder sb = new StringBuilder("isFinishing ");
            Activity activity = (Activity) context;
            sb.append(activity.isFinishing());
            Logger.d(a, sb.toString());
            if (activity.isFinishing()) {
                return false;
            }
            Logger.d(a, "isDestroyed " + activity.isDestroyed());
            if (activity.isDestroyed()) {
                return false;
            }
        }
        return true;
    }

    public static boolean a(NoticeConfig noticeConfig) {
        return noticeConfig != null;
    }

    public static int b(NoticeConfig noticeConfig) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{noticeConfig}, null, changeQuickRedirect, true, 1652, new Class[]{NoticeConfig.class}, Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        if (noticeConfig != null) {
            return noticeConfig.b();
        }
        return -1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void b(Activity activity) {
        if (PatchProxy.proxy(new Object[]{activity}, null, changeQuickRedirect, true, 1663, new Class[]{Activity.class}, Void.TYPE).isSupported) {
            return;
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(activity);
        View viewInflate = LayoutInflater.from(activity).inflate(ResourceUtils.f(activity, "mio_dialog_login_error"), (ViewGroup) null);
        if (viewInflate == null) {
            MiCommplatform.finishLoginProcess(-102, null);
            return;
        }
        Button button = (Button) viewInflate.findViewById(ResourceUtils.d(activity, "btn_close"));
        Button button2 = (Button) viewInflate.findViewById(ResourceUtils.d(activity, "btn"));
        TextView textView = (TextView) viewInflate.findViewById(ResourceUtils.d(activity, "tv_title"));
        TextView textView2 = (TextView) viewInflate.findViewById(ResourceUtils.d(activity, "tv_info"));
        if (textView != null) {
            textView.setText("登录异常");
        }
        if (textView2 != null) {
            textView2.setText("没有网络，请检查网络设置");
        }
        if (button2 != null) {
            button2.setText("确认");
        }
        final AlertDialog alertDialogCreate = builder.create();
        alertDialogCreate.show();
        alertDialogCreate.getWindow().setContentView(viewInflate);
        alertDialogCreate.getWindow().setGravity(17);
        alertDialogCreate.setCancelable(false);
        alertDialogCreate.setCanceledOnTouchOutside(false);
        if (button2 != null) {
            button2.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.notice.dialog.DialogUtils$$ExternalSyntheticLambda3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    DialogUtils.b(alertDialogCreate, view);
                }
            });
        }
        if (button != null) {
            button.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.notice.dialog.DialogUtils$$ExternalSyntheticLambda4
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    DialogUtils.a(alertDialogCreate, view);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void b(Activity activity, final OnLoginProcessListener onLoginProcessListener) {
        if (PatchProxy.proxy(new Object[]{activity, onLoginProcessListener}, null, changeQuickRedirect, true, 1660, new Class[]{Activity.class, OnLoginProcessListener.class}, Void.TYPE).isSupported) {
            return;
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(activity);
        View viewInflate = LayoutInflater.from(activity).inflate(ResourceUtils.f(activity, "mio_dialog_login_error"), (ViewGroup) null);
        if (viewInflate == null) {
            onLoginProcessListener.finishLoginProcess(-102, null);
            return;
        }
        Button button = (Button) viewInflate.findViewById(ResourceUtils.d(activity, "btn_close"));
        Button button2 = (Button) viewInflate.findViewById(ResourceUtils.d(activity, "btn"));
        TextView textView = (TextView) viewInflate.findViewById(ResourceUtils.d(activity, "tv_title"));
        TextView textView2 = (TextView) viewInflate.findViewById(ResourceUtils.d(activity, "tv_info"));
        if (textView == null || textView2 == null || button2 == null || button == null) {
            onLoginProcessListener.finishLoginProcess(-102, null);
            return;
        }
        textView.setText("框架异常");
        textView2.setText("当前运行框架存在异常，无法获取游戏运行状态，请联系开发者！");
        button2.setText("确认");
        final AlertDialog alertDialogCreate = builder.create();
        alertDialogCreate.show();
        alertDialogCreate.getWindow().setContentView(viewInflate);
        alertDialogCreate.getWindow().setGravity(17);
        alertDialogCreate.setCancelable(false);
        alertDialogCreate.setCanceledOnTouchOutside(false);
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.notice.dialog.DialogUtils$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                DialogUtils.b(onLoginProcessListener, alertDialogCreate, view);
            }
        });
        button.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.notice.dialog.DialogUtils$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                DialogUtils.a(onLoginProcessListener, alertDialogCreate, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void b(AlertDialog alertDialog, View view) {
        if (PatchProxy.proxy(new Object[]{alertDialog, view}, null, changeQuickRedirect, true, 1665, new Class[]{AlertDialog.class, View.class}, Void.TYPE).isSupported) {
            return;
        }
        MiCommplatform.finishLoginProcess(MiErrorCode.MI_XIAOMI_ERROR_NETWORK_ERROR, null);
        if (alertDialog.isShowing()) {
            alertDialog.dismiss();
        }
    }

    private static void b(Context context, NoticeConfig noticeConfig, b bVar, a aVar) {
        if (!PatchProxy.proxy(new Object[]{context, noticeConfig, bVar, aVar}, null, changeQuickRedirect, true, 1654, new Class[]{Context.class, NoticeConfig.class, b.class, a.class}, Void.TYPE).isSupported && a(context)) {
            Logger.d(a, "showNoticeTextDialog");
            NoticeTextDialogView noticeTextDialogView = new NoticeTextDialogView(context);
            noticeTextDialogView.setOnNoticeReportListener(bVar);
            noticeTextDialogView.a(noticeConfig);
            NoticeDialog noticeDialog = new NoticeDialog(context);
            noticeTextDialogView.setDialog(noticeDialog);
            noticeTextDialogView.setOnCloseListener(aVar);
            noticeDialog.setCancelable(false);
            noticeDialog.show();
            noticeDialog.setContentView(noticeTextDialogView);
            a(noticeDialog);
            b = noticeDialog;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void b(OnLoginProcessListener onLoginProcessListener, AlertDialog alertDialog, View view) {
        if (PatchProxy.proxy(new Object[]{onLoginProcessListener, alertDialog, view}, null, changeQuickRedirect, true, 1662, new Class[]{OnLoginProcessListener.class, AlertDialog.class, View.class}, Void.TYPE).isSupported) {
            return;
        }
        onLoginProcessListener.finishLoginProcess(-102, null);
        if (alertDialog.isShowing()) {
            alertDialog.dismiss();
        }
    }

    private static void c(Context context, NoticeConfig noticeConfig, b bVar, a aVar) {
        if (!PatchProxy.proxy(new Object[]{context, noticeConfig, bVar, aVar}, null, changeQuickRedirect, true, 1655, new Class[]{Context.class, NoticeConfig.class, b.class, a.class}, Void.TYPE).isSupported && a(context)) {
            Logger.d(a, "showNoticeSchemeDialog");
            NoticeTextDialogView noticeTextDialogView = new NoticeTextDialogView(context);
            noticeTextDialogView.setOnNoticeReportListener(bVar);
            noticeTextDialogView.a(noticeConfig);
            NoticeDialog noticeDialog = new NoticeDialog(context);
            noticeTextDialogView.setDialog(noticeDialog);
            noticeTextDialogView.setOnCloseListener(aVar);
            noticeDialog.setCancelable(false);
            noticeDialog.show();
            noticeDialog.setContentView(noticeTextDialogView);
            a(noticeDialog);
            b = noticeDialog;
        }
    }

    private static void d(Context context, NoticeConfig noticeConfig, b bVar, a aVar) {
        if (!PatchProxy.proxy(new Object[]{context, noticeConfig, bVar, aVar}, null, changeQuickRedirect, true, 1656, new Class[]{Context.class, NoticeConfig.class, b.class, a.class}, Void.TYPE).isSupported && a(context)) {
            Logger.d(a, "showNoticeImageDialog");
            NoticeImageDialogView noticeImageDialogView = new NoticeImageDialogView(context);
            noticeImageDialogView.setOnNoticeReportListener(bVar);
            noticeImageDialogView.a(noticeConfig);
            NoticeDialog noticeDialog = new NoticeDialog(context);
            noticeImageDialogView.setNoticeDialog(noticeDialog);
            noticeImageDialogView.setOnCloseListener(aVar);
            noticeDialog.setCancelable(false);
            noticeDialog.show();
            noticeDialog.setContentView(noticeImageDialogView);
            b = noticeDialog;
        }
    }
}
