package com.xiaomi.gamecenter.sdk.ui.actlayout;

import android.animation.ObjectAnimator;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.LinearInterpolator;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.alipay.sdk.m.u.b;
import com.xiaomi.gamecenter.sdk.MiErrorCode;
import com.xiaomi.gamecenter.sdk.entry.Image;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.milink.MilinkAccount;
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
import com.xiaomi.gamecenter.sdk.utils.imgLoader.ImgTransCircle;
import com.xiaomi.gamecenter.sdk.utils.imgLoader.c;

/* JADX INFO: loaded from: classes3.dex */
public class ViewSelectAccount extends MiLayout implements View.OnClickListener {
    public static ChangeQuickRedirect changeQuickRedirect = null;
    public static final int i = 10000;
    public static final int j = 20000;
    public static final int k = 30000;
    public static final int l = 40000;
    private static final String t = "MiGameSDK";
    private View m;
    private Button n;
    private TextView o;
    private ImageView p;
    private ObjectAnimator q;
    private ImgTransCircle r;
    private ImageView s;
    private Handler u;

    public ViewSelectAccount(Context context, Intent intent) {
        super(context, intent);
        this.u = new Handler(Looper.myLooper()) { // from class: com.xiaomi.gamecenter.sdk.ui.actlayout.ViewSelectAccount.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.os.Handler
            public void dispatchMessage(Message message) {
                if (PatchProxy.proxy(new Object[]{message}, this, changeQuickRedirect, false, 1370, new Class[]{Message.class}, Void.TYPE).isSupported) {
                    return;
                }
                int i2 = message.what;
                if (i2 == 10000) {
                    Logger.e(ViewSelectAccount.t, "ViewSelectAccount dispatchMessage:10000");
                    ViewSelectAccount.this.h();
                    ViewSelectAccount.a(ViewSelectAccount.this, ((Integer) message.obj).intValue());
                    return;
                }
                if (i2 == 20000) {
                    Logger.e(ViewSelectAccount.t, "ViewSelectAccount dispatchMessage:20000");
                    ViewSelectAccount.this.h();
                    DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.du).build());
                    ViewSelectAccount.b(ViewSelectAccount.this, MiErrorCode.MI_XIAOMI_AUTO_LOGIN);
                    return;
                }
                if (i2 == 30000) {
                    Logger.e(ViewSelectAccount.t, "ViewSelectAccount dispatchMessage:30000");
                    String str = (String) message.obj;
                    if (TextUtils.isEmpty(str) || ViewSelectAccount.this.o == null) {
                        return;
                    }
                    ViewSelectAccount.this.o.setText(str);
                    return;
                }
                if (i2 != 40000) {
                    return;
                }
                Logger.e(ViewSelectAccount.t, "ViewSelectAccount dispatchMessage:40000");
                String str2 = (String) message.obj;
                AccountType accountTypeE = PackgeInfoHelper.a().e(ViewSelectAccount.this.h.getAppId());
                if (TextUtils.isEmpty(str2) || !ViewSelectAccount.c(ViewSelectAccount.this)) {
                    return;
                }
                if (ViewSelectAccount.this.r == null) {
                    ViewSelectAccount.this.r = new ImgTransCircle();
                }
                if (accountTypeE == AccountType.AccountType_QQ) {
                    c.a().a(ViewSelectAccount.this.getContext(), Image.get(str2)).a(ViewSelectAccount.this.s).a(ResourceUtils.d(ViewSelectAccount.this.getContext(), "mio_login_wait_default_icon")).a().b();
                } else {
                    c.a().a(ViewSelectAccount.this.getContext(), Image.get(str2)).a(ViewSelectAccount.this.s).a(ResourceUtils.d(ViewSelectAccount.this.getContext(), "mio_login_wait_default_icon")).b();
                }
            }
        };
        if (getDataAction() == null) {
            e(MiErrorCode.MI_XIAOMI_AUTO_LOGIN);
            return;
        }
        g();
        i();
        this.u.sendEmptyMessageDelayed(20000, b.a);
    }

    static /* synthetic */ void a(ViewSelectAccount viewSelectAccount, int i2) {
        if (PatchProxy.proxy(new Object[]{viewSelectAccount, new Integer(i2)}, null, changeQuickRedirect, true, 1367, new Class[]{ViewSelectAccount.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        viewSelectAccount.d(i2);
    }

    static /* synthetic */ void b(ViewSelectAccount viewSelectAccount, int i2) {
        if (PatchProxy.proxy(new Object[]{viewSelectAccount, new Integer(i2)}, null, changeQuickRedirect, true, 1368, new Class[]{ViewSelectAccount.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        viewSelectAccount.e(i2);
    }

    static /* synthetic */ boolean c(ViewSelectAccount viewSelectAccount) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{viewSelectAccount}, null, changeQuickRedirect, true, 1369, new Class[]{ViewSelectAccount.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : viewSelectAccount.j();
    }

    private void d(int i2) {
        if (PatchProxy.proxy(new Object[]{new Integer(i2)}, this, changeQuickRedirect, false, 1361, new Class[]{Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        a(ActionTransfor.ActionResult.ACTION_OK, i2);
        a(getContext());
    }

    private void e(int i2) {
        if (PatchProxy.proxy(new Object[]{new Integer(i2)}, this, changeQuickRedirect, false, 1362, new Class[]{Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        Handler handler = this.u;
        handler.sendMessage(handler.obtainMessage(10000, Integer.valueOf(i2)));
    }

    private void i() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1360, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        HyUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.actlayout.ViewSelectAccount.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1371, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                AccountType accountTypeE = PackgeInfoHelper.a().e(ViewSelectAccount.this.h.getAppId());
                MilinkAccount milinkAccountA = MilinkAccount.a(accountTypeE);
                String str = "请稍等";
                if (milinkAccountA != null) {
                    String strG = milinkAccountA.g();
                    String strH = milinkAccountA.h();
                    if (ViewSelectAccount.this.u != null) {
                        ViewSelectAccount.this.u.sendMessage(ViewSelectAccount.this.u.obtainMessage(ViewSelectAccount.l, strH));
                    }
                    if (!TextUtils.isEmpty(strG)) {
                        str = strG;
                    } else if (accountTypeE == AccountType.AccountType_MI) {
                        str = "小米用户";
                    } else if (accountTypeE == AccountType.AccountType_QQ) {
                        str = "QQ用户";
                    } else if (accountTypeE == AccountType.AccountType_WX) {
                        str = "微信用户";
                    }
                }
                Logger.e(ViewSelectAccount.t, "ViewSelectAccount setUserNameAndHeadImg:" + str);
                if (ViewSelectAccount.this.u != null) {
                    ViewSelectAccount.this.u.sendMessage(ViewSelectAccount.this.u.obtainMessage(30000, str));
                }
            }
        });
    }

    private boolean j() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1366, new Class[0], Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        try {
            Class.forName("com.bumptech.glide.Glide");
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public void a(int i2, int i3, Intent intent) {
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public void a(Configuration configuration) {
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public RelativeLayout.LayoutParams b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1358, new Class[0], RelativeLayout.LayoutParams.class);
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
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1357, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        this.c.setVisibility(8);
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public View d() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1359, new Class[0], View.class);
        if (patchProxyResultProxy.isSupported) {
            return (View) patchProxyResultProxy.result;
        }
        LinearLayout linearLayout = new LinearLayout(getContext());
        linearLayout.setGravity(17);
        linearLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
        View viewInflate = LayoutInflater.from(getContext()).inflate(ResourceUtils.f(getContext(), "mio_auto_login"), (ViewGroup) null);
        this.m = viewInflate;
        viewInflate.setVisibility(0);
        this.n = (Button) this.m.findViewById(ResourceUtils.d(getContext(), "login_wait_change_btn"));
        this.o = (TextView) this.m.findViewById(ResourceUtils.d(getContext(), "login_wait_username"));
        this.n.setOnClickListener(this);
        this.p = (ImageView) this.m.findViewById(ResourceUtils.d(getContext(), "login_wait_loading"));
        this.s = (ImageView) this.m.findViewById(ResourceUtils.d(getContext(), "login_wait_icon"));
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(this.p, "rotation", 0.0f, 719.0f);
        this.q = objectAnimatorOfFloat;
        objectAnimatorOfFloat.setDuration(1600L);
        this.q.setRepeatCount(-1);
        this.q.setInterpolator(new LinearInterpolator());
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.gravity = 48;
        linearLayout.addView(this.m, layoutParams);
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dt).build());
        Logger.e(t, "ViewSelectAccount init_child_body 结束");
        return linearLayout;
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public void e() {
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public void f() {
    }

    public void g() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1364, new Class[0], Void.TYPE).isSupported || this.p == null) {
            return;
        }
        this.q.start();
    }

    public void h() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1365, new Class[0], Void.TYPE).isSupported || this.p == null) {
            return;
        }
        this.q.cancel();
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1363, new Class[]{View.class}, Void.TYPE).isSupported) {
            return;
        }
        int id = view.getId();
        Button button = this.n;
        if (button != null && id == button.getId()) {
            this.u.removeMessages(20000);
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dv).build());
            e(MiErrorCode.MI_XIAOMI_CHANGE_LOCAL_ACCOUNT);
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout, android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i2, KeyEvent keyEvent) {
        return false;
    }
}
