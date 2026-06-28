package com.xiaomi.gamecenter.sdk.ui.actlayout;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.ProgressDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.res.Configuration;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.Toast;
import com.bantu.trssgshz.BuildConfig;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener;
import com.xiaomi.gamecenter.sdk.anti.MiAntiConstants;
import com.xiaomi.gamecenter.sdk.entry.MiAccountInfo;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.milink.AutoLoginForSDK;
import com.xiaomi.gamecenter.sdk.milink.LoginEvent;
import com.xiaomi.gamecenter.sdk.milink.LoginForSDK;
import com.xiaomi.gamecenter.sdk.milink.MilinkAccount;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.ui.ActionTransferUtils;
import com.xiaomi.gamecenter.sdk.ui.ActionTransfor;
import com.xiaomi.gamecenter.sdk.ui.MiAlertDialog;
import com.xiaomi.gamecenter.sdk.ui.MiClassKey;
import com.xiaomi.gamecenter.sdk.ui.MiLayout;
import com.xiaomi.gamecenter.sdk.ui.MiProgressDialog;
import com.xiaomi.gamecenter.sdk.ui.b;
import com.xiaomi.gamecenter.sdk.ui.notice.utils.ResourceUtil;
import com.xiaomi.gamecenter.sdk.utils.AccountType;
import com.xiaomi.gamecenter.sdk.utils.HyUtils;
import com.xiaomi.gamecenter.sdk.utils.PackgeInfoHelper;
import com.xiaomi.gamecenter.sdk.utils.ReporterUtils;
import com.xiaomi.gamecenter.sdk.verifyid.VerifyActionType;
import com.xiaomi.gamecenter.sdk.verifyid.VerifyID;
import com.xiaomi.gamecenter.sdk.web.e;
import com.xiaomi.gamecenter.sdk.weblogin.WebLogin;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ViewLoginLayout extends MiLayout implements b {
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static final int l = 20000;
    private static final int m = 20001;
    private static final int n = 20002;
    private static final int o = 20003;
    private static final int p = 30001;
    private static final int q = 40000;
    private static final int r = 50000;
    private static final int s = 50001;
    private static final int t = 60000;
    private static final String u = "MiGameSDK";
    private AlertDialog i;
    private MiAppEntry j;
    private ProgressDialog k;
    private ServiceConnection v;
    private Handler w;

    public class WebLoginListenerImpl implements e {
        public static ChangeQuickRedirect changeQuickRedirect;
        b a;
        AccountType b;
        int c;

        public WebLoginListenerImpl(b bVar, AccountType accountType, int i) {
            this.a = bVar;
            this.b = accountType;
            this.c = i;
        }

        @Override // com.xiaomi.gamecenter.sdk.web.e
        public void a() {
            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1355, new Class[0], Void.TYPE).isSupported || ViewLoginLayout.this.w == null) {
                return;
            }
            ViewLoginLayout.this.w.sendMessage(ViewLoginLayout.this.w.obtainMessage(ViewLoginLayout.n));
        }

        @Override // com.xiaomi.gamecenter.sdk.web.e
        public void a(String str) {
            OneTrackNumBean.Builder builder;
            int i;
            if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1353, new Class[]{String.class}, Void.TYPE).isSupported) {
                return;
            }
            Logger.e(ViewLoginLayout.u, "WebLoginListenerImpl onError:" + str);
            if (ViewLoginLayout.this.w != null) {
                ViewLoginLayout.this.w.sendMessage(ViewLoginLayout.this.w.obtainMessage(40000, "第三方登录出现异常"));
            }
            if (AccountType.AccountType_QQ != this.b) {
                if (AccountType.AccountType_MI == this.b) {
                    builder = new OneTrackNumBean.Builder();
                    i = SDefine.gf;
                }
                ViewLoginLayout.a(ViewLoginLayout.this, ActionTransfor.ActionResult.ACTION_OK, -102);
                MiLayout.a(ViewLoginLayout.this.a);
            }
            builder = new OneTrackNumBean.Builder();
            i = SDefine.gh;
            DataCollectFactory.trackNum(builder.num(i).build());
            ViewLoginLayout.a(ViewLoginLayout.this, ActionTransfor.ActionResult.ACTION_OK, -102);
            MiLayout.a(ViewLoginLayout.this.a);
        }

        @Override // com.xiaomi.gamecenter.sdk.web.e
        public void a(String str, String str2, String str3, String str4) {
            OneTrackNumBean.Builder builder;
            int i;
            if (PatchProxy.proxy(new Object[]{str, str2, str3, str4}, this, changeQuickRedirect, false, 1356, new Class[]{String.class, String.class, String.class, String.class}, Void.TYPE).isSupported) {
                return;
            }
            Logger.e(ViewLoginLayout.u, "WebLoginListenerImpl onSuccess");
            if (ViewLoginLayout.this.w != null) {
                ViewLoginLayout.this.w.sendMessage(ViewLoginLayout.this.w.obtainMessage(ViewLoginLayout.m, "正在登录..."));
            }
            LoginEvent.OAuthResultEvent oAuthResultEvent = new LoginEvent.OAuthResultEvent(this.c, str3, null, str4, str, str2, false, this.b);
            if (AccountType.AccountType_QQ != this.b) {
                if (AccountType.AccountType_MI == this.b) {
                    builder = new OneTrackNumBean.Builder();
                    i = SDefine.eh;
                }
                new LoginForSDK(ViewLoginLayout.this.getContext(), this.a, oAuthResultEvent, ViewLoginLayout.this.j);
            }
            builder = new OneTrackNumBean.Builder();
            i = SDefine.ek;
            DataCollectFactory.trackNum(builder.num(i).build());
            new LoginForSDK(ViewLoginLayout.this.getContext(), this.a, oAuthResultEvent, ViewLoginLayout.this.j);
        }

        @Override // com.xiaomi.gamecenter.sdk.web.e
        public void b(String str) {
            OneTrackNumBean.Builder builder;
            int i;
            if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1354, new Class[]{String.class}, Void.TYPE).isSupported) {
                return;
            }
            Logger.e(ViewLoginLayout.u, "WebLoginListenerImpl onCancel:" + str);
            if (AccountType.AccountType_QQ != this.b) {
                if (AccountType.AccountType_MI == this.b) {
                    builder = new OneTrackNumBean.Builder();
                    i = 15;
                }
                ViewLoginLayout.c(ViewLoginLayout.this);
            }
            builder = new OneTrackNumBean.Builder();
            i = 14;
            DataCollectFactory.trackNum(builder.num(i).build());
            ViewLoginLayout.c(ViewLoginLayout.this);
        }
    }

    public ViewLoginLayout(Context context, Intent intent) {
        super(context, intent);
        this.v = null;
        this.w = new Handler(Looper.getMainLooper()) { // from class: com.xiaomi.gamecenter.sdk.ui.actlayout.ViewLoginLayout.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.os.Handler
            public void dispatchMessage(Message message) {
                OneTrackNumBean.Builder builderNum;
                String str;
                String strOptString;
                String strOptString2;
                if (PatchProxy.proxy(new Object[]{message}, this, changeQuickRedirect, false, 1342, new Class[]{Message.class}, Void.TYPE).isSupported) {
                    return;
                }
                switch (message.what) {
                    case 20000:
                        ViewLoginLayout.e(ViewLoginLayout.this);
                        String str2 = (String) message.obj;
                        ViewLoginLayout.a(ViewLoginLayout.this, "异常信息:" + str2 + "\nindex:" + ReporterUtils.getsIndex(), -1);
                        break;
                    case ViewLoginLayout.m /* 20001 */:
                        ViewLoginLayout.e(ViewLoginLayout.this);
                        ViewLoginLayout.this.d((String) message.obj);
                        break;
                    case ViewLoginLayout.n /* 20002 */:
                        ViewLoginLayout.e(ViewLoginLayout.this);
                        break;
                    case ViewLoginLayout.o /* 20003 */:
                        ViewLoginLayout.e(ViewLoginLayout.this);
                        String str3 = (String) message.obj;
                        int i = message.arg1;
                        ViewLoginLayout.a(ViewLoginLayout.this, "异常信息:" + str3 + "\nindex:" + ReporterUtils.getsIndex(), -1);
                        break;
                    case 30001:
                        ViewLoginLayout.e(ViewLoginLayout.this);
                        try {
                            JSONObject jSONObject = new JSONObject((String) message.obj);
                            final long j = jSONObject.getLong("uid");
                            final long j2 = jSONObject.getLong("openId");
                            final String string = jSONObject.getString("openSession");
                            final int i2 = jSONObject.getInt("accountType");
                            if (ViewLoginLayout.this.w != null) {
                                ViewLoginLayout.this.w.sendMessage(ViewLoginLayout.this.w.obtainMessage(ViewLoginLayout.m, "正在检查实名认证..."));
                            }
                            new VerifyID((Activity) ViewLoginLayout.this.getContext(), ViewLoginLayout.this.h.getAppId(), "login", String.valueOf(j), string, String.valueOf(j2)).a(new OnRealNameVerifyProcessListener() { // from class: com.xiaomi.gamecenter.sdk.ui.actlayout.ViewLoginLayout.1.1
                                public static ChangeQuickRedirect changeQuickRedirect;

                                @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
                                public void closeProgress() {
                                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1345, new Class[0], Void.TYPE).isSupported) {
                                        return;
                                    }
                                    ViewLoginLayout.e(ViewLoginLayout.this);
                                }

                                @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
                                public void onFailure() {
                                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1343, new Class[0], Void.TYPE).isSupported) {
                                        return;
                                    }
                                    if (ViewLoginLayout.this.w != null) {
                                        ViewLoginLayout.this.w.sendMessage(ViewLoginLayout.this.w.obtainMessage(40000, "实名认证出现异常"));
                                    }
                                    ViewLoginLayout.b(ViewLoginLayout.this, ActionTransfor.ActionResult.ACTION_OK, -102);
                                    MiLayout.a(ViewLoginLayout.this.a);
                                }

                                @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
                                public void onSuccess() {
                                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1344, new Class[0], Void.TYPE).isSupported) {
                                        return;
                                    }
                                    ViewLoginLayout.a(ViewLoginLayout.this, j2, string, i2, j);
                                }
                            });
                        } catch (JSONException unused) {
                            return;
                        }
                        break;
                    case 40000:
                        String str4 = (String) message.obj;
                        Logger.e("MIO-showTipToast", " msg:" + str4);
                        Toast.makeText(ViewLoginLayout.this.getContext(), str4, 0).show();
                        break;
                    case ViewLoginLayout.r /* 50000 */:
                        ViewLoginLayout.e(ViewLoginLayout.this);
                        int i3 = message.arg1;
                        Logger.e(ViewLoginLayout.u, "startLogin method:" + i3);
                        if (i3 == 40001) {
                            ViewLoginLayout.this.d("载入中...");
                            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dY).build());
                            WebLogin webLogin = new WebLogin((Activity) ViewLoginLayout.this.getContext(), AccountType.AccountType_MI);
                            ViewLoginLayout viewLoginLayout = ViewLoginLayout.this;
                            webLogin.a(viewLoginLayout.new WebLoginListenerImpl(viewLoginLayout, AccountType.AccountType_MI, 4));
                        } else if (i3 == 40002) {
                            ViewLoginLayout.this.d("载入中...");
                            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eb).build());
                            WebLogin webLogin2 = new WebLogin((Activity) ViewLoginLayout.this.getContext(), AccountType.AccountType_QQ);
                            ViewLoginLayout viewLoginLayout2 = ViewLoginLayout.this;
                            webLogin2.a(viewLoginLayout2.new WebLoginListenerImpl(viewLoginLayout2, AccountType.AccountType_QQ, 201));
                        } else if (i3 == 11) {
                            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(11).build());
                            ViewLoginLayout.e(ViewLoginLayout.this);
                            ViewLoginLayout.c(ViewLoginLayout.this, ActionTransfor.ActionResult.ACTION_OK, -12);
                            MiLayout.a(ViewLoginLayout.this.a);
                        } else if (i3 == 50003) {
                            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eW).build());
                            ViewLoginLayout.e(ViewLoginLayout.this);
                            ViewLoginLayout.d(ViewLoginLayout.this, ActionTransfor.ActionResult.ACTION_OK, -15);
                            MiLayout.a(ViewLoginLayout.this.a);
                        } else if (i3 == 50004) {
                            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eW).build());
                            ViewLoginLayout.e(ViewLoginLayout.this);
                            ViewLoginLayout.e(ViewLoginLayout.this, ActionTransfor.ActionResult.ACTION_OK, -16);
                            MiLayout.a(ViewLoginLayout.this.a);
                        } else if (i3 != 50002) {
                            ViewLoginLayout.e(ViewLoginLayout.this);
                            ViewLoginLayout.g(ViewLoginLayout.this, ActionTransfor.ActionResult.ACTION_OK, -102);
                            MiLayout.a(ViewLoginLayout.this.a);
                        } else {
                            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eW).build());
                            ViewLoginLayout.e(ViewLoginLayout.this);
                            ViewLoginLayout.f(ViewLoginLayout.this, ActionTransfor.ActionResult.ACTION_OK, -17);
                            MiLayout.a(ViewLoginLayout.this.a);
                        }
                        break;
                    case ViewLoginLayout.s /* 50001 */:
                        ViewLoginLayout.e(ViewLoginLayout.this);
                        int i4 = message.arg1;
                        if (i4 == 30001) {
                            ViewLoginLayout.this.d("载入中...");
                            AccountType accountTypeE = PackgeInfoHelper.a().e(ViewLoginLayout.this.h.getAppId());
                            if (accountTypeE == AccountType.AccountType_MI) {
                                builderNum = new OneTrackNumBean.Builder().num(SDefine.dY);
                            } else if (accountTypeE != AccountType.AccountType_QQ) {
                                if (accountTypeE == AccountType.AccountType_WX) {
                                    builderNum = new OneTrackNumBean.Builder().num(SDefine.dZ);
                                }
                                Context context2 = ViewLoginLayout.this.getContext();
                                ViewLoginLayout viewLoginLayout3 = ViewLoginLayout.this;
                                new AutoLoginForSDK(context2, viewLoginLayout3, viewLoginLayout3.j);
                            } else {
                                builderNum = new OneTrackNumBean.Builder().num(SDefine.eb);
                            }
                            DataCollectFactory.trackNum(builderNum.build());
                            Context context22 = ViewLoginLayout.this.getContext();
                            ViewLoginLayout viewLoginLayout32 = ViewLoginLayout.this;
                            new AutoLoginForSDK(context22, viewLoginLayout32, viewLoginLayout32.j);
                            break;
                        } else if (i4 != 30002) {
                            ViewLoginLayout.h(ViewLoginLayout.this, ActionTransfor.ActionResult.ACTION_OK, -102);
                            MiLayout.a(ViewLoginLayout.this.a);
                        } else {
                            ViewLoginLayout.c(ViewLoginLayout.this);
                        }
                        break;
                    case 60000:
                        int i5 = message.arg1;
                        if (i5 != 8003) {
                            if (!com.xiaomi.gamecenter.sdk.anti.ui.b.a().b()) {
                                com.xiaomi.gamecenter.sdk.anti.ui.b.a().a(ViewLoginLayout.this.a);
                            }
                            int iC = ResourceUtil.c(ViewLoginLayout.this.a, "anti_addiction_milk");
                            String str5 = MiAntiConstants.h;
                            String str6 = (String) message.obj;
                            if (i5 == 8004) {
                                iC = ResourceUtil.c(ViewLoginLayout.this.a, "anti_addiction_tree");
                                str = "好好休息,才能健康成长哦";
                            } else {
                                str = "请您休息一下，注意保护眼睛哦";
                            }
                            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dW).build());
                            com.xiaomi.gamecenter.sdk.anti.ui.b.a().a(ViewLoginLayout.this.a.getPackageName(), iC, str, str6, str5, 2, false, BuildConfig.FLAVOR, 0L);
                        } else {
                            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dX).build());
                            String strOptString3 = null;
                            try {
                                JSONObject jSONObject2 = new JSONObject((String) message.obj);
                                strOptString2 = jSONObject2.optString("uid");
                                try {
                                    strOptString = jSONObject2.optString("openId");
                                    try {
                                        strOptString3 = jSONObject2.optString("openSession");
                                        break;
                                    } catch (JSONException unused2) {
                                    }
                                } catch (JSONException unused3) {
                                    strOptString = null;
                                }
                            } catch (JSONException unused4) {
                                strOptString = null;
                                strOptString2 = null;
                            }
                            String str7 = strOptString3;
                            String str8 = strOptString;
                            String str9 = strOptString2;
                            if (TextUtils.isEmpty(str9) || TextUtils.isEmpty(str8)) {
                                ViewLoginLayout.i(ViewLoginLayout.this, ActionTransfor.ActionResult.ACTION_OK, -102);
                                MiLayout.a(ViewLoginLayout.this.a);
                            } else {
                                VerifyID.a(ViewLoginLayout.this.a, null, VerifyActionType.h, 404, str9, str8, str7, new OnRealNameVerifyProcessListener() { // from class: com.xiaomi.gamecenter.sdk.ui.actlayout.ViewLoginLayout.1.2
                                    public static ChangeQuickRedirect changeQuickRedirect;

                                    @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
                                    public void closeProgress() {
                                    }

                                    @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
                                    public void onFailure() {
                                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1347, new Class[0], Void.TYPE).isSupported) {
                                            return;
                                        }
                                        ViewLoginLayout.j(ViewLoginLayout.this, ActionTransfor.ActionResult.ACTION_OK, -102);
                                        MiLayout.a(ViewLoginLayout.this.a);
                                    }

                                    @Override // com.xiaomi.gamecenter.sdk.OnRealNameVerifyProcessListener
                                    public void onSuccess() {
                                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1346, new Class[0], Void.TYPE).isSupported) {
                                            return;
                                        }
                                        ViewLoginLayout.q(ViewLoginLayout.this);
                                    }
                                });
                            }
                        }
                        break;
                    default:
                        ViewLoginLayout.e(ViewLoginLayout.this);
                        ViewLoginLayout.k(ViewLoginLayout.this, ActionTransfor.ActionResult.ACTION_OK, -102);
                        MiLayout.a(ViewLoginLayout.this.a);
                        break;
                }
            }
        };
        if (getDataAction() == null) {
            a(ActionTransfor.ActionResult.ACTION_OK, -102);
            a(getContext());
        }
        this.j = new MiAppEntry(this.h);
        PackgeInfoHelper.a().a(this.j);
        if (h()) {
            return;
        }
        g();
    }

    private int a(Activity activity) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{activity}, this, changeQuickRedirect, false, 1310, new Class[]{Activity.class}, Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        final byte[] bArr = new byte[0];
        final ActionTransfor.DataAction dataAction = new ActionTransfor.DataAction();
        ActionTransferUtils.a(activity, MiClassKey.b, dataAction, new ActionTransfor.a() { // from class: com.xiaomi.gamecenter.sdk.ui.actlayout.ViewLoginLayout.4
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.gamecenter.sdk.ui.ActionTransfor.a
            public void a(ActionTransfor.DataAction dataAction2) {
                if (PatchProxy.proxy(new Object[]{dataAction2}, this, changeQuickRedirect, false, 1350, new Class[]{ActionTransfor.DataAction.class}, Void.TYPE).isSupported) {
                    return;
                }
                dataAction.a(dataAction2);
                synchronized (bArr) {
                    bArr.notifyAll();
                }
            }
        }, true);
        synchronized (bArr) {
            try {
                bArr.wait();
            } catch (Exception unused) {
            }
        }
        return dataAction.d;
    }

    static /* synthetic */ int a(ViewLoginLayout viewLoginLayout, Activity activity) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{viewLoginLayout, activity}, null, changeQuickRedirect, true, 1339, new Class[]{ViewLoginLayout.class, Activity.class}, Integer.TYPE);
        return patchProxyResultProxy.isSupported ? ((Integer) patchProxyResultProxy.result).intValue() : viewLoginLayout.b(activity);
    }

    private void a(long j, String str, int i, long j2) {
        Object[] objArr = {new Long(j), str, new Integer(i), new Long(j2)};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Long.TYPE;
        if (PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 1314, new Class[]{cls, String.class, Integer.TYPE, cls}, Void.TYPE).isSupported) {
            return;
        }
        if (TextUtils.isEmpty(str)) {
            d(-102);
            return;
        }
        MiAccountInfo miAccountInfo = new MiAccountInfo(j, str, null);
        getDataAction().c.setClassLoader(MiAccountInfo.class.getClassLoader());
        getDataAction().c.putParcelable("account", miAccountInfo);
        getDataAction().c.putInt("accountType", i);
        getDataAction().c.putLong("uid", j2);
        a(ActionTransfor.ActionResult.ACTION_OK, 0);
        a(getContext());
    }

    static /* synthetic */ void a(ViewLoginLayout viewLoginLayout, int i) {
        if (PatchProxy.proxy(new Object[]{viewLoginLayout, new Integer(i)}, null, changeQuickRedirect, true, 1341, new Class[]{ViewLoginLayout.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        viewLoginLayout.d(i);
    }

    static /* synthetic */ void a(ViewLoginLayout viewLoginLayout, long j, String str, int i, long j2) {
        Object[] objArr = {viewLoginLayout, new Long(j), str, new Integer(i), new Long(j2)};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Long.TYPE;
        if (PatchProxy.proxy(objArr, null, changeQuickRedirect2, true, 1328, new Class[]{ViewLoginLayout.class, cls, String.class, Integer.TYPE, cls}, Void.TYPE).isSupported) {
            return;
        }
        viewLoginLayout.a(j, str, i, j2);
    }

    static /* synthetic */ void a(ViewLoginLayout viewLoginLayout, ActionTransfor.ActionResult actionResult, int i) {
        if (PatchProxy.proxy(new Object[]{viewLoginLayout, actionResult, new Integer(i)}, null, changeQuickRedirect, true, 1323, new Class[]{ViewLoginLayout.class, ActionTransfor.ActionResult.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        viewLoginLayout.a(actionResult, i);
    }

    static /* synthetic */ void a(ViewLoginLayout viewLoginLayout, String str, int i) {
        if (PatchProxy.proxy(new Object[]{viewLoginLayout, str, new Integer(i)}, null, changeQuickRedirect, true, 1326, new Class[]{ViewLoginLayout.class, String.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        viewLoginLayout.c(str, i);
    }

    private int b(Activity activity) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{activity}, this, changeQuickRedirect, false, 1311, new Class[]{Activity.class}, Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        final byte[] bArr = new byte[0];
        final ActionTransfor.DataAction dataAction = new ActionTransfor.DataAction();
        ActionTransferUtils.a(activity, MiClassKey.c, dataAction, new ActionTransfor.a() { // from class: com.xiaomi.gamecenter.sdk.ui.actlayout.ViewLoginLayout.5
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.gamecenter.sdk.ui.ActionTransfor.a
            public void a(ActionTransfor.DataAction dataAction2) {
                if (PatchProxy.proxy(new Object[]{dataAction2}, this, changeQuickRedirect, false, 1351, new Class[]{ActionTransfor.DataAction.class}, Void.TYPE).isSupported) {
                    return;
                }
                dataAction.a(dataAction2);
                synchronized (bArr) {
                    bArr.notifyAll();
                }
            }
        }, true);
        synchronized (bArr) {
            try {
                bArr.wait();
            } catch (Exception unused) {
            }
        }
        return dataAction.d;
    }

    static /* synthetic */ int b(ViewLoginLayout viewLoginLayout, Activity activity) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{viewLoginLayout, activity}, null, changeQuickRedirect, true, 1340, new Class[]{ViewLoginLayout.class, Activity.class}, Integer.TYPE);
        return patchProxyResultProxy.isSupported ? ((Integer) patchProxyResultProxy.result).intValue() : viewLoginLayout.a(activity);
    }

    private String b(int i, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i), str}, this, changeQuickRedirect, false, 1318, new Class[]{Integer.TYPE, String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (i > 7003 && i <= 7999) {
            return str;
        }
        if (i == 4002) {
            return i + ":该账号长时间未登录，请尝试重新登录";
        }
        switch (i) {
            case 4004:
                return i + ":当前账号登录状态已失效，请尝试重新登录";
            case 4005:
                return i + ":该账号已在其他设备登录，请重新登录账号";
            case 4006:
                return i + ":当前账号最近修改过密码，请重新登录";
            default:
                switch (i) {
                    case 7001:
                        return i + ":当前游戏版本异常，请从小米游戏中心下载最新版本";
                    case 7002:
                        return i + ":登录过于频繁，请休息5分钟后重新登录";
                    case 7003:
                        return i + ":该账户存在风险，请联系小米游戏客服解决";
                    default:
                        return "登录失败，请重新登录 " + str + "\n异常代码:" + i;
                }
        }
    }

    static /* synthetic */ void b(ViewLoginLayout viewLoginLayout, ActionTransfor.ActionResult actionResult, int i) {
        if (PatchProxy.proxy(new Object[]{viewLoginLayout, actionResult, new Integer(i)}, null, changeQuickRedirect, true, 1327, new Class[]{ViewLoginLayout.class, ActionTransfor.ActionResult.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        viewLoginLayout.a(actionResult, i);
    }

    static /* synthetic */ void c(ViewLoginLayout viewLoginLayout) {
        if (PatchProxy.proxy(new Object[]{viewLoginLayout}, null, changeQuickRedirect, true, 1324, new Class[]{ViewLoginLayout.class}, Void.TYPE).isSupported) {
            return;
        }
        viewLoginLayout.g();
    }

    static /* synthetic */ void c(ViewLoginLayout viewLoginLayout, ActionTransfor.ActionResult actionResult, int i) {
        if (PatchProxy.proxy(new Object[]{viewLoginLayout, actionResult, new Integer(i)}, null, changeQuickRedirect, true, 1329, new Class[]{ViewLoginLayout.class, ActionTransfor.ActionResult.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        viewLoginLayout.a(actionResult, i);
    }

    private void c(String str, final int i) {
        if (PatchProxy.proxy(new Object[]{str, new Integer(i)}, this, changeQuickRedirect, false, 1313, new Class[]{String.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        Logger.e("MIO-showTipDialog", " msg:" + str + " code:" + i);
        AlertDialog.Builder builderA = MiAlertDialog.a(getContext());
        builderA.setTitle("登录提示");
        builderA.setMessage(str);
        builderA.setCancelable(false);
        builderA.setPositiveButton("确定", new DialogInterface.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.actlayout.ViewLoginLayout.6
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                if (PatchProxy.proxy(new Object[]{dialogInterface, new Integer(i2)}, this, changeQuickRedirect, false, 1352, new Class[]{DialogInterface.class, Integer.TYPE}, Void.TYPE).isSupported) {
                    return;
                }
                ViewLoginLayout.a(ViewLoginLayout.this, i);
            }
        });
        builderA.show();
    }

    private void d(int i) {
        Handler handler;
        if (PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 1312, new Class[]{Integer.TYPE}, Void.TYPE).isSupported || (handler = this.w) == null) {
            return;
        }
        handler.sendEmptyMessage(i);
    }

    static /* synthetic */ void d(ViewLoginLayout viewLoginLayout, ActionTransfor.ActionResult actionResult, int i) {
        if (PatchProxy.proxy(new Object[]{viewLoginLayout, actionResult, new Integer(i)}, null, changeQuickRedirect, true, 1330, new Class[]{ViewLoginLayout.class, ActionTransfor.ActionResult.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        viewLoginLayout.a(actionResult, i);
    }

    static /* synthetic */ void e(ViewLoginLayout viewLoginLayout) {
        if (PatchProxy.proxy(new Object[]{viewLoginLayout}, null, changeQuickRedirect, true, 1325, new Class[]{ViewLoginLayout.class}, Void.TYPE).isSupported) {
            return;
        }
        viewLoginLayout.i();
    }

    static /* synthetic */ void e(ViewLoginLayout viewLoginLayout, ActionTransfor.ActionResult actionResult, int i) {
        if (PatchProxy.proxy(new Object[]{viewLoginLayout, actionResult, new Integer(i)}, null, changeQuickRedirect, true, 1331, new Class[]{ViewLoginLayout.class, ActionTransfor.ActionResult.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        viewLoginLayout.a(actionResult, i);
    }

    static /* synthetic */ void f(ViewLoginLayout viewLoginLayout, ActionTransfor.ActionResult actionResult, int i) {
        if (PatchProxy.proxy(new Object[]{viewLoginLayout, actionResult, new Integer(i)}, null, changeQuickRedirect, true, 1332, new Class[]{ViewLoginLayout.class, ActionTransfor.ActionResult.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        viewLoginLayout.a(actionResult, i);
    }

    private void g() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1305, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        HyUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.actlayout.ViewLoginLayout.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1348, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                Logger.e(ViewLoginLayout.u, "startLogin");
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dL).build());
                ViewLoginLayout viewLoginLayout = ViewLoginLayout.this;
                int iA = ViewLoginLayout.a(viewLoginLayout, (Activity) viewLoginLayout.getContext());
                if (ViewLoginLayout.this.w != null) {
                    ViewLoginLayout.this.w.sendMessage(ViewLoginLayout.this.w.obtainMessage(ViewLoginLayout.r, iA, -1));
                }
            }
        });
    }

    static /* synthetic */ void g(ViewLoginLayout viewLoginLayout, ActionTransfor.ActionResult actionResult, int i) {
        if (PatchProxy.proxy(new Object[]{viewLoginLayout, actionResult, new Integer(i)}, null, changeQuickRedirect, true, 1333, new Class[]{ViewLoginLayout.class, ActionTransfor.ActionResult.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        viewLoginLayout.a(actionResult, i);
    }

    static /* synthetic */ void h(ViewLoginLayout viewLoginLayout, ActionTransfor.ActionResult actionResult, int i) {
        if (PatchProxy.proxy(new Object[]{viewLoginLayout, actionResult, new Integer(i)}, null, changeQuickRedirect, true, 1334, new Class[]{ViewLoginLayout.class, ActionTransfor.ActionResult.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        viewLoginLayout.a(actionResult, i);
    }

    private boolean h() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1306, new Class[0], Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        AccountType accountTypeE = PackgeInfoHelper.a().e(this.h.getAppId());
        if (AccountType.AccountType_MI == accountTypeE) {
            if (!HyUtils.i.contains("MI")) {
                return false;
            }
        } else if (AccountType.AccountType_QQ == accountTypeE) {
            if (!HyUtils.i.contains("QQ")) {
                return false;
            }
        } else if (AccountType.AccountType_WX == accountTypeE && !HyUtils.i.contains("WX")) {
            return false;
        }
        if (MilinkAccount.a(this.j.getNewAppId()) == null) {
            return false;
        }
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.ee).build());
        HyUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.actlayout.ViewLoginLayout.3
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1349, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dL).build());
                ViewLoginLayout viewLoginLayout = ViewLoginLayout.this;
                int iB = ViewLoginLayout.b(viewLoginLayout, (Activity) viewLoginLayout.getContext());
                if (ViewLoginLayout.this.w != null) {
                    ViewLoginLayout.this.w.sendMessage(ViewLoginLayout.this.w.obtainMessage(ViewLoginLayout.s, iB, -1));
                }
            }
        });
        return true;
    }

    private void i() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1309, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        try {
            ProgressDialog progressDialog = this.k;
            if (progressDialog == null || !progressDialog.isShowing()) {
                return;
            }
            this.k.dismiss();
            this.k = null;
        } catch (Exception unused) {
        }
    }

    static /* synthetic */ void i(ViewLoginLayout viewLoginLayout, ActionTransfor.ActionResult actionResult, int i) {
        if (PatchProxy.proxy(new Object[]{viewLoginLayout, actionResult, new Integer(i)}, null, changeQuickRedirect, true, 1335, new Class[]{ViewLoginLayout.class, ActionTransfor.ActionResult.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        viewLoginLayout.a(actionResult, i);
    }

    static /* synthetic */ void j(ViewLoginLayout viewLoginLayout, ActionTransfor.ActionResult actionResult, int i) {
        if (PatchProxy.proxy(new Object[]{viewLoginLayout, actionResult, new Integer(i)}, null, changeQuickRedirect, true, 1337, new Class[]{ViewLoginLayout.class, ActionTransfor.ActionResult.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        viewLoginLayout.a(actionResult, i);
    }

    static /* synthetic */ void k(ViewLoginLayout viewLoginLayout, ActionTransfor.ActionResult actionResult, int i) {
        if (PatchProxy.proxy(new Object[]{viewLoginLayout, actionResult, new Integer(i)}, null, changeQuickRedirect, true, 1338, new Class[]{ViewLoginLayout.class, ActionTransfor.ActionResult.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        viewLoginLayout.a(actionResult, i);
    }

    static /* synthetic */ boolean q(ViewLoginLayout viewLoginLayout) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{viewLoginLayout}, null, changeQuickRedirect, true, 1336, new Class[]{ViewLoginLayout.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : viewLoginLayout.h();
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public void a(int i, int i2, Intent intent) {
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.b
    public void a(int i, String str) {
        if (PatchProxy.proxy(new Object[]{new Integer(i), str}, this, changeQuickRedirect, false, 1319, new Class[]{Integer.TYPE, String.class}, Void.TYPE).isSupported) {
            return;
        }
        i();
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.gn).trackId(String.valueOf(i)).extra(str).build());
        Handler handler = this.w;
        if (handler != null) {
            handler.sendMessage(handler.obtainMessage(60000, i, -1, str));
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public void a(Configuration configuration) {
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.b
    public void a(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1316, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        i();
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.gm).extra(str).build());
        Handler handler = this.w;
        if (handler != null) {
            handler.sendMessage(handler.obtainMessage(20000, str));
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.b
    public void a(String str, int i) {
        if (PatchProxy.proxy(new Object[]{str, new Integer(i)}, this, changeQuickRedirect, false, 1315, new Class[]{String.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        i();
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.gp).trackId(String.valueOf(i)).extra(str).build());
        Handler handler = this.w;
        if (handler != null) {
            handler.sendMessage(handler.obtainMessage(o, i, 0, b(i, str)));
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public RelativeLayout.LayoutParams b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1303, new Class[0], RelativeLayout.LayoutParams.class);
        if (patchProxyResultProxy.isSupported) {
            return (RelativeLayout.LayoutParams) patchProxyResultProxy.result;
        }
        this.b.setBackgroundColor(1342177280);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
        layoutParams.addRule(13);
        return layoutParams;
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.b
    public void b(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1320, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        i();
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.gq).extra(str).build());
        Handler handler = this.w;
        if (handler != null) {
            handler.sendMessage(handler.obtainMessage(40000, "自动登录失败，请手动登录。异常信息:" + str));
        }
        g();
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.b
    public void b(String str, int i) {
        if (PatchProxy.proxy(new Object[]{str, new Integer(i)}, this, changeQuickRedirect, false, 1317, new Class[]{String.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        i();
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.go).trackId(String.valueOf(i)).extra(str).build());
        Handler handler = this.w;
        if (handler != null) {
            handler.sendMessage(handler.obtainMessage(40000, b(i, str)));
        }
        g();
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public void c() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1302, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        this.c.setVisibility(8);
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.b
    public void c(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1321, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        i();
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.en).build());
        Handler handler = this.w;
        if (handler != null) {
            handler.sendMessage(handler.obtainMessage(30001, str));
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public View d() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1304, new Class[0], View.class);
        if (patchProxyResultProxy.isSupported) {
            return (View) patchProxyResultProxy.result;
        }
        LinearLayout linearLayout = new LinearLayout(getContext());
        linearLayout.setBackgroundColor(0);
        return linearLayout;
    }

    public void d(String str) {
        if (!PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1308, new Class[]{String.class}, Void.TYPE).isSupported && this.k == null) {
            ProgressDialog progressDialogA = MiProgressDialog.a(getContext(), null, str);
            this.k = progressDialogA;
            progressDialogA.setCancelable(false);
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public void e() {
    }

    public void e(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1322, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        Toast.makeText(MiCommplatform.getApplicationContext(), str, 0).show();
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout
    public void f() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1307, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        i();
        if (this.v != null) {
            this.a.unbindService(this.v);
        }
        Handler handler = this.w;
        if (handler != null) {
            handler.removeCallbacksAndMessages(null);
            this.w = null;
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.ui.MiLayout, android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        return false;
    }
}
