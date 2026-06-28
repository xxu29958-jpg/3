package com.xiaomi.gamecenter.sdk.ui;

import android.R;
import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.KeyEvent;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.ui.ActionTransfor;
import com.xiaomi.gamecenter.sdk.ui.actlayout.ViewLoginLayout;
import com.xiaomi.gamecenter.sdk.ui.actlayout.ViewSelectAccount;
import com.xiaomi.gamecenter.sdk.ui.actlayout.ViewSelectLoginMethod;
import java.util.HashMap;

/* JADX INFO: loaded from: classes3.dex */
public final class MiActivity extends Activity {
    private static HashMap<String, Class<?>> a = null;
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static final String d = "MiGameSDK";
    private MiLayout b;
    private String c;

    static {
        HashMap<String, Class<?>> map = new HashMap<>();
        a = map;
        map.put(MiClassKey.b, ViewSelectAccount.class);
        a.put(MiClassKey.d, ViewLoginLayout.class);
        a.put(MiClassKey.c, ViewSelectLoginMethod.class);
    }

    private void a(boolean z) {
        if (PatchProxy.proxy(new Object[]{new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 1175, new Class[]{Boolean.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        if (z) {
            getWindow().setFlags(1024, 1024);
        } else {
            getWindow().setFlags(1024, com.alipay.sdk.m.p0.c.n);
        }
    }

    private void b() {
    }

    public void a() {
        MiLayout miLayout;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1176, new Class[0], Void.TYPE).isSupported || (miLayout = this.b) == null) {
            return;
        }
        a(miLayout.a());
    }

    @Override // android.app.Activity
    public void onActivityResult(int i, int i2, Intent intent) {
        Object[] objArr = {new Integer(i), new Integer(i2), intent};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Integer.TYPE;
        if (PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 1177, new Class[]{cls, cls, Intent.class}, Void.TYPE).isSupported) {
            return;
        }
        MiLayout miLayout = this.b;
        if (miLayout != null) {
            miLayout.a(i, i2, intent);
        }
        super.onActivityResult(i, i2, intent);
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        if (PatchProxy.proxy(new Object[]{configuration}, this, changeQuickRedirect, false, 1182, new Class[]{Configuration.class}, Void.TYPE).isSupported) {
            return;
        }
        MiLayout miLayout = this.b;
        if (miLayout != null) {
            miLayout.a(configuration);
        }
        super.onConfigurationChanged(configuration);
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        if (PatchProxy.proxy(new Object[]{bundle}, this, changeQuickRedirect, false, 1174, new Class[]{Bundle.class}, Void.TYPE).isSupported) {
            return;
        }
        if (getIntent().getBooleanExtra("isDialog", false)) {
            setTheme(R.style.Animation.Translucent);
            requestWindowFeature(1);
        }
        super.onCreate(bundle);
        b();
        String stringExtra = getIntent().getStringExtra("classKey");
        this.c = stringExtra;
        if (TextUtils.isEmpty(stringExtra)) {
            finish();
            return;
        }
        Logger.e(d, "classkey:" + this.c);
        this.b = null;
        try {
            Class<?> cls = a.get(this.c);
            if (cls == null) {
                finish();
            }
            this.b = (MiLayout) cls.getConstructor(Context.class, Intent.class).newInstance(this, getIntent());
            Logger.e(d, "构建classkey 对应的界面成功");
            a();
            setContentView(this.b);
        } catch (Exception e) {
            Logger.e(d, "构建classkey 对应的界面异常" + Logger.getStackTraceString(e));
            finish();
        }
    }

    @Override // android.app.Activity
    public void onDestroy() {
        Bundle bundle;
        ActionTransfor.DataAction dataAction;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1180, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        super.onDestroy();
        Logger.e(d, "MiActivity onDestroy");
        if (TextUtils.equals(this.c, MiClassKey.d) && c.a(false, this.c)) {
            if (this.b != null) {
                Logger.e(d, "MiActivity onDestroy child_content_view not null");
                if (this.b.getDataAction() != null) {
                    DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eq).build());
                    ActionTransferUtils.a(this, getIntent());
                }
            } else {
                Logger.e(d, "MiActivity onDestroy child_content_view null");
                Intent intent = getIntent();
                if (intent.getExtras() != null && (bundle = intent.getExtras().getBundle("action_bundle")) != null && (dataAction = (ActionTransfor.DataAction) bundle.getParcelable("action_request")) != null) {
                    dataAction.b = ActionTransfor.ActionResult.ACTION_FAIL;
                    dataAction.d = -102;
                    ActionTransferUtils.a(dataAction);
                }
            }
        }
        MiLayout miLayout = this.b;
        if (miLayout != null) {
            miLayout.f();
            this.b.removeAllViews();
            this.b = null;
        }
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i), keyEvent}, this, changeQuickRedirect, false, 1181, new Class[]{Integer.TYPE, KeyEvent.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        MiLayout miLayout = this.b;
        if (miLayout == null || !miLayout.onKeyDown(i, keyEvent)) {
            return super.onKeyDown(i, keyEvent);
        }
        return false;
    }

    @Override // android.app.Activity
    public void onResume() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1178, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        MiLayout miLayout = this.b;
        if (miLayout != null) {
            miLayout.e();
        }
        super.onResume();
    }

    @Override // android.app.Activity
    public void onStart() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1179, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        getWindow().setWindowAnimations(0);
        super.onStart();
    }
}
