package com.alipay.sdk.app;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.os.Bundle;
import android.os.SystemClock;
import android.text.TextUtils;
import com.alipay.sdk.app.PayResultActivity;
import com.alipay.sdk.m.m.a;
import com.alipay.sdk.m.q.f;
import com.alipay.sdk.m.s.a;
import com.alipay.sdk.m.u.e;
import com.alipay.sdk.m.u.h;
import com.alipay.sdk.m.u.i;
import com.alipay.sdk.m.u.l;
import com.alipay.sdk.m.u.n;
import com.alipay.sdk.util.H5PayResultModel;
import com.xiaomi.gamecenter.sdk.utils.RSASignature;
import com.xiaomi.onetrack.a.a;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class PayTask {
    public static final Object h = h.class;
    public static long i;
    public Activity a;
    public com.alipay.sdk.m.x.a b;
    public final String c = "wappaygw.alipay.com/service/rest.htm";
    public final String d = "mclient.alipay.com/service/rest.htm";
    public final String e = "mclient.alipay.com/home/exterfaceAssign.htm";
    public final String f = "mclient.alipay.com/cashier/mobilepay.htm";
    public Map<String, c> g = new HashMap();

    public class a implements Runnable {
        public final /* synthetic */ String a;
        public final /* synthetic */ boolean b;
        public final /* synthetic */ H5PayCallback c;

        public a(String str, boolean z, H5PayCallback h5PayCallback) {
            this.a = str;
            this.b = z;
            this.c = h5PayCallback;
        }

        @Override // java.lang.Runnable
        public void run() {
            H5PayResultModel h5PayResultModelH5Pay = PayTask.this.h5Pay(new com.alipay.sdk.m.s.a(PayTask.this.a, this.a, "payInterceptorWithUrl"), this.a, this.b);
            e.d(com.alipay.sdk.m.l.a.A, "inc finished: " + h5PayResultModelH5Pay.getResultCode());
            this.c.onPayResult(h5PayResultModelH5Pay);
        }
    }

    public class b implements h.f {
        public b() {
        }

        @Override // com.alipay.sdk.m.u.h.f
        public void a() {
            PayTask.this.dismissLoading();
        }

        @Override // com.alipay.sdk.m.u.h.f
        public void b() {
        }
    }

    public class c {
        public String a;
        public String b;
        public String c;
        public String d;

        public c() {
            this.a = "";
            this.b = "";
            this.c = "";
            this.d = "";
        }

        public String a() {
            return this.c;
        }

        public String b() {
            return this.a;
        }

        public String c() {
            return this.b;
        }

        public String d() {
            return this.d;
        }

        public void a(String str) {
            this.c = str;
        }

        public void b(String str) {
            this.a = str;
        }

        public void c(String str) {
            this.b = str;
        }

        public void d(String str) {
            this.d = str;
        }

        public /* synthetic */ c(PayTask payTask, a aVar) {
            this();
        }
    }

    public PayTask(Activity activity) {
        this.a = activity;
        com.alipay.sdk.m.s.b.d().a(this.a);
        this.b = new com.alipay.sdk.m.x.a(activity, com.alipay.sdk.m.x.a.j);
    }

    public static synchronized boolean fetchSdkConfig(Context context) {
        try {
            com.alipay.sdk.m.s.b.d().a(context);
            long jElapsedRealtime = SystemClock.elapsedRealtime() / 1000;
            if (jElapsedRealtime - i < com.alipay.sdk.m.m.a.z().d()) {
                return false;
            }
            i = jElapsedRealtime;
            com.alipay.sdk.m.m.a.z().a(com.alipay.sdk.m.s.a.h(), context.getApplicationContext(), false, 4);
            return true;
        } catch (Exception e) {
            e.a(e);
            return false;
        }
    }

    public void dismissLoading() {
        com.alipay.sdk.m.x.a aVar = this.b;
        if (aVar != null) {
            aVar.a();
            this.b = null;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x0029 A[Catch: all -> 0x03b6, TRY_ENTER, TRY_LEAVE, TryCatch #3 {all -> 0x03b6, blocks: (B:4:0x0009, B:6:0x000f, B:18:0x0070, B:27:0x00c7, B:44:0x0125, B:46:0x0136, B:48:0x0144, B:50:0x014f, B:55:0x0162, B:58:0x0172, B:71:0x01bf, B:73:0x01d5, B:64:0x019b, B:31:0x00d7, B:35:0x00e7, B:22:0x0080, B:13:0x0029), top: B:141:0x0009 }] */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 2 */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 3 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public synchronized java.lang.String fetchOrderInfoFromH5PayUrl(java.lang.String r15) {
        /*
            Method dump skipped, instruction units count: 964
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alipay.sdk.app.PayTask.fetchOrderInfoFromH5PayUrl(java.lang.String):java.lang.String");
    }

    public synchronized String fetchTradeToken() {
        return i.a(new com.alipay.sdk.m.s.a(this.a, "", "fetchTradeToken"), this.a.getApplicationContext());
    }

    public String getVersion() {
        return "15.8.17";
    }

    public synchronized H5PayResultModel h5Pay(com.alipay.sdk.m.s.a aVar, String str, boolean z) {
        H5PayResultModel h5PayResultModel;
        h5PayResultModel = new H5PayResultModel();
        try {
            String[] strArrSplit = a(aVar, str, z).split(";");
            HashMap map = new HashMap();
            for (String str2 : strArrSplit) {
                int iIndexOf = str2.indexOf("={");
                if (iIndexOf >= 0) {
                    String strSubstring = str2.substring(0, iIndexOf);
                    map.put(strSubstring, a(str2, strSubstring));
                }
            }
            if (map.containsKey(l.a)) {
                h5PayResultModel.setResultCode(map.get(l.a));
            }
            h5PayResultModel.setReturnUrl(a(str, map));
            if (TextUtils.isEmpty(h5PayResultModel.getReturnUrl())) {
                com.alipay.sdk.m.k.a.b(aVar, com.alipay.sdk.m.k.b.l, com.alipay.sdk.m.k.b.n0, "");
            }
        } catch (Throwable th) {
            com.alipay.sdk.m.k.a.a(aVar, com.alipay.sdk.m.k.b.l, com.alipay.sdk.m.k.b.o0, th);
            e.a(th);
        }
        return h5PayResultModel;
    }

    public synchronized String pay(String str, boolean z) {
        if (com.alipay.sdk.m.u.b.a()) {
            return com.alipay.sdk.m.j.b.b();
        }
        return a(new com.alipay.sdk.m.s.a(this.a, str, "pay"), str, z);
    }

    public synchronized boolean payInterceptorWithUrl(String str, boolean z, H5PayCallback h5PayCallback) {
        String strFetchOrderInfoFromH5PayUrl;
        strFetchOrderInfoFromH5PayUrl = fetchOrderInfoFromH5PayUrl(str);
        if (!TextUtils.isEmpty(strFetchOrderInfoFromH5PayUrl)) {
            e.d(com.alipay.sdk.m.l.a.A, "intercepted: " + strFetchOrderInfoFromH5PayUrl);
            new Thread(new a(strFetchOrderInfoFromH5PayUrl, z, h5PayCallback)).start();
        }
        return !TextUtils.isEmpty(strFetchOrderInfoFromH5PayUrl);
    }

    public synchronized Map<String, String> payV2(String str, boolean z) {
        String strA;
        com.alipay.sdk.m.s.a aVar;
        if (com.alipay.sdk.m.u.b.a()) {
            strA = com.alipay.sdk.m.j.b.b();
            aVar = null;
        } else {
            com.alipay.sdk.m.s.a aVar2 = new com.alipay.sdk.m.s.a(this.a, str, "payV2");
            strA = a(aVar2, str, z);
            aVar = aVar2;
        }
        return l.a(aVar, strA);
    }

    public void showLoading() {
        com.alipay.sdk.m.x.a aVar = this.b;
        if (aVar != null) {
            aVar.d();
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:12:0x004f A[Catch: all -> 0x01ea, TryCatch #2 {, blocks: (B:5:0x000f, B:6:0x0012, B:8:0x001b, B:10:0x002f, B:11:0x0033, B:13:0x0054, B:15:0x005c, B:16:0x005f, B:18:0x0063, B:20:0x006b, B:21:0x0078, B:23:0x0080, B:29:0x00be, B:37:0x0164, B:36:0x0157, B:34:0x010f, B:41:0x0186, B:43:0x01ce, B:44:0x01db, B:45:0x01e9, B:12:0x004f, B:33:0x0108, B:26:0x0091, B:28:0x00a6), top: B:53:0x000f, inners: #0, #1 }] */
    /* JADX WARN: Removed duplicated region for block: B:15:0x005c A[Catch: all -> 0x01ea, TryCatch #2 {, blocks: (B:5:0x000f, B:6:0x0012, B:8:0x001b, B:10:0x002f, B:11:0x0033, B:13:0x0054, B:15:0x005c, B:16:0x005f, B:18:0x0063, B:20:0x006b, B:21:0x0078, B:23:0x0080, B:29:0x00be, B:37:0x0164, B:36:0x0157, B:34:0x010f, B:41:0x0186, B:43:0x01ce, B:44:0x01db, B:45:0x01e9, B:12:0x004f, B:33:0x0108, B:26:0x0091, B:28:0x00a6), top: B:53:0x000f, inners: #0, #1 }] */
    /* JADX WARN: Removed duplicated region for block: B:18:0x0063 A[Catch: all -> 0x01ea, TryCatch #2 {, blocks: (B:5:0x000f, B:6:0x0012, B:8:0x001b, B:10:0x002f, B:11:0x0033, B:13:0x0054, B:15:0x005c, B:16:0x005f, B:18:0x0063, B:20:0x006b, B:21:0x0078, B:23:0x0080, B:29:0x00be, B:37:0x0164, B:36:0x0157, B:34:0x010f, B:41:0x0186, B:43:0x01ce, B:44:0x01db, B:45:0x01e9, B:12:0x004f, B:33:0x0108, B:26:0x0091, B:28:0x00a6), top: B:53:0x000f, inners: #0, #1 }] */
    /* JADX WARN: Removed duplicated region for block: B:36:0x0157 A[Catch: all -> 0x01ea, PHI: r13
  0x0157: PHI (r13v18 java.lang.String) = (r13v17 java.lang.String), (r13v20 java.lang.String) binds: [B:35:0x0155, B:30:0x0104] A[DONT_GENERATE, DONT_INLINE], TryCatch #2 {, blocks: (B:5:0x000f, B:6:0x0012, B:8:0x001b, B:10:0x002f, B:11:0x0033, B:13:0x0054, B:15:0x005c, B:16:0x005f, B:18:0x0063, B:20:0x006b, B:21:0x0078, B:23:0x0080, B:29:0x00be, B:37:0x0164, B:36:0x0157, B:34:0x010f, B:41:0x0186, B:43:0x01ce, B:44:0x01db, B:45:0x01e9, B:12:0x004f, B:33:0x0108, B:26:0x0091, B:28:0x00a6), top: B:53:0x000f, inners: #0, #1 }] */
    /* JADX WARN: Removed duplicated region for block: B:8:0x001b A[Catch: all -> 0x01ea, TryCatch #2 {, blocks: (B:5:0x000f, B:6:0x0012, B:8:0x001b, B:10:0x002f, B:11:0x0033, B:13:0x0054, B:15:0x005c, B:16:0x005f, B:18:0x0063, B:20:0x006b, B:21:0x0078, B:23:0x0080, B:29:0x00be, B:37:0x0164, B:36:0x0157, B:34:0x010f, B:41:0x0186, B:43:0x01ce, B:44:0x01db, B:45:0x01e9, B:12:0x004f, B:33:0x0108, B:26:0x0091, B:28:0x00a6), top: B:53:0x000f, inners: #0, #1 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private synchronized java.lang.String a(com.alipay.sdk.m.s.a r11, java.lang.String r12, boolean r13) {
        /*
            Method dump skipped, instruction units count: 493
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alipay.sdk.app.PayTask.a(com.alipay.sdk.m.s.a, java.lang.String, boolean):java.lang.String");
    }

    public static String a(Context context) {
        String str;
        String str2;
        PackageInfo packageInfo;
        try {
            packageInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
            str = packageInfo.versionName;
        } catch (Exception e) {
            e = e;
            str = "";
        }
        try {
            str2 = packageInfo.packageName;
        } catch (Exception e2) {
            e = e2;
            e.a(e);
            str2 = "";
        }
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put(com.alipay.sdk.m.s.a.r, com.alipay.sdk.m.l.a.g);
            jSONObject.put(com.alipay.sdk.m.s.a.s, "and_lite");
            jSONObject.put("sv", "h.a.3.8.17");
            jSONObject.put(com.alipay.sdk.m.s.a.u, str2);
            jSONObject.put("av", str);
            jSONObject.put(com.alipay.sdk.m.s.a.x, System.currentTimeMillis());
            if (!TextUtils.isEmpty("sc")) {
                jSONObject.put("sc", "h5tonative");
            }
            return jSONObject.toString();
        } catch (Throwable th) {
            e.a(th);
            return "";
        }
    }

    public static final String a(String... strArr) {
        if (strArr == null) {
            return "";
        }
        for (String str : strArr) {
            if (!TextUtils.isEmpty(str)) {
                return str;
            }
        }
        return "";
    }

    private boolean a(boolean z, boolean z2, String str, StringBuilder sb, Map<String, String> map, String... strArr) {
        String str2;
        int length = strArr.length;
        int i2 = 0;
        while (true) {
            if (i2 >= length) {
                str2 = "";
                break;
            }
            String str3 = strArr[i2];
            if (!TextUtils.isEmpty(map.get(str3))) {
                str2 = map.get(str3);
                break;
            }
            i2++;
        }
        if (TextUtils.isEmpty(str2)) {
            return !z2;
        }
        if (z) {
            sb.append(com.alipay.sdk.m.s.a.n);
            sb.append(str);
            sb.append("=\"");
            sb.append(str2);
            sb.append("\"");
            return true;
        }
        sb.append(str);
        sb.append("=\"");
        sb.append(str2);
        sb.append("\"");
        return true;
    }

    private String a(String str, Map<String, String> map) throws UnsupportedEncodingException {
        boolean zEquals = "9000".equals(map.get(l.a));
        String str2 = map.get("result");
        c cVarRemove = this.g.remove(str);
        if (map.containsKey("callBackUrl")) {
            return map.get("callBackUrl");
        }
        if (str2.length() > 15) {
            String strA = a(n.a("&callBackUrl=\"", "\"", str2), n.a("&call_back_url=\"", "\"", str2), n.a(com.alipay.sdk.m.l.a.u, "\"", str2), URLDecoder.decode(n.a(com.alipay.sdk.m.l.a.v, com.alipay.sdk.m.s.a.n, str2), RSASignature.c), URLDecoder.decode(n.a("&callBackUrl=", com.alipay.sdk.m.s.a.n, str2), RSASignature.c), n.a("call_back_url=\"", "\"", str2));
            if (!TextUtils.isEmpty(strA)) {
                return strA;
            }
        }
        if (cVarRemove != null) {
            String strB = zEquals ? cVarRemove.b() : cVarRemove.c();
            if (!TextUtils.isEmpty(strB)) {
                return strB;
            }
        }
        return cVarRemove != null ? com.alipay.sdk.m.m.a.z().o() : "";
    }

    private String a(String str, String str2) {
        String str3 = str2 + "={";
        return str.substring(str.indexOf(str3) + str3.length(), str.lastIndexOf(i.d));
    }

    private h.f a() {
        return new b();
    }

    private String a(String str, com.alipay.sdk.m.s.a aVar) {
        String strA = aVar.a(str);
        if (strA.contains("paymethod=\"expressGateway\"")) {
            return a(aVar, strA);
        }
        List<a.b> listJ = com.alipay.sdk.m.m.a.z().j();
        if (!com.alipay.sdk.m.m.a.z().g || listJ == null) {
            listJ = com.alipay.sdk.m.j.a.d;
        }
        if (n.a(aVar, (Context) this.a, listJ, true)) {
            h hVar = new h(this.a, aVar, a());
            e.d(com.alipay.sdk.m.l.a.A, "pay inner started: " + strA);
            String strA2 = hVar.a(strA, false);
            if (!TextUtils.isEmpty(strA2)) {
                if (strA2.contains("resultStatus={" + com.alipay.sdk.m.j.c.ACTIVITY_NOT_START_EXIT.b() + i.d)) {
                    n.a("alipaySdk", com.alipay.sdk.m.l.b.q, this.a, aVar);
                    strA2 = hVar.a(strA, true);
                }
            }
            e.d(com.alipay.sdk.m.l.a.A, "pay inner raw result: " + strA2);
            hVar.a();
            boolean zT = com.alipay.sdk.m.m.a.z().t();
            if (!TextUtils.equals(strA2, h.i) && !TextUtils.equals(strA2, h.j) && (!zT || !aVar.e())) {
                if (TextUtils.isEmpty(strA2)) {
                    return com.alipay.sdk.m.j.b.a();
                }
                if (!strA2.contains(PayResultActivity.b)) {
                    return strA2;
                }
                com.alipay.sdk.m.k.a.a(aVar, com.alipay.sdk.m.k.b.l, com.alipay.sdk.m.k.b.k0);
                return a(aVar, strA, listJ, strA2, this.a);
            }
            com.alipay.sdk.m.k.a.a(aVar, com.alipay.sdk.m.k.b.l, com.alipay.sdk.m.k.b.i0);
            return a(aVar, strA);
        }
        com.alipay.sdk.m.k.a.a(aVar, com.alipay.sdk.m.k.b.l, com.alipay.sdk.m.k.b.j0);
        return a(aVar, strA);
    }

    public static String a(com.alipay.sdk.m.s.a aVar, String str, List<a.b> list, String str2, Activity activity) {
        n.c cVarA = n.a(aVar, activity, list);
        if (cVarA == null || cVarA.a(aVar) || cVarA.a() || !TextUtils.equals(cVarA.a.packageName, "hk.alipay.wallet")) {
            return str2;
        }
        e.b(com.alipay.sdk.m.l.a.A, "PayTask not_login");
        String strValueOf = String.valueOf(str.hashCode());
        PayResultActivity.c.put(strValueOf, new Object());
        Intent intent = new Intent(activity, (Class<?>) PayResultActivity.class);
        intent.putExtra(PayResultActivity.f, str);
        intent.putExtra(PayResultActivity.g, activity.getPackageName());
        intent.putExtra(PayResultActivity.e, strValueOf);
        a.C0031a.a(aVar, intent);
        activity.startActivity(intent);
        synchronized (PayResultActivity.c.get(strValueOf)) {
            try {
                e.b(com.alipay.sdk.m.l.a.A, "PayTask wait");
                PayResultActivity.c.get(strValueOf).wait();
            } catch (InterruptedException unused) {
                e.b(com.alipay.sdk.m.l.a.A, "PayTask interrupted");
                return com.alipay.sdk.m.j.b.a();
            }
        }
        String str3 = PayResultActivity.b.b;
        e.b(com.alipay.sdk.m.l.a.A, "PayTask ret: " + str3);
        return str3;
    }

    private String a(com.alipay.sdk.m.s.a aVar, String str) {
        showLoading();
        com.alipay.sdk.m.j.c cVarB = null;
        try {
            try {
                try {
                    JSONObject jSONObjectC = new f().a(aVar, this.a.getApplicationContext(), str).c();
                    String strOptString = jSONObjectC.optString("end_code", null);
                    List<com.alipay.sdk.m.r.b> listA = com.alipay.sdk.m.r.b.a(jSONObjectC.optJSONObject(com.alipay.sdk.m.l.c.c).optJSONObject(com.alipay.sdk.m.l.c.d));
                    for (int i2 = 0; i2 < listA.size(); i2++) {
                        if (listA.get(i2).a() == com.alipay.sdk.m.r.a.Update) {
                            com.alipay.sdk.m.r.b.a(listA.get(i2));
                        }
                    }
                    a(aVar, jSONObjectC);
                    dismissLoading();
                    com.alipay.sdk.m.k.a.a(this.a, aVar, str, aVar.d);
                    for (int i3 = 0; i3 < listA.size(); i3++) {
                        com.alipay.sdk.m.r.b bVar = listA.get(i3);
                        if (bVar.a() == com.alipay.sdk.m.r.a.WapPay) {
                            String strA = a(aVar, bVar);
                            dismissLoading();
                            com.alipay.sdk.m.k.a.a(this.a, aVar, str, aVar.d);
                            return strA;
                        }
                        if (bVar.a() == com.alipay.sdk.m.r.a.OpenWeb) {
                            String strA2 = a(aVar, bVar, strOptString);
                            dismissLoading();
                            com.alipay.sdk.m.k.a.a(this.a, aVar, str, aVar.d);
                            return strA2;
                        }
                    }
                    dismissLoading();
                    com.alipay.sdk.m.k.a.a(this.a, aVar, str, aVar.d);
                } catch (IOException e) {
                    com.alipay.sdk.m.j.c cVarB2 = com.alipay.sdk.m.j.c.b(com.alipay.sdk.m.j.c.NETWORK_ERROR.b());
                    com.alipay.sdk.m.k.a.a(aVar, com.alipay.sdk.m.k.b.k, e);
                    dismissLoading();
                    com.alipay.sdk.m.k.a.a(this.a, aVar, str, aVar.d);
                    cVarB = cVarB2;
                }
            } catch (Throwable th) {
                e.a(th);
                com.alipay.sdk.m.k.a.a(aVar, com.alipay.sdk.m.k.b.l, com.alipay.sdk.m.k.b.B, th);
                dismissLoading();
                com.alipay.sdk.m.k.a.a(this.a, aVar, str, aVar.d);
            }
            if (cVarB == null) {
                cVarB = com.alipay.sdk.m.j.c.b(com.alipay.sdk.m.j.c.FAILED.b());
            }
            return com.alipay.sdk.m.j.b.a(cVarB.b(), cVarB.a(), "");
        } catch (Throwable th2) {
            dismissLoading();
            com.alipay.sdk.m.k.a.a(this.a, aVar, str, aVar.d);
            throw th2;
        }
    }

    private void a(com.alipay.sdk.m.s.a aVar, JSONObject jSONObject) {
        try {
            String strOptString = jSONObject.optString("tid");
            String strOptString2 = jSONObject.optString(com.alipay.sdk.m.t.a.j);
            if (TextUtils.isEmpty(strOptString) || TextUtils.isEmpty(strOptString2)) {
                return;
            }
            com.alipay.sdk.m.t.a.a(com.alipay.sdk.m.s.b.d().b()).a(strOptString, strOptString2);
        } catch (Throwable th) {
            com.alipay.sdk.m.k.a.a(aVar, com.alipay.sdk.m.k.b.l, com.alipay.sdk.m.k.b.P, th);
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:21:0x008f, code lost:
    
        r0 = r6.c();
        r11 = com.alipay.sdk.m.j.b.a(java.lang.Integer.valueOf(r0[1]).intValue(), r0[0], com.alipay.sdk.m.u.n.e(r10, r0[2]));
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private java.lang.String a(com.alipay.sdk.m.s.a r10, com.alipay.sdk.m.r.b r11, java.lang.String r12) {
        /*
            Method dump skipped, instruction units count: 274
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alipay.sdk.app.PayTask.a(com.alipay.sdk.m.s.a, com.alipay.sdk.m.r.b, java.lang.String):java.lang.String");
    }

    private String a(com.alipay.sdk.m.s.a aVar, com.alipay.sdk.m.r.b bVar) {
        String[] strArrC = bVar.c();
        Intent intent = new Intent(this.a, (Class<?>) H5PayActivity.class);
        Bundle bundle = new Bundle();
        bundle.putString(a.C0079a.g, strArrC[0]);
        if (strArrC.length == 2) {
            bundle.putString("cookie", strArrC[1]);
        }
        intent.putExtras(bundle);
        a.C0031a.a(aVar, intent);
        this.a.startActivity(intent);
        Object obj = h;
        synchronized (obj) {
            try {
                obj.wait();
            } catch (InterruptedException e) {
                e.a(e);
                return com.alipay.sdk.m.j.b.a();
            }
        }
        String strD = com.alipay.sdk.m.j.b.d();
        return TextUtils.isEmpty(strD) ? com.alipay.sdk.m.j.b.a() : strD;
    }
}
