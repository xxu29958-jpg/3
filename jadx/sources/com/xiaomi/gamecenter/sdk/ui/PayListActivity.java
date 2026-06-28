package com.xiaomi.gamecenter.sdk.ui;

import android.app.Activity;
import android.app.ProgressDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.AsyncTask;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.View;
import android.widget.AdapterView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener;
import com.xiaomi.gamecenter.sdk.adapter.PayAdapter;
import com.xiaomi.gamecenter.sdk.entry.CallModel;
import com.xiaomi.gamecenter.sdk.entry.MiBuyInfo;
import com.xiaomi.gamecenter.sdk.entry.PayType;
import com.xiaomi.gamecenter.sdk.entry.PaytypeModel;
import com.xiaomi.gamecenter.sdk.hy.dj.HyDJ;
import com.xiaomi.gamecenter.sdk.hy.dj.config.ResultCode;
import com.xiaomi.gamecenter.sdk.hy.dj.purchase.OrderPurchase;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.pay.ReportCode;
import com.xiaomi.gamecenter.sdk.protocol.MessageRequestCreateUnifiedOrder;
import com.xiaomi.gamecenter.sdk.protocol.ServiceToken;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import com.xiaomi.gamecenter.sdk.ui.notice.widget.NoticeDialog;
import com.xiaomi.gamecenter.sdk.utils.HyUtils;
import com.xiaomi.gamecenter.sdk.utils.ReporterUtils;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;
import com.xiaomi.gamecenter.sdk.verifyid.PayLimitNoticeDialog;
import com.xiaomi.gamecenter.sdk.verifyid.VerifyActionType;
import com.xiaomi.gamecenter.sdk.verifyid.VerifyID;
import cz.msebera.android.httpclient.HttpStatus;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class PayListActivity extends Activity implements AdapterView.OnItemClickListener {
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static final int s = 1;
    private ListView a;
    private PayAdapter b;
    private List<PaytypeModel> c;
    private MiBuyInfo d;
    private String e;
    private TextView f;
    private TextView g;
    private String h;
    private String i;
    private List<PaytypeModel> j = new ArrayList();
    private LinearLayout k;
    private ProgressDialog l;
    private String m;
    private String n;
    private String o;
    private String p;
    private long q;
    private a r;

    /* JADX INFO: renamed from: com.xiaomi.gamecenter.sdk.ui.PayListActivity$8, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass8 {
        static final /* synthetic */ int[] a;

        static {
            int[] iArr = new int[PayType.valuesCustom().length];
            a = iArr;
            try {
                iArr[PayType.ALIPAY.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                a[PayType.WXWAP.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    public class a extends AsyncTask<Integer, Integer, String> {
        public static ChangeQuickRedirect changeQuickRedirect;

        a() {
        }

        public String a(Integer... numArr) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{numArr}, this, changeQuickRedirect, false, 1278, new Class[]{Integer[].class}, String.class);
            if (patchProxyResultProxy.isSupported) {
                return (String) patchProxyResultProxy.result;
            }
            PayListActivity payListActivity = PayListActivity.this;
            return new MessageRequestCreateUnifiedOrder(payListActivity, payListActivity.h, PayListActivity.this.i, PayListActivity.this.d).a();
        }

        public void a(String str) {
            if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1277, new Class[]{String.class}, Void.TYPE).isSupported) {
                return;
            }
            super.onPostExecute(str);
            if (PayListActivity.this.l != null) {
                PayListActivity.this.l.dismiss();
            }
            if (TextUtils.isEmpty(str)) {
                PayListActivity.a(PayListActivity.this, ReportCode.F, "获取支付列表失败");
                return;
            }
            if (str.equals("5010")) {
                PayListActivity.a(PayListActivity.this, 606, "用户已购买");
                return;
            }
            try {
                if (!str.contains("errcode")) {
                    PayListActivity.b(PayListActivity.this, str);
                    return;
                }
                if (!str.contains("4010") && !str.contains("4011")) {
                    PayListActivity.a(PayListActivity.this, ReportCode.F, "获取支付列表失败");
                    return;
                }
                JSONObject jSONObject = new JSONObject(str);
                final String strOptString = jSONObject.optString("errcode");
                PayListActivity.a(PayListActivity.this, jSONObject.optString("errorMsg"), "4011".equals(strOptString), new PayLimitNoticeDialog.a() { // from class: com.xiaomi.gamecenter.sdk.ui.PayListActivity.a.1
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // com.xiaomi.gamecenter.sdk.verifyid.PayLimitNoticeDialog.a
                    public void a() {
                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1281, new Class[0], Void.TYPE).isSupported) {
                            return;
                        }
                        PayListActivity.a(PayListActivity.this, ReportCode.I, "取消支付");
                    }

                    @Override // com.xiaomi.gamecenter.sdk.verifyid.PayLimitNoticeDialog.a
                    public void b() {
                        if (!PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1282, new Class[0], Void.TYPE).isSupported && "4010".equals(strOptString)) {
                            PayListActivity.d(PayListActivity.this);
                        }
                    }
                });
            } catch (JSONException unused) {
                PayListActivity.a(PayListActivity.this, ReportCode.F, "获取支付列表失败");
            }
        }

        /* JADX WARN: Type inference failed for: r9v3, types: [java.lang.Object, java.lang.String] */
        @Override // android.os.AsyncTask
        public /* synthetic */ String doInBackground(Integer[] numArr) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{numArr}, this, changeQuickRedirect, false, 1280, new Class[]{Object[].class}, Object.class);
            if (!patchProxyResultProxy.isSupported) {
                return a(numArr);
            }
            ?? r9 = patchProxyResultProxy.result;
            return r9;
        }

        @Override // android.os.AsyncTask
        public /* synthetic */ void onPostExecute(String str) {
            if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1279, new Class[]{Object.class}, Void.TYPE).isSupported) {
                return;
            }
            a(str);
        }

        @Override // android.os.AsyncTask
        public void onPreExecute() {
            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1276, new Class[0], Void.TYPE).isSupported) {
                return;
            }
            super.onPreExecute();
            if (PayListActivity.this.isFinishing() || PayListActivity.this.l == null) {
                return;
            }
            PayListActivity.this.l.show();
        }
    }

    private void a() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1242, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        Logger.d(Logger.DEF_TAG, "开始创建预订单信息");
        a aVar = new a();
        this.r = aVar;
        aVar.execute(new Integer[0]);
    }

    private void a(int i, String str) {
        if (PatchProxy.proxy(new Object[]{new Integer(i), str}, this, changeQuickRedirect, false, 1247, new Class[]{Integer.TYPE, String.class}, Void.TYPE).isSupported) {
            return;
        }
        com.xiaomi.gamecenter.sdk.pay.b bVar = CallModel.get(this.q);
        if (i == 195 || i == 196) {
            a(i, str, bVar);
            return;
        }
        CallModel.remove(this.q);
        if (bVar != null) {
            bVar.a(i, str);
            finish();
            overridePendingTransition(0, 0);
        }
    }

    private void a(final int i, String str, final com.xiaomi.gamecenter.sdk.pay.b bVar) {
        if (PatchProxy.proxy(new Object[]{new Integer(i), str, bVar}, this, changeQuickRedirect, false, 1248, new Class[]{Integer.TYPE, String.class, com.xiaomi.gamecenter.sdk.pay.b.class}, Void.TYPE).isSupported) {
            return;
        }
        if (i != 195) {
            VerifyID.a(this, VerifyActionType.j, HttpStatus.SC_METHOD_NOT_ALLOWED, new OnRealNameVerifyProcessListener() { // from class: com.xiaomi.gamecenter.sdk.ui.PayListActivity.4
                public static ChangeQuickRedirect changeQuickRedirect;

                @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
                public void closeProgress() {
                }

                @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
                public void onFailure() {
                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1270, new Class[0], Void.TYPE).isSupported) {
                        return;
                    }
                    CallModel.remove(PayListActivity.this.q);
                    com.xiaomi.gamecenter.sdk.pay.b bVar2 = bVar;
                    if (bVar2 != null) {
                        bVar2.a(i, "支付失败");
                    }
                    PayListActivity.this.finish();
                    PayListActivity.this.overridePendingTransition(0, 0);
                }

                @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
                public void onSuccess() {
                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1269, new Class[0], Void.TYPE).isSupported) {
                        return;
                    }
                    CallModel.remove(PayListActivity.this.q);
                    com.xiaomi.gamecenter.sdk.pay.b bVar2 = bVar;
                    if (bVar2 != null) {
                        bVar2.a(i, "支付失败");
                    }
                    PayListActivity.this.finish();
                    PayListActivity.this.overridePendingTransition(0, 0);
                }
            });
            return;
        }
        if (!com.xiaomi.gamecenter.sdk.anti.ui.b.a().b()) {
            com.xiaomi.gamecenter.sdk.anti.ui.b.a().a(this);
        }
        String[] strArrSplit = str.split(com.alipay.sdk.m.s.a.n);
        if (strArrSplit.length < 2) {
            return;
        }
        String str2 = strArrSplit[0];
        try {
            JSONObject jSONObject = new JSONObject(strArrSplit[1]);
            String strOptString = jSONObject.optString("errorMsgExpand");
            int iOptInt = jSONObject.optInt("usedPercent");
            int iOptInt2 = jSONObject.optInt("age");
            Intent intent = new Intent(this, (Class<?>) MiPayAntiActivity.class);
            intent.putExtra("age", iOptInt2);
            intent.putExtra("errMsg", str2);
            intent.putExtra("errMsgExpand", strOptString);
            intent.putExtra("usedPercent", iOptInt);
            startActivityForResult(intent, 1);
        } catch (Exception unused) {
        }
    }

    static /* synthetic */ void a(PayListActivity payListActivity) {
        if (PatchProxy.proxy(new Object[]{payListActivity}, null, changeQuickRedirect, true, 1258, new Class[]{PayListActivity.class}, Void.TYPE).isSupported) {
            return;
        }
        payListActivity.a();
    }

    static /* synthetic */ void a(PayListActivity payListActivity, int i, String str) {
        if (PatchProxy.proxy(new Object[]{payListActivity, new Integer(i), str}, null, changeQuickRedirect, true, 1257, new Class[]{PayListActivity.class, Integer.TYPE, String.class}, Void.TYPE).isSupported) {
            return;
        }
        payListActivity.a(i, str);
    }

    static /* synthetic */ void a(PayListActivity payListActivity, String str) {
        if (PatchProxy.proxy(new Object[]{payListActivity, str}, null, changeQuickRedirect, true, 1259, new Class[]{PayListActivity.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        payListActivity.a(str);
    }

    static /* synthetic */ void a(PayListActivity payListActivity, String str, boolean z, PayLimitNoticeDialog.a aVar) {
        if (PatchProxy.proxy(new Object[]{payListActivity, str, new Byte(z ? (byte) 1 : (byte) 0), aVar}, null, changeQuickRedirect, true, 1262, new Class[]{PayListActivity.class, String.class, Boolean.TYPE, PayLimitNoticeDialog.a.class}, Void.TYPE).isSupported) {
            return;
        }
        payListActivity.a(str, z, aVar);
    }

    private void a(final String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1249, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        final com.xiaomi.gamecenter.sdk.pay.b bVar = CallModel.get(this.q);
        CallModel.remove(this.q);
        ServiceToken serviceTokenA = ServiceToken.a(this.h);
        if (serviceTokenA != null) {
            new VerifyID(this, this.h, VerifyActionType.d, serviceTokenA.d(), serviceTokenA.b(), String.valueOf(serviceTokenA.h())).a(new OnRealNameVerifyProcessListener() { // from class: com.xiaomi.gamecenter.sdk.ui.PayListActivity.5
                public static ChangeQuickRedirect changeQuickRedirect;

                @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
                public void closeProgress() {
                }

                @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
                public void onFailure() {
                    com.xiaomi.gamecenter.sdk.pay.b bVar2;
                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1271, new Class[0], Void.TYPE).isSupported || (bVar2 = bVar) == null) {
                        return;
                    }
                    bVar2.a(str);
                    PayListActivity.this.finish();
                    PayListActivity.this.overridePendingTransition(0, 0);
                }

                @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
                public void onSuccess() {
                    com.xiaomi.gamecenter.sdk.pay.b bVar2;
                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1272, new Class[0], Void.TYPE).isSupported || (bVar2 = bVar) == null) {
                        return;
                    }
                    bVar2.a(str);
                    PayListActivity.this.finish();
                    PayListActivity.this.overridePendingTransition(0, 0);
                }
            });
            return;
        }
        bVar.a(str);
        finish();
        overridePendingTransition(0, 0);
    }

    private void a(String str, boolean z, final PayLimitNoticeDialog.a aVar) {
        if (PatchProxy.proxy(new Object[]{str, new Byte(z ? (byte) 1 : (byte) 0), aVar}, this, changeQuickRedirect, false, 1251, new Class[]{String.class, Boolean.TYPE, PayLimitNoticeDialog.a.class}, Void.TYPE).isSupported) {
            return;
        }
        if (TextUtils.isEmpty(str)) {
            a(ReportCode.F, "获取支付列表失败");
            return;
        }
        PayLimitNoticeDialog payLimitNoticeDialog = new PayLimitNoticeDialog(this);
        payLimitNoticeDialog.a(z);
        payLimitNoticeDialog.setVerifyText(str);
        payLimitNoticeDialog.setListener(aVar);
        NoticeDialog noticeDialog = new NoticeDialog(this);
        noticeDialog.setCancelable(true);
        payLimitNoticeDialog.setDialog(noticeDialog);
        noticeDialog.show();
        noticeDialog.setContentView(payLimitNoticeDialog);
        noticeDialog.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: com.xiaomi.gamecenter.sdk.ui.PayListActivity.6
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.content.DialogInterface.OnKeyListener
            public boolean onKey(DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{dialogInterface, new Integer(i), keyEvent}, this, changeQuickRedirect, false, 1273, new Class[]{DialogInterface.class, Integer.TYPE, KeyEvent.class}, Boolean.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Boolean) patchProxyResultProxy.result).booleanValue();
                }
                if (i == 4) {
                    aVar.a();
                }
                return false;
            }
        });
    }

    private OrderPurchase b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1245, new Class[0], OrderPurchase.class);
        if (patchProxyResultProxy.isSupported) {
            return (OrderPurchase) patchProxyResultProxy.result;
        }
        OrderPurchase orderPurchase = new OrderPurchase();
        orderPurchase.a(this.m);
        orderPurchase.c(this.n);
        orderPurchase.b(this.o);
        return orderPurchase;
    }

    static /* synthetic */ void b(PayListActivity payListActivity, String str) {
        if (PatchProxy.proxy(new Object[]{payListActivity, str}, null, changeQuickRedirect, true, 1260, new Class[]{PayListActivity.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        payListActivity.b(str);
    }

    private void b(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1250, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        try {
            this.k.setVisibility(0);
            JSONObject jSONObject = new JSONObject(str);
            this.m = jSONObject.optString("orderId");
            int iOptInt = jSONObject.optInt("feeValue");
            this.o = iOptInt + "";
            MiBuyInfo miBuyInfo = this.d;
            this.n = (miBuyInfo == null || miBuyInfo.getMiBuyInfoVersion() <= 0 || TextUtils.isEmpty(this.d.getPurchaseName())) ? jSONObject.getString("displayName") : this.d.getPurchaseName().length() > 30 ? this.d.getPurchaseName().substring(0, 29) : this.d.getPurchaseName();
            this.p = jSONObject.optString("paymentList");
            this.g.setText(String.format(Locale.CHINA, "%.2f", Float.valueOf(iOptInt / 100.0f)) + "元");
            this.f.setText(this.n);
            JSONArray jSONArray = new JSONArray(this.p);
            if (jSONArray.length() > 0) {
                for (int i = 0; i < jSONArray.length(); i++) {
                    String strOptString = jSONArray.getJSONObject(i).optString("payment");
                    if ((d() || HyUtils.a(this)) && strOptString.contains("WXWAP")) {
                        PaytypeModel paytypeModel = new PaytypeModel();
                        paytypeModel.setLogo(ResourceUtils.c(this, "mio_mipay_payment_wx"));
                        paytypeModel.setName("微信支付");
                        paytypeModel.setPayType(PayType.WXWAP);
                        this.j.add(paytypeModel);
                    }
                    if (strOptString.contains("ALIPAY")) {
                        PaytypeModel paytypeModel2 = new PaytypeModel();
                        paytypeModel2.setLogo(ResourceUtils.c(this, "mio_mipay_payment_alipay"));
                        paytypeModel2.setName("支付宝");
                        paytypeModel2.setPayType(PayType.ALIPAY);
                        this.j.add(paytypeModel2);
                    }
                }
                this.b.a(this.j);
            }
            Logger.d(str);
        } catch (JSONException unused) {
            a(ReportCode.F, "获取支付列表失败");
        }
    }

    private void c() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1252, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        ServiceToken serviceTokenA = ServiceToken.a(this.h);
        new VerifyID(this, this.h, VerifyActionType.c, serviceTokenA.d(), serviceTokenA.b(), String.valueOf(serviceTokenA.h())).a(new OnRealNameVerifyProcessListener() { // from class: com.xiaomi.gamecenter.sdk.ui.PayListActivity.7
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
            public void closeProgress() {
            }

            @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
            public void onFailure() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1274, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                PayListActivity.this.finish();
                PayListActivity.this.overridePendingTransition(0, 0);
                PayListActivity.a(PayListActivity.this, -1001, "请重新发起订单");
            }

            @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
            public void onSuccess() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1275, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                PayListActivity.this.finish();
                PayListActivity.this.overridePendingTransition(0, 0);
                PayListActivity.a(PayListActivity.this, -1001, "请重新发起订单");
            }
        });
    }

    static /* synthetic */ void d(PayListActivity payListActivity) {
        if (PatchProxy.proxy(new Object[]{payListActivity}, null, changeQuickRedirect, true, 1261, new Class[]{PayListActivity.class}, Void.TYPE).isSupported) {
            return;
        }
        payListActivity.c();
    }

    private boolean d() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1255, new Class[0], Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        try {
            Class.forName("com.google.zxing.BarcodeFormat");
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    @Override // android.app.Activity
    public void onActivityResult(int i, int i2, Intent intent) {
        Object[] objArr = {new Integer(i), new Integer(i2), intent};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Integer.TYPE;
        if (PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 1256, new Class[]{cls, cls, Intent.class}, Void.TYPE).isSupported) {
            return;
        }
        super.onActivityResult(i, i2, intent);
        if (i == 1 && i2 == 0) {
            com.xiaomi.gamecenter.sdk.pay.b bVar = CallModel.get(this.q);
            CallModel.remove(this.q);
            if (bVar != null) {
                bVar.a(ResultCode.J, "支付失败");
            }
            finish();
            overridePendingTransition(0, 0);
        }
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1246, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(ReportCode.E).eventType(OneTrackParams.OneTrackEventType.EVENT_PAY).build());
        com.xiaomi.gamecenter.sdk.pay.b bVar = CallModel.get(this.q);
        CallModel.remove(this.q);
        if (bVar != null) {
            bVar.a(ReportCode.E, "取消支付");
            finish();
            overridePendingTransition(0, 0);
        }
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        if (PatchProxy.proxy(new Object[]{bundle}, this, changeQuickRedirect, false, 1241, new Class[]{Bundle.class}, Void.TYPE).isSupported) {
            return;
        }
        super.onCreate(bundle);
        if (bundle != null) {
            this.q = bundle.getLong("_callback");
        }
        setContentView(ResourceUtils.f(this, "mio_activity_paylist"));
        this.f = (TextView) findViewById(ResourceUtils.d(this, "tv_purchase_name"));
        this.g = (TextView) findViewById(ResourceUtils.d(this, "tv_price"));
        LinearLayout linearLayout = (LinearLayout) findViewById(ResourceUtils.d(this, "ll_container"));
        this.k = linearLayout;
        linearLayout.setVisibility(8);
        Bundle bundleExtra = getIntent().getBundleExtra("_bundle");
        if (bundleExtra == null) {
            Logger.d(Logger.DEF_TAG, "拉起收银台参数错误");
            a(-1010, "参数错误");
            return;
        }
        this.d = (MiBuyInfo) bundleExtra.getParcelable("_mibuyinfo");
        this.h = bundleExtra.getString("_appid");
        this.i = bundleExtra.getString("_appkey");
        this.q = bundleExtra.getLong("_callback");
        this.a = (ListView) findViewById(ResourceUtils.d(this, "lv_pay"));
        PayAdapter payAdapter = new PayAdapter(this);
        this.b = payAdapter;
        this.a.setAdapter((ListAdapter) payAdapter);
        this.a.setOnItemClickListener(this);
        ProgressDialog progressDialog = new ProgressDialog(this);
        this.l = progressDialog;
        progressDialog.setMessage("查询订单信息...");
        this.l.setCancelable(false);
        Logger.d(Logger.DEF_TAG, "拉起收银台成功");
        ServiceToken serviceTokenA = ServiceToken.a(this.h);
        if (serviceTokenA != null) {
            new VerifyID(this, this.h, "pay", serviceTokenA.d(), serviceTokenA.b(), String.valueOf(serviceTokenA.h())).a(new OnRealNameVerifyProcessListener() { // from class: com.xiaomi.gamecenter.sdk.ui.PayListActivity.1
                public static ChangeQuickRedirect changeQuickRedirect;

                @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
                public void closeProgress() {
                }

                @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
                public void onFailure() {
                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1263, new Class[0], Void.TYPE).isSupported) {
                        return;
                    }
                    PayListActivity.a(PayListActivity.this, -1001, "认证未通过");
                }

                @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
                public void onSuccess() {
                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1264, new Class[0], Void.TYPE).isSupported) {
                        return;
                    }
                    PayListActivity.a(PayListActivity.this);
                }
            });
        } else {
            a();
        }
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(ReportCode.G).eventType(OneTrackParams.OneTrackEventType.EVENT_PAY).build());
    }

    @Override // android.app.Activity
    public void onDestroy() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1243, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        a aVar = this.r;
        if (aVar != null) {
            aVar.cancel(true);
        }
        ProgressDialog progressDialog = this.l;
        if (progressDialog != null) {
            progressDialog.dismiss();
        }
        super.onDestroy();
        if (c.a(true, "pay")) {
            MiCommplatform.getInstance().setTouch(false);
            com.xiaomi.gamecenter.sdk.pay.b bVar = CallModel.get(this.q);
            if (bVar != null) {
                bVar.a(ReportCode.E, "取消支付");
            }
        }
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
        if (PatchProxy.proxy(new Object[]{adapterView, view, new Integer(i), new Long(j)}, this, changeQuickRedirect, false, 1244, new Class[]{AdapterView.class, View.class, Integer.TYPE, Long.TYPE}, Void.TYPE).isSupported || HyUtils.b()) {
            return;
        }
        ServiceToken serviceTokenA = ServiceToken.a();
        if (serviceTokenA == null) {
            a(-1, "ServiceToken is NULL");
            return;
        }
        PaytypeModel paytypeModel = (PaytypeModel) adapterView.getItemAtPosition(i);
        this.k.setVisibility(8);
        OrderPurchase orderPurchaseB = b();
        int i2 = AnonymousClass8.a[paytypeModel.getPayType().ordinal()];
        if (i2 == 1) {
            Logger.d(Logger.DEF_TAG, "用户选择ALI支付");
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(ReportCode.e).eventType(OneTrackParams.OneTrackEventType.EVENT_PAY).orderId(this.d.getCpOrderId()).fuid(serviceTokenA.d()).build());
            HyDJ.a().b(this, orderPurchaseB, new com.xiaomi.gamecenter.sdk.hy.dj.a() { // from class: com.xiaomi.gamecenter.sdk.ui.PayListActivity.2
                public static ChangeQuickRedirect changeQuickRedirect;

                @Override // com.xiaomi.gamecenter.sdk.hy.dj.a
                public void a(int i3, String str) {
                    OneTrackNumBean.Builder builder;
                    int i4;
                    if (PatchProxy.proxy(new Object[]{new Integer(i3), str}, this, changeQuickRedirect, false, 1265, new Class[]{Integer.TYPE, String.class}, Void.TYPE).isSupported) {
                        return;
                    }
                    if (i3 == 185) {
                        builder = new OneTrackNumBean.Builder();
                        i4 = ReportCode.u;
                    } else {
                        builder = new OneTrackNumBean.Builder();
                        i4 = ReportCode.t;
                    }
                    DataCollectFactory.trackNum(builder.num(i4).eventType(OneTrackParams.OneTrackEventType.EVENT_PAY).build());
                    PayListActivity.a(PayListActivity.this, i3, str);
                }

                @Override // com.xiaomi.gamecenter.sdk.hy.dj.a
                public void a(String str) {
                    if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1266, new Class[]{String.class}, Void.TYPE).isSupported) {
                        return;
                    }
                    DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(ReportCode.s).eventType(OneTrackParams.OneTrackEventType.EVENT_PAY).build());
                    PayListActivity.a(PayListActivity.this, str);
                }
            });
        } else {
            if (i2 != 2) {
                return;
            }
            Logger.d(Logger.DEF_TAG, "用户选择WX支付");
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(ReportCode.f).eventType(OneTrackParams.OneTrackEventType.EVENT_PAY).orderId(this.d.getCpOrderId()).fuid(serviceTokenA.d()).build());
            HyDJ.a().a(this, orderPurchaseB, new com.xiaomi.gamecenter.sdk.hy.dj.a() { // from class: com.xiaomi.gamecenter.sdk.ui.PayListActivity.3
                public static ChangeQuickRedirect changeQuickRedirect;

                @Override // com.xiaomi.gamecenter.sdk.hy.dj.a
                public void a(int i3, String str) {
                    OneTrackNumBean.Builder builder;
                    int i4;
                    if (PatchProxy.proxy(new Object[]{new Integer(i3), str}, this, changeQuickRedirect, false, 1267, new Class[]{Integer.TYPE, String.class}, Void.TYPE).isSupported) {
                        return;
                    }
                    if (i3 == 185) {
                        builder = new OneTrackNumBean.Builder();
                        i4 = ReportCode.r;
                    } else {
                        builder = new OneTrackNumBean.Builder();
                        i4 = ReportCode.q;
                    }
                    DataCollectFactory.trackNum(builder.num(i4).eventType(OneTrackParams.OneTrackEventType.EVENT_PAY).build());
                    PayListActivity.a(PayListActivity.this, i3, str);
                }

                @Override // com.xiaomi.gamecenter.sdk.hy.dj.a
                public void a(String str) {
                    if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1268, new Class[]{String.class}, Void.TYPE).isSupported) {
                        return;
                    }
                    DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(ReportCode.p).eventType(OneTrackParams.OneTrackEventType.EVENT_PAY).build());
                    PayListActivity.a(PayListActivity.this, str);
                }
            });
        }
    }

    @Override // android.app.Activity
    public void onRestoreInstanceState(Bundle bundle) {
        if (PatchProxy.proxy(new Object[]{bundle}, this, changeQuickRedirect, false, 1254, new Class[]{Bundle.class}, Void.TYPE).isSupported) {
            return;
        }
        super.onRestoreInstanceState(bundle);
        this.q = bundle.getLong("_callback");
        ReporterUtils.getInstance().report(ReportCode.H);
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(ReportCode.H).eventType(OneTrackParams.OneTrackEventType.EVENT_PAY).build());
    }

    @Override // android.app.Activity
    public void onSaveInstanceState(Bundle bundle) {
        if (PatchProxy.proxy(new Object[]{bundle}, this, changeQuickRedirect, false, 1253, new Class[]{Bundle.class}, Void.TYPE).isSupported) {
            return;
        }
        super.onSaveInstanceState(bundle);
        bundle.putLong("_callback", this.q);
    }
}
