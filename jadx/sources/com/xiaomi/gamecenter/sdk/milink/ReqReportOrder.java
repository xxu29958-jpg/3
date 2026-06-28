package com.xiaomi.gamecenter.sdk.milink;

import android.content.Context;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.entry.MiAppInfo;
import com.xiaomi.gamecenter.sdk.entry.MiReportOrder;
import com.xiaomi.gamecenter.sdk.hy.dj.utils.URLBase64;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.protocol.ReqBase;
import com.xiaomi.gamecenter.sdk.request.MiHttpUtils;
import com.xiaomi.gamecenter.sdk.request.QHttpRequest;
import com.xiaomi.gamecenter.sdk.request.QHttpResponse;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import com.xiaomi.gamecenter.sdk.utils.AESEncryption;
import java.net.URLEncoder;

/* JADX INFO: loaded from: classes3.dex */
public class ReqReportOrder extends ReqBase {
    private static final String a = Logger.DEF_TAG + ".ReqReportOrder";
    public static ChangeQuickRedirect changeQuickRedirect;

    private static String a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 983, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : DebugUtils.b() ? "http://staging.mis.g.mi.com/order-manager/orderSrv/notify/v1/cpDeliverGoods" : "https://mis.g.mi.com/order-manager/orderSrv/notify/v1/cpDeliverGoods";
    }

    public static void a(Context context, MiReportOrder miReportOrder, MiAppInfo miAppInfo) {
        if (PatchProxy.proxy(new Object[]{context, miReportOrder, miAppInfo}, null, changeQuickRedirect, true, 982, new Class[]{Context.class, MiReportOrder.class, MiAppInfo.class}, Void.TYPE).isSupported) {
            return;
        }
        StringBuilder sb = new StringBuilder();
        StringBuilder sb2 = new StringBuilder("cpOrderId=");
        sb.append(a());
        sb.append("?");
        sb2.append(miReportOrder.getCpOrderId());
        if (miAppInfo != null) {
            sb2.append("&devAppId=");
            sb2.append(miAppInfo.getAppId());
        }
        sb2.append("&isDelivery=");
        sb2.append(miReportOrder.isDelivery());
        if (!TextUtils.isEmpty(miReportOrder.getErrMsg())) {
            sb2.append("&errMsg=");
            sb2.append(miReportOrder.getErrMsg());
        }
        try {
            String strA = URLBase64.a(AESEncryption.a(sb2.toString(), com.xiaomi.gamecenter.sdk.hy.dj.utils.AESEncryption.a("38464B6C45486561724D415964687A61")));
            sb.append("p=");
            sb.append(URLEncoder.encode(strA, "UTF-8"));
        } catch (Exception unused) {
        }
        String string = sb.toString();
        String str = a;
        Logger.d(str, "Menu Info request=" + ((Object) sb));
        QHttpResponse qHttpResponseA = new MiHttpUtils().a(QHttpRequest.a(string, QHttpRequest.RequestMethod.GET, null, null, true), false);
        if (qHttpResponseA != null) {
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(qHttpResponseA.f() == 200 ? 10001 : 10002).eventType(OneTrackParams.OneTrackEventType.EVENT_PAY).build());
            Logger.d(str, "qHttpResponse code = " + qHttpResponseA.f());
        }
    }
}
