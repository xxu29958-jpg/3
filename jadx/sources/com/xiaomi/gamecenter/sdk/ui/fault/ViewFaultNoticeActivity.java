package com.xiaomi.gamecenter.sdk.ui.fault;

import android.os.Bundle;
import android.view.View;
import android.widget.RelativeLayout;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.notice.NoticeManager;
import com.xiaomi.gamecenter.sdk.notice.RequestListener;
import com.xiaomi.gamecenter.sdk.protocol.login.FaultInfo;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackEventBean;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.ui.BaseMiActivity;
import com.xiaomi.gamecenter.sdk.ui.UiUtils;
import com.xiaomi.gamecenter.sdk.ui.fault.widget.FaultNoticeView;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;

/* JADX INFO: loaded from: classes3.dex */
public class ViewFaultNoticeActivity extends BaseMiActivity {
    public static ChangeQuickRedirect changeQuickRedirect = null;
    public static final String k = "faultInfo";
    private static final String l = Logger.DEF_TAG + ".ViewFaultNoticeActivity";
    private FaultNoticeView m;

    @Override // com.xiaomi.gamecenter.sdk.ui.BaseMiActivity
    public RelativeLayout.LayoutParams c() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1387, new Class[0], RelativeLayout.LayoutParams.class);
        if (patchProxyResultProxy.isSupported) {
            return (RelativeLayout.LayoutParams) patchProxyResultProxy.result;
        }
        this.c.setBackgroundColor(getResources().getColor(ResourceUtils.h(this, "text_color_black_60")));
        return new RelativeLayout.LayoutParams(-1, -1);
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.BaseMiActivity
    public View d() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1388, new Class[0], View.class);
        if (patchProxyResultProxy.isSupported) {
            return (View) patchProxyResultProxy.result;
        }
        FaultNoticeView faultNoticeView = new FaultNoticeView(this);
        this.m = faultNoticeView;
        return faultNoticeView;
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1389, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        super.onBackPressed();
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(402).build());
        DataCollectFactory.trackClick(new OneTrackEventBean.Builder().curpageName(SDefine.jo).curpageEventName(SDefine.jp).build());
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.BaseMiActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        if (PatchProxy.proxy(new Object[]{bundle}, this, changeQuickRedirect, false, 1386, new Class[]{Bundle.class}, Void.TYPE).isSupported) {
            return;
        }
        super.onCreate(bundle);
        FaultInfo faultInfo = (FaultInfo) getIntent().getParcelableExtra(k);
        FaultNoticeView faultNoticeView = this.m;
        if (faultNoticeView != null) {
            faultNoticeView.setMiAppEntry(this.j);
            this.m.a(faultInfo);
        }
        try {
            DataCollectFactory.trackPV(new OneTrackEventBean.Builder().curpageName(SDefine.jo).build());
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(400).build());
        } catch (Exception e) {
            Logger.e(l, e.getMessage());
        }
        if (DebugUtils.b()) {
            UiUtils.a(this, "show fault notice from jar.", 0);
        }
    }

    @Override // android.app.Activity
    public void onDestroy() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1390, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        super.onDestroy();
        NoticeManager.a().a(this, new RequestListener() { // from class: com.xiaomi.gamecenter.sdk.ui.fault.ViewFaultNoticeActivity.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.gamecenter.sdk.notice.RequestListener
            public void a() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1391, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                Logger.d(ViewFaultNoticeActivity.l, "request notice success");
            }

            @Override // com.xiaomi.gamecenter.sdk.notice.RequestListener
            public void a(String str) {
                if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1392, new Class[]{String.class}, Void.TYPE).isSupported) {
                    return;
                }
                Logger.d(ViewFaultNoticeActivity.l, "request notice error: " + str);
            }
        });
    }
}
