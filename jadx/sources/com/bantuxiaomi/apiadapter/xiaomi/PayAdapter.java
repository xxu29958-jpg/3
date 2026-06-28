package com.bantuxiaomi.apiadapter.xiaomi;

import android.app.Activity;
import android.text.TextUtils;
import android.util.Log;
import com.bantuxiaomi.Platform;
import com.bantuxiaomi.apiadapter.IPayAdapter;
import com.bantuxiaomi.entity.GameRoleInfo;
import com.bantuxiaomi.entity.OrderInfo;
import com.bantuxiaomi.ex.ExCollector;
import com.bantuxiaomi.ex.ExNode;
import com.bantuxiaomi.ex.ExUtils;
import com.bantuxiaomi.notifier.PayNotifier;
import com.bantuxiaomi.utility.AppConfig;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.OnPayProcessListener;
import com.xiaomi.gamecenter.sdk.entry.MiBuyInfo;
import com.xiaomi.gamecenter.sdk.entry.MiReportOrder;
import com.xiaomi.onetrack.util.a;

/* JADX INFO: loaded from: classes.dex */
public class PayAdapter implements IPayAdapter {
    private final String TAG = ActivityAdapter.tag;
    private String orderID;
    private OrderInfo orderInfo;

    @Override // com.bantuxiaomi.apiadapter.IPayAdapter
    public void charge(Activity activity, OrderInfo orderInfo, GameRoleInfo gameRoleInfo) {
    }

    @Override // com.bantuxiaomi.apiadapter.IPayAdapter
    public String getPayParams() {
        return null;
    }

    @Override // com.bantuxiaomi.apiadapter.IPayAdapter
    public void pay(Activity activity, String str, String str2, final OrderInfo orderInfo, GameRoleInfo gameRoleInfo) {
        Log.d(ActivityAdapter.tag, "pay");
        if (orderInfo == null) {
            payFailed("支付失败,没有订单号");
            return;
        }
        this.orderID = str;
        this.orderInfo = orderInfo;
        try {
            MiBuyInfo miBuyInfo = new MiBuyInfo();
            miBuyInfo.setCpOrderId(getOrderId());
            String configValue = AppConfig.getInstance().getConfigValue("use_billing_point");
            Log.d(ActivityAdapter.tag, "pay: use_billing_point == " + configValue);
            if (a.i.equals(configValue)) {
                miBuyInfo.setProductCode(orderInfo.getGoodsID());
                miBuyInfo.setCount(orderInfo.getCount());
            } else {
                miBuyInfo.setCpUserInfo("");
                miBuyInfo.setAmount((int) orderInfo.getAmount());
            }
            Log.d(ActivityAdapter.tag, "pay gameBalcance = " + gameRoleInfo.getGameBalance());
            Log.d(ActivityAdapter.tag, "pay vipLevel = " + gameRoleInfo.getVipLevel());
            Log.d(ActivityAdapter.tag, "pay roleLevel = " + gameRoleInfo.getGameRoleLevel());
            Log.d(ActivityAdapter.tag, "pay partyName = " + gameRoleInfo.getPartyName());
            Log.d(ActivityAdapter.tag, "pay roleName = " + gameRoleInfo.getGameRoleName());
            Log.d(ActivityAdapter.tag, "pay roleId = " + gameRoleInfo.getGameRoleID());
            Log.d(ActivityAdapter.tag, "pay serverName = " + gameRoleInfo.getServerName());
            MiCommplatform.getInstance().miUniPay(activity, miBuyInfo, new OnPayProcessListener() { // from class: com.bantuxiaomi.apiadapter.xiaomi.PayAdapter.1
                @Override // com.xiaomi.gamecenter.sdk.OnPayProcessListener
                public void finishPayProcess(int i) {
                    if (i != -18006) {
                        if (i == 0) {
                            PayAdapter.this.paySuccessed();
                            return;
                        } else if (i == -18004) {
                            PayAdapter.this.payCanceled();
                            return;
                        } else if (i != -18003) {
                            PayAdapter.this.payFailed("pay failed, unkonw error");
                            return;
                        }
                    }
                    PayAdapter.this.payFailed(orderInfo.getCpOrderID());
                }
            });
        } catch (Exception e) {
            Log.e(ActivityAdapter.tag, "pay Exception");
            ExUtils.printThrowableInfo(e);
            ExCollector.reportError(e, ExNode.PAY);
            if (Platform.getInstance().getPayNotifier() != null) {
                Platform.getInstance().getPayNotifier().onFailed(orderInfo.getCpOrderID(), e.getMessage(), e.getStackTrace().toString());
            }
        }
    }

    public static PayAdapter getInstance() {
        return AdapterHolder.adapter;
    }

    private static class AdapterHolder {
        private static PayAdapter adapter = new PayAdapter();

        private AdapterHolder() {
        }
    }

    private void callMiReportOrder(boolean z) {
        MiReportOrder miReportOrder = new MiReportOrder();
        miReportOrder.setCpOrderId(getOrderId());
        miReportOrder.setDelivery(z);
        MiCommplatform.getInstance().miReportOrder(miReportOrder);
    }

    public String getOrderId() {
        return TextUtils.isEmpty(this.orderID) ? this.orderInfo.getCpOrderID() : this.orderID;
    }

    public void paySuccessed() {
        Log.d(ActivityAdapter.tag, "pay success");
        if (Platform.getInstance().getPayNotifier() != null) {
            Platform.getInstance().getPayNotifier().onSuccess(this.orderID, this.orderInfo.getCpOrderID(), this.orderInfo.getExtrasParams());
            callMiReportOrder(true);
        }
    }

    public void payFailed(Throwable th) {
        Log.e(ActivityAdapter.tag, "pay failed");
        SdkAdapter.printThrowableInfo(th);
        if (Platform.getInstance().getPayNotifier() != null) {
            Platform.getInstance().getPayNotifier().onFailed(this.orderInfo.getCpOrderID(), th.getMessage(), "");
            callMiReportOrder(false);
        }
    }

    public void payFailed(String str) {
        Log.e(ActivityAdapter.tag, "pay failed: " + str);
        if (Platform.getInstance().getPayNotifier() != null) {
            PayNotifier payNotifier = Platform.getInstance().getPayNotifier();
            String cpOrderID = this.orderInfo.getCpOrderID();
            if (str == null) {
                str = "";
            }
            payNotifier.onFailed(cpOrderID, str, "");
            callMiReportOrder(false);
        }
    }

    public void payCanceled() {
        Log.d(ActivityAdapter.tag, "pay canceled");
        if (Platform.getInstance().getPayNotifier() != null) {
            Platform.getInstance().getPayNotifier().onCancel(this.orderInfo.getCpOrderID());
            callMiReportOrder(false);
        }
    }
}
