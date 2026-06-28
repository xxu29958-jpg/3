package com.xiaomi.gamecenter.sdk.hy.dj;

import android.R;
import android.app.Activity;
import android.app.FragmentTransaction;
import android.os.Bundle;
import com.xiaomi.gamecenter.sdk.hy.dj.config.ResultCode;
import com.xiaomi.gamecenter.sdk.hy.dj.fragment.HyAlipayFragment;
import com.xiaomi.gamecenter.sdk.hy.dj.fragment.HyQQWapFragment;
import com.xiaomi.gamecenter.sdk.hy.dj.fragment.HyWxScanFragment;
import com.xiaomi.gamecenter.sdk.hy.dj.fragment.HyWxWapFragment;
import com.xiaomi.gamecenter.sdk.hy.dj.model.AppInfo;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.utils.HyUtils;

/* JADX INFO: loaded from: classes3.dex */
public class HyDjActivity extends Activity {
    public static ChangeQuickRedirect changeQuickRedirect;
    private Bundle a;

    private void a() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 698, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(ResultCode.r).build());
        FragmentTransaction fragmentTransactionBeginTransaction = getFragmentManager().beginTransaction();
        HyWxScanFragment hyWxScanFragment = new HyWxScanFragment();
        hyWxScanFragment.setArguments(this.a);
        fragmentTransactionBeginTransaction.add(R.id.content, hyWxScanFragment, HyWxScanFragment.d);
        fragmentTransactionBeginTransaction.commit();
    }

    private void b() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 699, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        Logger.d(Logger.DEF_TAG, "开启WX支付页面");
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(ResultCode.n).build());
        FragmentTransaction fragmentTransactionBeginTransaction = getFragmentManager().beginTransaction();
        HyWxWapFragment hyWxWapFragment = new HyWxWapFragment();
        hyWxWapFragment.setArguments(this.a);
        fragmentTransactionBeginTransaction.add(R.id.content, hyWxWapFragment, HyWxWapFragment.d);
        fragmentTransactionBeginTransaction.commit();
    }

    private void c() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 700, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        Logger.d(Logger.DEF_TAG, "开启ALI支付页面");
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(ResultCode.j).build());
        FragmentTransaction fragmentTransactionBeginTransaction = getFragmentManager().beginTransaction();
        HyAlipayFragment hyAlipayFragment = new HyAlipayFragment();
        hyAlipayFragment.setArguments(this.a);
        fragmentTransactionBeginTransaction.add(R.id.content, hyAlipayFragment, HyAlipayFragment.d);
        fragmentTransactionBeginTransaction.commit();
    }

    private void d() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 701, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(ResultCode.v).build());
        FragmentTransaction fragmentTransactionBeginTransaction = getFragmentManager().beginTransaction();
        HyQQWapFragment hyQQWapFragment = new HyQQWapFragment();
        hyQQWapFragment.setArguments(this.a);
        fragmentTransactionBeginTransaction.add(R.id.content, hyQQWapFragment, HyQQWapFragment.d);
        fragmentTransactionBeginTransaction.commit();
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        if (PatchProxy.proxy(new Object[]{bundle}, this, changeQuickRedirect, false, 697, new Class[]{Bundle.class}, Void.TYPE).isSupported) {
            return;
        }
        super.onCreate(bundle);
        Bundle bundleExtra = getIntent().getBundleExtra("_bundle");
        this.a = bundleExtra;
        if (bundleExtra == null) {
            finish();
            return;
        }
        AppInfo appInfo = (AppInfo) bundleExtra.getSerializable("_appinfo");
        int iD = appInfo.d();
        if (iD != 1) {
            if (iD == 2) {
                appInfo.a(new String[]{"ALIPAY"});
                this.a.putSerializable("_appinfo", appInfo);
                c();
                return;
            }
            return;
        }
        if (!HyUtils.a(this) || HyUtils.g(this) <= 570556416) {
            appInfo.a(new String[]{"WXNATIVE"});
            this.a.putSerializable("_appinfo", appInfo);
            a();
        } else {
            appInfo.a(HyUtils.h(this) ? new String[]{"WXMWEB", "WXAPP"} : new String[]{"WXMWEB"});
            this.a.putSerializable("_appinfo", appInfo);
            b();
        }
    }
}
