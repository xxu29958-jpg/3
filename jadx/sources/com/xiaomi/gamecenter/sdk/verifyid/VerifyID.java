package com.xiaomi.gamecenter.sdk.verifyid;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.AsyncTask;
import android.os.Bundle;
import android.text.TextUtils;
import android.widget.Toast;
import com.alipay.sdk.m.s.a;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener;
import com.xiaomi.gamecenter.sdk.anti.MiAntiSDK;
import com.xiaomi.gamecenter.sdk.entry.MiAccountInfo;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.milink.MilinkAccount;
import com.xiaomi.gamecenter.sdk.protocol.MessageRequestNewVerifyId;
import com.xiaomi.gamecenter.sdk.protocol.ServiceToken;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity;
import com.xiaomi.gamecenter.sdk.utils.HyUtils;
import com.xiaomi.gamecenter.sdk.utils.ReporterUtils;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class VerifyID {
    protected static final String a = "https://static.g.mi.com/pages/realname/index.html?";
    protected static final String b = "http://migc-fe-staging.g.mi.com/sdk-fe/realname/index.html?";
    public static ChangeQuickRedirect changeQuickRedirect;
    private static List<OnRealNameVerifyProcessListener> l = new ArrayList();
    private Activity c;
    private String d;
    private String e;
    private OnRealNameVerifyProcessListener f;
    private String g;
    private String h;
    private String i;
    private int j;
    private String k;

    public class VerifyIDTask extends AsyncTask<Integer, Integer, String> {
        public static ChangeQuickRedirect changeQuickRedirect;
        private String b;
        private String c;
        private String d;

        public VerifyIDTask(String str, String str2, String str3) {
            this.b = str;
            this.c = str2;
            this.d = str3;
        }

        public String a(Integer... numArr) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{numArr}, this, changeQuickRedirect, false, 2144, new Class[]{Integer[].class}, String.class);
            if (patchProxyResultProxy.isSupported) {
                return (String) patchProxyResultProxy.result;
            }
            String strA = "";
            try {
                strA = new MessageRequestNewVerifyId(VerifyID.this.c, this.d, VerifyID.this.d, this.b, this.c, VerifyID.this.i).a();
                Logger.d("verify result=====", strA);
                return strA;
            } catch (Exception unused) {
                return strA;
            }
        }

        /* JADX WARN: Removed duplicated region for block: B:21:0x0092  */
        /* JADX WARN: Removed duplicated region for block: B:24:0x00a7  */
        /* JADX WARN: Removed duplicated region for block: B:31:0x00e2  */
        /* JADX WARN: Removed duplicated region for block: B:35:0x0101  */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public void a(java.lang.String r21) {
            /*
                Method dump skipped, instruction units count: 347
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.verifyid.VerifyID.VerifyIDTask.a(java.lang.String):void");
        }

        /* JADX WARN: Type inference failed for: r9v3, types: [java.lang.Object, java.lang.String] */
        @Override // android.os.AsyncTask
        public /* synthetic */ String doInBackground(Integer[] numArr) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{numArr}, this, changeQuickRedirect, false, 2147, new Class[]{Object[].class}, Object.class);
            if (!patchProxyResultProxy.isSupported) {
                return a(numArr);
            }
            ?? r9 = patchProxyResultProxy.result;
            return r9;
        }

        @Override // android.os.AsyncTask
        public /* synthetic */ void onPostExecute(String str) {
            if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 2146, new Class[]{Object.class}, Void.TYPE).isSupported) {
                return;
            }
            a(str);
        }
    }

    public VerifyID(Activity activity, String str, String str2, String str3, String str4, String str5) {
        this.c = activity;
        this.d = str;
        this.e = str2;
        this.g = str3;
        this.h = str4;
        this.i = str5;
    }

    public static List<OnRealNameVerifyProcessListener> a() {
        return l;
    }

    public static void a(Context context, String str, int i, OnRealNameVerifyProcessListener onRealNameVerifyProcessListener) {
        if (PatchProxy.proxy(new Object[]{context, str, new Integer(i), onRealNameVerifyProcessListener}, null, changeQuickRedirect, true, 2142, new Class[]{Context.class, String.class, Integer.TYPE, OnRealNameVerifyProcessListener.class}, Void.TYPE).isSupported) {
            return;
        }
        if (MiCommplatform.getInstance().getMiAppInfo().getAccount() != null) {
            a(context, null, str, i, null, null, null, onRealNameVerifyProcessListener);
        } else if (onRealNameVerifyProcessListener != null) {
            onRealNameVerifyProcessListener.onFailure();
        }
    }

    public static void a(Context context, String str, String str2, int i, String str3, String str4, String str5, OnRealNameVerifyProcessListener onRealNameVerifyProcessListener) {
        String sessionId;
        String strD;
        String strValueOf;
        String string;
        if (PatchProxy.proxy(new Object[]{context, str, str2, new Integer(i), str3, str4, str5, onRealNameVerifyProcessListener}, null, changeQuickRedirect, true, 2143, new Class[]{Context.class, String.class, String.class, Integer.TYPE, String.class, String.class, String.class, OnRealNameVerifyProcessListener.class}, Void.TYPE).isSupported) {
            return;
        }
        l.add(onRealNameVerifyProcessListener);
        if (TextUtils.isEmpty(str3) || TextUtils.isEmpty(str5)) {
            ServiceToken serviceTokenA = ServiceToken.a(MiCommplatform.getInstance().getMiAppInfo().getAppId());
            if (serviceTokenA != null) {
                strD = serviceTokenA.d();
                strValueOf = String.valueOf(serviceTokenA.h());
                sessionId = serviceTokenA.b();
            } else {
                MiAccountInfo account = MiCommplatform.getInstance().getMiAppInfo().getAccount();
                if (account == null) {
                    if (MiCommplatform.getApplicationContext() != null) {
                        Toast.makeText(MiCommplatform.getApplicationContext(), "登录状态异常，请重新登录", 0).show();
                    }
                    if (onRealNameVerifyProcessListener != null) {
                        onRealNameVerifyProcessListener.onFailure();
                        return;
                    }
                    return;
                }
                String fuid = ReporterUtils.getFuid();
                String uid = account.getUid();
                sessionId = account.getSessionId();
                if (TextUtils.isEmpty(fuid)) {
                    if (MiCommplatform.getApplicationContext() != null) {
                        Toast.makeText(MiCommplatform.getApplicationContext(), "游戏服务版本过低", 0).show();
                    }
                    if (onRealNameVerifyProcessListener != null) {
                        onRealNameVerifyProcessListener.onFailure();
                        return;
                    }
                    return;
                }
                strD = fuid;
                strValueOf = uid;
            }
        } else {
            strD = str3;
            sessionId = str4;
            strValueOf = str5;
        }
        if (TextUtils.isEmpty(str)) {
            StringBuffer stringBuffer = new StringBuffer();
            stringBuffer.append(DebugUtils.b() ? b : a);
            stringBuffer.append("fuid=" + strD + a.n);
            stringBuffer.append("cid=" + Client.i(context) + a.n);
            stringBuffer.append("sid=" + sessionId + a.n);
            stringBuffer.append("configId=0&");
            stringBuffer.append("appid=" + MiCommplatform.getInstance().getMiAppInfo().getAppId() + a.n);
            stringBuffer.append("ua=" + Client.g + a.n);
            stringBuffer.append("status=" + i + a.n);
            stringBuffer.append("ver=SDK_MI_SP_3.4.7&");
            stringBuffer.append("actionType=" + str2 + a.n);
            stringBuffer.append("pid=7010");
            string = stringBuffer.toString();
        } else {
            string = str;
        }
        Bundle bundle = new Bundle();
        bundle.putString("_url", string);
        bundle.putInt("_code", i);
        bundle.putBoolean("_visitorMode", false);
        bundle.putString("_actionType", str2);
        bundle.putString("_uId", strD);
        bundle.putString("_session", sessionId);
        bundle.putString("_openId", strValueOf);
        Activity activityF = MiAntiSDK.f();
        if (activityF != null) {
            context = activityF;
        }
        Logger.e(MiAntiSDK.a, "showVerify: " + context);
        Intent intent = new Intent(context, (Class<?>) MiVerifyActivity.class);
        intent.putExtra("_bundle_info", bundle);
        if (!(context instanceof Activity)) {
            intent.addFlags(268435456);
        }
        intent.addFlags(131072);
        context.startActivity(intent);
    }

    public static void b() {
        if (PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 2141, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        l.clear();
    }

    public String a(int i) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 2140, new Class[]{Integer.TYPE}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(DebugUtils.b() ? b : a);
        MilinkAccount milinkAccountA = MilinkAccount.a(this.d);
        stringBuffer.append("fuid=" + this.g + a.n);
        stringBuffer.append("cid=" + Client.i(this.c) + a.n);
        stringBuffer.append("sid=" + this.h + a.n);
        if (milinkAccountA != null) {
            stringBuffer.append("token=" + milinkAccountA.d() + a.n);
        }
        stringBuffer.append("appid=" + this.d + a.n);
        stringBuffer.append("status" + i + a.n);
        stringBuffer.append("ua=" + Client.g + a.n);
        stringBuffer.append("ver=SDK_MI_SP_3.4.7&");
        stringBuffer.append("actionType=" + this.e + a.n);
        stringBuffer.append("configId=" + this.j + a.n);
        if (!TextUtils.isEmpty(this.k)) {
            try {
                stringBuffer.append("bgUrl=" + URLEncoder.encode(this.k, "UTF-8") + a.n);
            } catch (UnsupportedEncodingException unused) {
            }
        }
        stringBuffer.append("pid=7010");
        Logger.e("VerifyNameUrl:" + stringBuffer.toString());
        return stringBuffer.toString();
    }

    public void a(OnRealNameVerifyProcessListener onRealNameVerifyProcessListener) {
        if (PatchProxy.proxy(new Object[]{onRealNameVerifyProcessListener}, this, changeQuickRedirect, false, 2139, new Class[]{OnRealNameVerifyProcessListener.class}, Void.TYPE).isSupported) {
            return;
        }
        this.f = onRealNameVerifyProcessListener;
        new VerifyIDTask(this.g, this.h, this.e).executeOnExecutor(HyUtils.a(), new Integer[0]);
    }
}
