package com.bantuxiaomi.apiadapter.undefined;

import android.app.Activity;
import android.content.DialogInterface;
import android.util.Log;
import com.bantuxiaomi.Platform;
import com.bantuxiaomi.apiadapter.IPayAdapter;
import com.bantuxiaomi.apiadapter.channel.check.AlertDialog;
import com.bantuxiaomi.apiadapter.channel.check.ab;
import com.bantuxiaomi.apiadapter.channel.check.g;
import com.bantuxiaomi.apiadapter.channel.check.j;
import com.bantuxiaomi.apiadapter.channel.check.s;
import com.bantuxiaomi.apiadapter.channel.check.t;
import com.bantuxiaomi.entity.GameRoleInfo;
import com.bantuxiaomi.entity.OrderInfo;
import com.bantuxiaomi.utility.AppConfig;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class PayAdapter implements IPayAdapter {
    private j b;
    private t c;
    private Activity d;
    private String e;
    private OrderInfo f;
    private GameRoleInfo g;
    private final String a = "quicksdk apiadapter.undefined";
    private boolean h = true;

    @Override // com.bantuxiaomi.apiadapter.IPayAdapter
    public void pay(final Activity activity, String orderID, String channelOrderID, OrderInfo orderInfo, GameRoleInfo roleInfo) {
        Log.d("quicksdk apiadapter.undefined", "pay");
        g.o().a(orderID, orderInfo, roleInfo);
        this.b = new j(activity);
        this.d = activity;
        this.e = orderID;
        this.f = orderInfo;
        this.g = roleInfo;
        if (this.h) {
            this.h = false;
            List<String> problems = g.o().n();
            String isShowDialogStr = AppConfig.getInstance().getConfigValue("show_alert_dialog");
            boolean isShow = "false".equals(isShowDialogStr) ? false : true;
            if (!problems.isEmpty() && isShow) {
                ab warnAlertDialogLayout = new ab(activity);
                warnAlertDialogLayout.a(problems);
                new AlertDialog(warnAlertDialogLayout) { // from class: com.bantuxiaomi.apiadapter.undefined.PayAdapter.1
                    @Override // com.bantuxiaomi.apiadapter.channel.check.AlertDialog
                    public final void onDismiss() {
                        PayAdapter.this.showPayAlertDialog(activity);
                    }
                }.show();
                return;
            }
            showPayAlertDialog(activity);
            return;
        }
        showPayAlertDialog(activity);
    }

    public void showPayAlertDialog(Activity activity) {
        if (this.b.e()) {
            new AlertDialog(new s(activity)) { // from class: com.bantuxiaomi.apiadapter.undefined.PayAdapter.2
                @Override // com.bantuxiaomi.apiadapter.channel.check.AlertDialog
                public final void onDismiss() {
                    PayAdapter.this.showPayDialog();
                }
            }.show();
            this.b.d();
        } else {
            showPayDialog();
        }
    }

    public void showPayDialog() {
        this.c = new t.a(this.d).a("QuickSDK支付").a(this.f, this.g).b("失败", new DialogInterface.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.undefined.PayAdapter.3
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface arg0, int arg1) {
                if (Platform.getInstance().getPayNotifier() != null) {
                    Platform.getInstance().getPayNotifier().onFailed(PayAdapter.this.f.getCpOrderID(), "支付失败", "trace");
                }
            }
        }).a("成功", new DialogInterface.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.undefined.PayAdapter.4
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface arg0, int arg1) {
                if (Platform.getInstance().getPayNotifier() != null) {
                    Platform.getInstance().getPayNotifier().onSuccess(PayAdapter.this.e, PayAdapter.this.f.getCpOrderID(), PayAdapter.this.f.getExtrasParams());
                }
            }
        }).a(new DialogInterface.OnCancelListener() { // from class: com.bantuxiaomi.apiadapter.undefined.PayAdapter.5
            @Override // android.content.DialogInterface.OnCancelListener
            public final void onCancel(DialogInterface arg0) {
                if (Platform.getInstance().getPayNotifier() != null) {
                    Platform.getInstance().getPayNotifier().onCancel(PayAdapter.this.f.getCpOrderID());
                }
            }
        }).a();
        this.c.show();
    }

    @Override // com.bantuxiaomi.apiadapter.IPayAdapter
    public void charge(Activity activity, OrderInfo orderInfo, GameRoleInfo roleInfo) {
        Log.d("quicksdk apiadapter.undefined", "charge");
    }

    @Override // com.bantuxiaomi.apiadapter.IPayAdapter
    public String getPayParams() {
        return null;
    }
}
