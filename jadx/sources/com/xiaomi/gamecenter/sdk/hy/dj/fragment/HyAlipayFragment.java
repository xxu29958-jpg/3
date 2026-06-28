package com.xiaomi.gamecenter.sdk.hy.dj.fragment;

import android.app.Activity;
import android.os.Bundle;
import com.xiaomi.gamecenter.sdk.hy.dj.config.ResultCode;
import com.xiaomi.gamecenter.sdk.hy.dj.model.PayResult;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.utils.ReporterUtils;

/* JADX INFO: loaded from: classes3.dex */
public class HyAlipayFragment extends BaseFragment {
    public static ChangeQuickRedirect changeQuickRedirect = null;
    public static final String d = "HyAlipayFragment";

    @Override // com.xiaomi.gamecenter.sdk.hy.dj.fragment.BaseFragment, com.xiaomi.gamecenter.sdk.hy.dj.protocol.a
    public void a(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 717, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        Logger.d(Logger.DEF_TAG, "ALI支付查询支付结果" + str);
        if (str.equals("TRADE_SUCCESS")) {
            Logger.d(Logger.DEF_TAG, "ALI支付成功");
            ReporterUtils.getInstance().report(ResultCode.k);
            b(ResultCode.k);
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.hy.dj.fragment.BaseFragment, com.xiaomi.gamecenter.sdk.hy.dj.protocol.a
    public void a(final String str, final String str2, String str3) {
        if (PatchProxy.proxy(new Object[]{str, str2, str3}, this, changeQuickRedirect, false, 716, new Class[]{String.class, String.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        Logger.e(Logger.DEF_TAG, "准备支付宝支付中...payinfo = " + str2 + "referer" + str3);
        new Thread(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.hy.dj.fragment.HyAlipayFragment.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                Activity activity;
                Runnable runnable;
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 718, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                try {
                    Class<?> cls = Class.forName("com.alipay.sdk.app.PayTask");
                    PayResult payResult = new PayResult((String) cls.getMethod("pay", String.class, Boolean.TYPE).invoke(cls.getConstructor(Activity.class).newInstance(HyAlipayFragment.this.getActivity()), str2, true));
                    String strA = payResult.a();
                    Logger.d(Logger.DEF_TAG, "ALI支付结果payResult = " + payResult.toString());
                    if (strA.equals("9000")) {
                        activity = HyAlipayFragment.this.getActivity();
                        runnable = new Runnable() { // from class: com.xiaomi.gamecenter.sdk.hy.dj.fragment.HyAlipayFragment.1.1
                            public static ChangeQuickRedirect changeQuickRedirect;

                            @Override // java.lang.Runnable
                            public void run() {
                                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 719, new Class[0], Void.TYPE).isSupported) {
                                    return;
                                }
                                Logger.d(Logger.DEF_TAG, "开始查询ALI支付结果");
                                HyAlipayFragment.this.b.setMessage("正在查询支付结果...");
                                HyAlipayFragment.this.a(str, 4000L, 1000L);
                            }
                        };
                    } else if (strA.equals("6001")) {
                        activity = HyAlipayFragment.this.getActivity();
                        runnable = new Runnable() { // from class: com.xiaomi.gamecenter.sdk.hy.dj.fragment.HyAlipayFragment.1.2
                            public static ChangeQuickRedirect changeQuickRedirect;

                            @Override // java.lang.Runnable
                            public void run() {
                                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 720, new Class[0], Void.TYPE).isSupported) {
                                    return;
                                }
                                ReporterUtils.getInstance().report(ResultCode.l);
                                HyAlipayFragment.this.b(ResultCode.A);
                            }
                        };
                    } else {
                        activity = HyAlipayFragment.this.getActivity();
                        runnable = new Runnable() { // from class: com.xiaomi.gamecenter.sdk.hy.dj.fragment.HyAlipayFragment.1.3
                            public static ChangeQuickRedirect changeQuickRedirect;

                            @Override // java.lang.Runnable
                            public void run() {
                                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 721, new Class[0], Void.TYPE).isSupported) {
                                    return;
                                }
                                ReporterUtils.getInstance().report(ResultCode.m);
                                HyAlipayFragment.this.b(ResultCode.m);
                            }
                        };
                    }
                    activity.runOnUiThread(runnable);
                } catch (Exception unused) {
                    Logger.e("Exception", "请添加支付宝官方SDK相关的jar包");
                }
            }
        }).start();
    }

    @Override // com.xiaomi.gamecenter.sdk.hy.dj.fragment.BaseFragment, android.app.Fragment
    public void onCreate(Bundle bundle) {
        if (PatchProxy.proxy(new Object[]{bundle}, this, changeQuickRedirect, false, 715, new Class[]{Bundle.class}, Void.TYPE).isSupported) {
            return;
        }
        super.onCreate(bundle);
    }
}
