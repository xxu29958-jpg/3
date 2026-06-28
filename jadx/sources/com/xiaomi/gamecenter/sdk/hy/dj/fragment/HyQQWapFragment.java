package com.xiaomi.gamecenter.sdk.hy.dj.fragment;

import android.content.Intent;
import android.net.Uri;
import com.xiaomi.gamecenter.sdk.hy.dj.config.ResultCode;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.utils.ReporterUtils;

/* JADX INFO: loaded from: classes3.dex */
public class HyQQWapFragment extends BaseFragment {
    public static ChangeQuickRedirect changeQuickRedirect = null;
    public static final String d = "HyQQWapFragment";
    private byte[] e = new byte[0];

    @Override // com.xiaomi.gamecenter.sdk.hy.dj.fragment.BaseFragment, com.xiaomi.gamecenter.sdk.hy.dj.protocol.a
    public void a(String str) {
        if (!PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 724, new Class[]{String.class}, Void.TYPE).isSupported && str.equals("TRADE_SUCCESS")) {
            ReporterUtils.getInstance().report(ResultCode.w);
            b(ResultCode.w);
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.hy.dj.fragment.BaseFragment, com.xiaomi.gamecenter.sdk.hy.dj.protocol.a
    public void a(final String str, final String str2, String str3) {
        if (PatchProxy.proxy(new Object[]{str, str2, str3}, this, changeQuickRedirect, false, 722, new Class[]{String.class, String.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        new Thread(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.hy.dj.fragment.HyQQWapFragment.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 725, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                try {
                    HyQQWapFragment.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str2)));
                } catch (Exception unused) {
                    HyQQWapFragment.this.getActivity().runOnUiThread(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.hy.dj.fragment.HyQQWapFragment.1.1
                        public static ChangeQuickRedirect changeQuickRedirect;

                        @Override // java.lang.Runnable
                        public void run() {
                            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 726, new Class[0], Void.TYPE).isSupported) {
                                return;
                            }
                            HyQQWapFragment.this.b(ResultCode.y);
                        }
                    });
                }
                synchronized (HyQQWapFragment.this.e) {
                    try {
                        HyQQWapFragment.this.e.wait();
                    } catch (InterruptedException unused2) {
                        ReporterUtils.getInstance().report(ResultCode.y);
                        HyQQWapFragment.this.getActivity().runOnUiThread(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.hy.dj.fragment.HyQQWapFragment.1.2
                            public static ChangeQuickRedirect changeQuickRedirect;

                            @Override // java.lang.Runnable
                            public void run() {
                                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 727, new Class[0], Void.TYPE).isSupported) {
                                    return;
                                }
                                HyQQWapFragment.this.b(ResultCode.y);
                            }
                        });
                    }
                }
                HyQQWapFragment.this.getActivity().runOnUiThread(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.hy.dj.fragment.HyQQWapFragment.1.3
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // java.lang.Runnable
                    public void run() {
                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 728, new Class[0], Void.TYPE).isSupported) {
                            return;
                        }
                        HyQQWapFragment.this.a(str, 4000L, 1000L);
                    }
                });
            }
        }).start();
    }

    @Override // android.app.Fragment
    public void onResume() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 723, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        super.onResume();
        synchronized (this.e) {
            this.e.notify();
        }
    }
}
