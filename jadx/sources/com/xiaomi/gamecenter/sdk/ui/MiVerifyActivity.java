package com.xiaomi.gamecenter.sdk.ui;

import android.R;
import android.app.Activity;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.View;
import android.widget.FrameLayout;
import com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.thread.AppExecutors;
import com.xiaomi.gamecenter.sdk.verifyid.VerifyActionType;
import com.xiaomi.gamecenter.sdk.verifyid.VerifyID;
import com.xiaomi.gamecenter.sdk.web.VerifyIDWebFragment;

/* JADX INFO: loaded from: classes3.dex */
public class MiVerifyActivity extends Activity {
    public static ChangeQuickRedirect changeQuickRedirect;
    private String a;
    private String b;
    private String c;
    private String d;
    private String e;
    private VerifyIDWebFragment f;

    private void a() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1235, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        AppExecutors.a().e().execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.3
            public static ChangeQuickRedirect changeQuickRedirect;

            /* JADX WARN: Removed duplicated region for block: B:17:0x0079  */
            /* JADX WARN: Removed duplicated region for block: B:20:0x009e  */
            /* JADX WARN: Removed duplicated region for block: B:22:0x00b8  */
            @Override // java.lang.Runnable
            /*
                Code decompiled incorrectly, please refer to instructions dump.
                To view partially-correct add '--show-bad-code' argument
            */
            public void run() {
                /*
                    r11 = this;
                    r0 = 0
                    java.lang.Object[] r1 = new java.lang.Object[r0]
                    com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect r3 = com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.AnonymousClass3.changeQuickRedirect
                    java.lang.Class[] r6 = new java.lang.Class[r0]
                    java.lang.Class r7 = java.lang.Void.TYPE
                    r4 = 0
                    r5 = 1240(0x4d8, float:1.738E-42)
                    r2 = r11
                    com.xiaomi.gamecenter.sdk.robust.PatchProxyResult r1 = com.xiaomi.gamecenter.sdk.robust.PatchProxy.proxy(r1, r2, r3, r4, r5, r6, r7)
                    boolean r1 = r1.isSupported
                    if (r1 == 0) goto L17
                    goto Lbd
                L17:
                    com.xiaomi.gamecenter.sdk.protocol.MessageRequestNewVerifyId r3 = new com.xiaomi.gamecenter.sdk.protocol.MessageRequestNewVerifyId
                    com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity r4 = com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.this
                    java.lang.String r5 = com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.b(r4)
                    com.xiaomi.gamecenter.sdk.MiCommplatform r1 = com.xiaomi.gamecenter.sdk.MiCommplatform.getInstance()
                    com.xiaomi.gamecenter.sdk.entry.MiAppInfo r1 = r1.getMiAppInfo()
                    java.lang.String r6 = r1.getAppId()
                    com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity r1 = com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.this
                    java.lang.String r7 = com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.c(r1)
                    com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity r1 = com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.this
                    java.lang.String r8 = com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.d(r1)
                    com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity r1 = com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.this
                    java.lang.String r9 = com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.e(r1)
                    r3.<init>(r4, r5, r6, r7, r8, r9)
                    java.lang.String r1 = r3.a()
                    boolean r3 = android.text.TextUtils.isEmpty(r1)
                    java.lang.String r4 = ""
                    r5 = 0
                    if (r3 == 0) goto L50
                    r1 = -1
                    r3 = r0
                    goto L77
                L50:
                    org.json.JSONObject r3 = new org.json.JSONObject     // Catch: org.json.JSONException -> L70
                    r3.<init>(r1)     // Catch: org.json.JSONException -> L70
                    com.xiaomi.gamecenter.sdk.verifyid.MessageVerifyId r1 = new com.xiaomi.gamecenter.sdk.verifyid.MessageVerifyId     // Catch: org.json.JSONException -> L70
                    r1.<init>(r3)     // Catch: org.json.JSONException -> L70
                    int r3 = r1.a()     // Catch: org.json.JSONException -> L71
                    boolean r5 = r1.b()     // Catch: org.json.JSONException -> L71
                    java.lang.String r4 = r1.h()     // Catch: org.json.JSONException -> L72
                    java.lang.String r6 = "verify errcode====="
                    java.lang.String r7 = java.lang.String.valueOf(r3)     // Catch: org.json.JSONException -> L72
                    com.xiaomi.gamecenter.sdk.log.Logger.e(r6, r7)     // Catch: org.json.JSONException -> L72
                    goto L73
                L70:
                    r1 = r5
                L71:
                    r5 = r0
                L72:
                    r3 = -2
                L73:
                    r10 = r5
                    r5 = r1
                    r1 = r3
                    r3 = r10
                L77:
                    if (r5 != 0) goto L7a
                    r1 = -3
                L7a:
                    com.xiaomi.gamecenter.sdk.anti.bean.UserInfo r5 = new com.xiaomi.gamecenter.sdk.anti.bean.UserInfo
                    com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity r6 = com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.this
                    java.lang.String r6 = com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.c(r6)
                    java.lang.String r6 = java.lang.String.valueOf(r6)
                    com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity r7 = com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.this
                    java.lang.String r7 = com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.e(r7)
                    java.lang.String r7 = java.lang.String.valueOf(r7)
                    com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity r8 = com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.this
                    java.lang.String r8 = com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.d(r8)
                    r5.<init>(r6, r7, r8)
                    r5.a(r4)
                    if (r3 == 0) goto Lb8
                    com.xiaomi.gamecenter.sdk.utils.ReporterUtils r0 = com.xiaomi.gamecenter.sdk.utils.ReporterUtils.getInstance()
                    r1 = 2027(0x7eb, float:2.84E-42)
                    r0.report(r1)
                    r0 = 1
                La8:
                    r5.b(r0)
                    com.xiaomi.gamecenter.sdk.anti.MiAntiSDK.a(r5)
                    com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity r0 = com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.this
                    java.lang.String r0 = r0.getPackageName()
                    com.xiaomi.gamecenter.sdk.anti.MiAntiSDK.a(r0)
                    goto Lbd
                Lb8:
                    r3 = 407(0x197, float:5.7E-43)
                    if (r1 != r3) goto Lbd
                    goto La8
                Lbd:
                    return
                */
                throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.AnonymousClass3.run():void");
            }
        });
    }

    static /* synthetic */ void a(MiVerifyActivity miVerifyActivity) {
        if (PatchProxy.proxy(new Object[]{miVerifyActivity}, null, changeQuickRedirect, true, 1236, new Class[]{MiVerifyActivity.class}, Void.TYPE).isSupported) {
            return;
        }
        miVerifyActivity.a();
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1234, new Class[0], Void.TYPE).isSupported || TextUtils.equals(VerifyActionType.i, this.a) || this.f.d() == null) {
            return;
        }
        this.f.d().onKey(this.f.getView(), 4, new KeyEvent(1, 4));
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        if (PatchProxy.proxy(new Object[]{bundle}, this, changeQuickRedirect, false, 1233, new Class[]{Bundle.class}, Void.TYPE).isSupported) {
            return;
        }
        super.onCreate(bundle);
        Bundle bundleExtra = getIntent().getBundleExtra("_bundle_info");
        if (bundleExtra == null) {
            Logger.d(Logger.DEF_TAG, "MiVerifyActivity拉起参数错误");
            if (VerifyID.a() != null) {
                for (OnRealNameVerifyProcessListener onRealNameVerifyProcessListener : VerifyID.a()) {
                    if (onRealNameVerifyProcessListener != null) {
                        onRealNameVerifyProcessListener.onFailure();
                    }
                }
                VerifyID.b();
            }
            finish();
            return;
        }
        this.a = bundleExtra.getString("_actionType");
        this.b = bundleExtra.getString(SDefine.cS);
        this.c = bundleExtra.getString("_uId");
        this.d = bundleExtra.getString("_session");
        this.e = bundleExtra.getString("_openId");
        FrameLayout frameLayout = new FrameLayout(this);
        if (TextUtils.equals("verifyTask", this.b)) {
            frameLayout.setBackgroundColor(-12303292);
            frameLayout.setAlpha(0.6f);
        } else {
            frameLayout.setBackgroundColor(0);
        }
        frameLayout.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnFocusChangeListener
            public void onFocusChange(View view, boolean z) {
                if (!PatchProxy.proxy(new Object[]{view, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 1237, new Class[]{View.class, Boolean.TYPE}, Void.TYPE).isSupported && z) {
                    Logger.e("focus", "onFocusChange: " + view);
                }
            }
        });
        setContentView(frameLayout);
        VerifyIDWebFragment verifyIDWebFragment = new VerifyIDWebFragment();
        this.f = verifyIDWebFragment;
        verifyIDWebFragment.setArguments(bundleExtra);
        this.f.a(new com.xiaomi.gamecenter.sdk.web.b() { // from class: com.xiaomi.gamecenter.sdk.ui.MiVerifyActivity.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.gamecenter.sdk.web.b
            public void a() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1238, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dD).build());
                if (VerifyID.a() != null) {
                    for (OnRealNameVerifyProcessListener onRealNameVerifyProcessListener2 : VerifyID.a()) {
                        if (onRealNameVerifyProcessListener2 != null) {
                            onRealNameVerifyProcessListener2.onFailure();
                        }
                    }
                    VerifyID.b();
                }
                MiVerifyActivity.this.finish();
            }

            @Override // com.xiaomi.gamecenter.sdk.web.b
            public void b() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1239, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                MiVerifyActivity.a(MiVerifyActivity.this);
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dC).build());
                if (VerifyID.a() != null) {
                    for (OnRealNameVerifyProcessListener onRealNameVerifyProcessListener2 : VerifyID.a()) {
                        if (onRealNameVerifyProcessListener2 != null) {
                            onRealNameVerifyProcessListener2.onSuccess();
                        }
                    }
                    VerifyID.b();
                }
                MiVerifyActivity.this.finish();
            }
        });
        getFragmentManager().beginTransaction().add(R.id.content, this.f, "VerifyWebView").commitAllowingStateLoss();
    }
}
