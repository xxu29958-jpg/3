package com.xiaomi.gamecenter.sdk.ui.actlayout;

import android.app.AlertDialog;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.xiaomi.gamecenter.sdk.MiErrorCode;
import com.xiaomi.gamecenter.sdk.anti.MiAntiSDK;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.oauth.jar.BuildConfig;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.ui.ActionTransfor;
import com.xiaomi.gamecenter.sdk.ui.MiLayout;
import com.xiaomi.gamecenter.sdk.utils.AccountType;
import com.xiaomi.gamecenter.sdk.utils.HyUtils;
import com.xiaomi.gamecenter.sdk.utils.PackgeInfoHelper;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;

/* JADX INFO: loaded from: classes3.dex */
public class ViewSelectLoginMethod extends MiLayout implements View.OnClickListener {
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static final int o = 4;
    private static final int p = 5000;
    private static final String s = "MiGameSDK";
    private RelativeLayout i;
    private RelativeLayout j;
    private RelativeLayout k;
    private RelativeLayout l;
    private TextView m;
    private TextView n;
    private long q;
    private long r;
    private long t;

    public ViewSelectLoginMethod(Context context, Intent intent) {
        super(context, intent);
        this.q = 0L;
        this.r = 0L;
        this.t = 0L;
        if (getDataAction() == null) {
            d(MiErrorCode.MI_XIAOMI_AUTO_LOGIN);
        }
    }

    static /* synthetic */ void a(ViewSelectLoginMethod viewSelectLoginMethod, int i) {
        if (PatchProxy.proxy(new Object[]{viewSelectLoginMethod, new Integer(i)}, null, changeQuickRedirect, true, 1379, new Class[]{ViewSelectLoginMethod.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        viewSelectLoginMethod.d(i);
    }

    private void d(int i) {
        if (PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 1375, new Class[]{Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        Logger.e(s, "ViewSelectLoginMethod postResultAction:" + i);
        a(ActionTransfor.ActionResult.ACTION_FAIL, i);
        a(getContext());
    }

    private void e(final int i) {
        String str;
        if (PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 1378, new Class[]{Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        Logger.e(s, "ViewSelectLoginMethod showInstallDialog:" + i);
        switch (i) {
            case MiErrorCode.MI_XIAOMI_SELECT_ACCOUNT_QQ_WITH_RE_LOGIN /* 50002 */:
                str = "QQ登录";
                break;
            case MiErrorCode.MI_XIAOMI_SELECT_ACCOUNT_WX_WITH_RE_LOGIN /* 50003 */:
                str = "微信登录";
                break;
            case MiErrorCode.MI_XIAOMI_SELECT_ACCOUNT_WB_WITH_RE_LOGIN /* 50004 */:
                str = "微博登录";
                break;
            default:
                return;
        }
        setVisibility(8);
        HyUtils.a(MiAntiSDK.f(), 0L, str, new HyUtils.b() { // from class: com.xiaomi.gamecenter.sdk.ui.actlayout.ViewSelectLoginMethod.4
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.gamecenter.sdk.utils.HyUtils.b
            public void a() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1383, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                ViewSelectLoginMethod.a(ViewSelectLoginMethod.this, i);
            }

            @Override // com.xiaomi.gamecenter.sdk.utils.HyUtils.b
            public void b() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1384, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                ViewSelectLoginMethod.this.setVisibility(0);
            }

            @Override // com.xiaomi.gamecenter.sdk.utils.HyUtils.b
            public void c() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1385, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                ViewSelectLoginMethod.a(ViewSelectLoginMethod.this, -102);
            }
        });
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public void a(int i, int i2, Intent intent) {
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public void a(Configuration configuration) {
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public RelativeLayout.LayoutParams b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1373, new Class[0], RelativeLayout.LayoutParams.class);
        if (patchProxyResultProxy.isSupported) {
            return (RelativeLayout.LayoutParams) patchProxyResultProxy.result;
        }
        this.b.setBackgroundColor(1342177280);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
        layoutParams.addRule(13);
        return layoutParams;
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public void c() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1372, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        this.c.setVisibility(8);
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public View d() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1374, new Class[0], View.class);
        if (patchProxyResultProxy.isSupported) {
            return (View) patchProxyResultProxy.result;
        }
        LinearLayout linearLayout = new LinearLayout(getContext());
        linearLayout.setGravity(17);
        linearLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        View viewInflate = LayoutInflater.from(getContext()).inflate(ResourceUtils.f(getContext(), "mio_login"), (ViewGroup) null);
        viewInflate.setVisibility(0);
        ((ImageView) viewInflate.findViewById(ResourceUtils.d(getContext(), "wechat_account_icon"))).setImageResource(ResourceUtils.c(getContext(), "mio_login_third_account_wechat_disable"));
        this.i = (RelativeLayout) viewInflate.findViewById(ResourceUtils.d(getContext(), "mi_account_layout"));
        this.j = (RelativeLayout) viewInflate.findViewById(ResourceUtils.d(getContext(), "wechat_account_layout"));
        this.k = (RelativeLayout) viewInflate.findViewById(ResourceUtils.d(getContext(), "qq_account_layout"));
        this.l = (RelativeLayout) viewInflate.findViewById(ResourceUtils.d(getContext(), "weibo_account_layout"));
        this.m = (TextView) viewInflate.findViewById(ResourceUtils.d(getContext(), "info_text"));
        this.n = (TextView) viewInflate.findViewById(ResourceUtils.d(getContext(), "version_text"));
        viewInflate.findViewById(ResourceUtils.d(getContext(), "wechat_account_icon_text")).setAlpha(0.4f);
        viewInflate.findViewById(ResourceUtils.d(getContext(), "weibo_account_icon_text")).setAlpha(0.4f);
        TextView textView = (TextView) viewInflate.findViewById(ResourceUtils.d(getContext(), "wechat_account_last_login"));
        TextView textView2 = (TextView) viewInflate.findViewById(ResourceUtils.d(getContext(), "mi_account_last_login"));
        TextView textView3 = (TextView) viewInflate.findViewById(ResourceUtils.d(getContext(), "qq_account_last_login"));
        this.n.setText(BuildConfig.m);
        this.m.setOnClickListener(this);
        this.i.setOnClickListener(this);
        this.j.setOnClickListener(this);
        this.k.setOnClickListener(this);
        this.k.setAlpha(0.4f);
        this.l.setOnClickListener(this);
        AccountType accountTypeE = PackgeInfoHelper.a().e(this.h.getAppId());
        if (accountTypeE == AccountType.AccountType_MI) {
            textView2.setVisibility(0);
            textView3.setVisibility(4);
        } else {
            if (accountTypeE != AccountType.AccountType_QQ) {
                if (accountTypeE == AccountType.AccountType_WX) {
                    textView2.setVisibility(4);
                    textView3.setVisibility(4);
                    textView.setVisibility(0);
                }
                linearLayout.addView(viewInflate, layoutParams);
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eo).build());
                Logger.e(s, "ViewSelectLoginMethod init_child_body 结束");
                return linearLayout;
            }
            textView2.setVisibility(4);
            textView3.setVisibility(0);
        }
        textView.setVisibility(4);
        linearLayout.addView(viewInflate, layoutParams);
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eo).build());
        Logger.e(s, "ViewSelectLoginMethod init_child_body 结束");
        return linearLayout;
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public void e() {
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public void f() {
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1377, new Class[]{View.class}, Void.TYPE).isSupported) {
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        long j = this.t;
        if (j <= 0 || jCurrentTimeMillis - j >= 500) {
            this.t = jCurrentTimeMillis;
            int id = view.getId();
            if (this.i.getId() == id) {
                d(MiErrorCode.MI_XIAOMI_SELECT_ACCOUNT_MI);
                return;
            }
            if (this.k.getId() == id) {
                e(MiErrorCode.MI_XIAOMI_SELECT_ACCOUNT_QQ_WITH_RE_LOGIN);
                return;
            }
            if (this.j.getId() == id) {
                e(MiErrorCode.MI_XIAOMI_SELECT_ACCOUNT_WX_WITH_RE_LOGIN);
                return;
            }
            if (this.l.getId() == id) {
                e(MiErrorCode.MI_XIAOMI_SELECT_ACCOUNT_WB_WITH_RE_LOGIN);
                return;
            }
            if (this.m.getId() == id) {
                long jCurrentTimeMillis2 = System.currentTimeMillis();
                long j2 = this.r;
                if (j2 > 4 && jCurrentTimeMillis2 - this.q < 5000) {
                    this.n.setVisibility(0);
                } else if (jCurrentTimeMillis2 - this.q <= 5000) {
                    this.r = j2 + 1;
                } else {
                    this.q = jCurrentTimeMillis2;
                    this.r = 1L;
                }
            }
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout, android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i), keyEvent}, this, changeQuickRedirect, false, 1376, new Class[]{Integer.TYPE, KeyEvent.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (i != 4) {
            return false;
        }
        Logger.e(s, "ViewSelectLoginMethod keyEvent back");
        AlertDialog.Builder builder = new AlertDialog.Builder(getContext());
        View viewInflate = LayoutInflater.from(getContext()).inflate(ResourceUtils.f(getContext(), "mio_dialog_cancel_login"), (ViewGroup) null);
        Button button = (Button) viewInflate.findViewById(ResourceUtils.d(getContext(), "btn_close"));
        Button button2 = (Button) viewInflate.findViewById(ResourceUtils.d(getContext(), "btn_left"));
        Button button3 = (Button) viewInflate.findViewById(ResourceUtils.d(getContext(), "btn_right"));
        final AlertDialog alertDialogCreate = builder.create();
        alertDialogCreate.show();
        alertDialogCreate.getWindow().setContentView(viewInflate);
        alertDialogCreate.getWindow().setGravity(17);
        alertDialogCreate.setCancelable(false);
        alertDialogCreate.setCanceledOnTouchOutside(false);
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.actlayout.ViewSelectLoginMethod.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1380, new Class[]{View.class}, Void.TYPE).isSupported) {
                    return;
                }
                alertDialogCreate.dismiss();
            }
        });
        button3.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.actlayout.ViewSelectLoginMethod.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1381, new Class[]{View.class}, Void.TYPE).isSupported) {
                    return;
                }
                alertDialogCreate.dismiss();
                ViewSelectLoginMethod.a(ViewSelectLoginMethod.this, 11);
            }
        });
        button.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.actlayout.ViewSelectLoginMethod.3
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1382, new Class[]{View.class}, Void.TYPE).isSupported) {
                    return;
                }
                alertDialogCreate.dismiss();
            }
        });
        return true;
    }
}
