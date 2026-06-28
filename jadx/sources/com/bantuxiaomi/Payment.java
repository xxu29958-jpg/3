package com.bantuxiaomi;

import android.app.Activity;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;
import android.widget.Toast;
import com.bantuxiaomi.apiadapter.IAdapterFactory;
import com.bantuxiaomi.apiadapter.channel.check.AlertDialog;
import com.bantuxiaomi.apiadapter.channel.check.LimitAlertDialogLayout;
import com.bantuxiaomi.entity.GameRoleInfo;
import com.bantuxiaomi.entity.OrderInfo;
import com.bantuxiaomi.entity.UserInfo;
import com.bantuxiaomi.ex.ExCollector;
import com.bantuxiaomi.ex.ExNode;
import com.bantuxiaomi.ex.ExUtils;
import com.bantuxiaomi.net.Connect;
import com.bantuxiaomi.notifier.PayNotifier;
import com.bantuxiaomi.plugin.PluginManager;
import com.bantuxiaomi.plugin.PluginNode;
import com.bantuxiaomi.utility.AppConfig;
import com.bantuxiaomi.utility.a;
import com.bantuxiaomi.utility.i;
import com.bantuxiaomi.utility.k;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import java.math.BigDecimal;
import java.text.DecimalFormat;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class Payment {
    private static final String e = "BaseLib.Payment";
    private static Payment f = null;
    private IAdapterFactory g;
    public boolean a = false;
    private boolean h = true;
    private boolean i = true;
    private boolean j = true;
    private boolean k = true;
    public boolean b = true;
    public boolean c = true;
    public boolean d = true;

    private Payment() {
        this.g = null;
        this.g = a.a();
    }

    public static Payment getInstance() {
        if (f == null) {
            f = new Payment();
        }
        return f;
    }

    public void pay(Activity activity, OrderInfo orderInfo, GameRoleInfo roleInfo) {
        UserInfo userInfo = User.getInstance().getUserInfo();
        if (userInfo == null) {
            if (Platform.getInstance().getPayNotifier() != null) {
                Platform.getInstance().getPayNotifier().onFailed(orderInfo.getCpOrderID(), "用户未登录", "");
            }
        } else {
            PluginManager.a().a(PluginNode.BEFORE_PAY, activity, orderInfo, roleInfo, userInfo);
            if (this.h) {
                this.h = false;
            }
            doPay(activity, orderInfo, roleInfo, userInfo);
        }
    }

    public void doPay(final Activity activity, final OrderInfo orderInfo, final GameRoleInfo roleInfo, final UserInfo userInfo) {
        double dDoubleValue;
        try {
            PayNotifier connectNotifier = new PayNotifier() { // from class: com.bantuxiaomi.Payment.1
                @Override // com.bantuxiaomi.notifier.PayNotifier
                public void onSuccess(String sdkOrderID, String cpOrderID, String extrasParams) {
                    Log.d(Payment.e, "qk pay success, call channel pay");
                    if (Payment.this.i) {
                        Payment.this.i = false;
                    }
                    PluginManager.a().a(PluginNode.BEFOER_CHANNEL_PAY, activity, userInfo, orderInfo, roleInfo, sdkOrderID, cpOrderID, extrasParams);
                    if (!userInfo.getIsQGPay().booleanValue()) {
                        Payment.this.a = true;
                        if (!AppConfig.getInstance().getConfigValue("trade_percent").isEmpty()) {
                            double newAmount = orderInfo.getAmount() * Double.valueOf(AppConfig.getInstance().getConfigValue("trade_percent")).doubleValue();
                            DecimalFormat df = (DecimalFormat) DecimalFormat.getInstance(Locale.CHINA);
                            df.applyPattern("#.000");
                            orderInfo.setAmount(Double.valueOf(df.format(newAmount)).doubleValue());
                            Log.e(com.bantuxiaomi.a.a.k, String.valueOf(newAmount) + "    " + Double.valueOf(AppConfig.getInstance().getConfigValue("trade_percent")) + "  " + orderInfo.getAmount());
                        }
                        Payment.this.g.adtPay().pay(activity, sdkOrderID, extrasParams, orderInfo, roleInfo);
                        return;
                    }
                    PluginManager.a().a(PluginNode.BEFOER_CHANNEL_PAY, activity, com.bantuxiaomi.plugin.a.b, orderInfo, roleInfo, userInfo, sdkOrderID, cpOrderID, extrasParams);
                }

                @Override // com.bantuxiaomi.notifier.PayNotifier
                public void onCancel(String cpOrderID) {
                    Log.d(Payment.e, "qk pay cancel");
                    if (Payment.this.k) {
                        Payment.this.k = false;
                    }
                    if (Platform.getInstance().getPayNotifier() != null) {
                        Platform.getInstance().getPayNotifier().onCancel(cpOrderID);
                    }
                }

                @Override // com.bantuxiaomi.notifier.PayNotifier
                public void onFailed(String cpOrderID, String message, String trace) {
                    Log.d(Payment.e, "qk pay failed");
                    if (Payment.this.j) {
                        Payment.this.j = false;
                    }
                    if (trace.equals("80001")) {
                        LimitAlertDialogLayout limitAlertDialogLayout = new LimitAlertDialogLayout(activity);
                        limitAlertDialogLayout.setContent(k.c(message));
                        AlertDialog warnAlertDialog = new AlertDialog(limitAlertDialogLayout) { // from class: com.bantuxiaomi.Payment.1.1
                            @Override // com.bantuxiaomi.apiadapter.channel.check.AlertDialog
                            public void onDismiss() {
                            }
                        };
                        warnAlertDialog.setCancelable(true);
                        warnAlertDialog.show();
                    } else if (trace.equals("80000")) {
                        Toast.makeText(activity, message, 1).show();
                    }
                    if (Platform.getInstance().getPayNotifier() != null) {
                        Platform.getInstance().getPayNotifier().onFailed(cpOrderID, message, trace);
                    }
                }
            };
            String payParams = this.g.adtPay().getPayParams();
            if (payParams == null || payParams.equalsIgnoreCase(com.bantuxiaomi.a.a.i)) {
                payParams = "";
            }
            if (orderInfo != null) {
                String strTrim = orderInfo.getGoodsID().trim();
                String str = new String(Base64.decode(AppConfig.getInstance().getConfigValue(Base64.encodeToString(strTrim.getBytes(), 2)), 2));
                if (TextUtils.isEmpty(str) || SDefine.p.equalsIgnoreCase(str)) {
                    str = strTrim;
                }
                orderInfo.setGoodsID(str);
                String goodsDesc = orderInfo.getGoodsDesc();
                String str2 = (orderInfo.getCount() == 1 ? "" : Integer.valueOf(orderInfo.getCount())) + orderInfo.getGoodsName();
                if (goodsDesc == null || goodsDesc.equalsIgnoreCase(com.bantuxiaomi.a.a.i) || TextUtils.isEmpty(goodsDesc)) {
                    goodsDesc = str2;
                }
                orderInfo.setGoodsDesc(goodsDesc);
                double amount = orderInfo.getAmount();
                int count = orderInfo.getCount();
                if (amount <= 0.0d || count <= 0) {
                    dDoubleValue = 1.0d;
                } else {
                    dDoubleValue = new BigDecimal(amount / ((double) count)).setScale(2, 4).doubleValue();
                    if (dDoubleValue < 1.0d) {
                        dDoubleValue = 1.0d;
                    }
                }
                orderInfo.setPrice(dDoubleValue);
            } else {
                Log.e("BaseLib.PUs", "=>checkOrderInfo, roleInfo null error");
            }
            i.a(roleInfo);
            Connect.getInstance().a(activity, userInfo.getUID(), userInfo.getPlatformUid(), userInfo.getUserName(), userInfo.getToken(), orderInfo, roleInfo, payParams, connectNotifier);
        } catch (Exception ex) {
            Log.e(e, "=>doPay Exception = " + ex.getMessage());
            ExUtils.printThrowableInfo(ex);
            ExCollector.reportError(ex, ExNode.PAY);
        }
    }
}
