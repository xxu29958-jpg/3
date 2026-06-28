package com.xiaomi.gamecenter.sdk.ui.mifloat.utils;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.net.Uri;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.PluginVersionCode;
import com.xiaomi.gamecenter.sdk.anti.MiAntiSDK;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.entry.MiAppInfo;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.milink.MilinkAccount;
import com.xiaomi.gamecenter.sdk.protocol.MessageRequest_MiFloatMenuConfig;
import com.xiaomi.gamecenter.sdk.protocol.ProDefine;
import com.xiaomi.gamecenter.sdk.protocol.ServiceToken;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import com.xiaomi.gamecenter.sdk.ui.BaseMiActivity;
import com.xiaomi.gamecenter.sdk.ui.UiUtils;
import com.xiaomi.gamecenter.sdk.utils.AccountType;
import com.xiaomi.gamecenter.sdk.utils.HyUtils;
import com.xiaomi.gamecenter.sdk.utils.PackgeInfoHelper;
import com.xiaomi.gamecenter.sdk.utils.RSASignature;
import com.xiaomi.gamecenter.sdk.utils.ReporterUtils;
import com.xiaomi.onetrack.a.a;
import java.net.URLEncoder;

/* JADX INFO: loaded from: classes3.dex */
public class a {
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static final int d = 550000;
    private static final String c = Logger.DEF_TAG + ".MiFloatHelper";
    public static int a = 0;
    public static boolean b = false;
    private static boolean e = false;

    private a() {
    }

    public static void a(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1595, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        String str = c;
        Logger.d(str, "requestRedPoint");
        if (context == null) {
            return;
        }
        try {
            MiAppInfo miAppInfo = MiCommplatform.getInstance().getMiAppInfo();
            AccountType accountTypeE = PackgeInfoHelper.a().e(miAppInfo.getAppId());
            MilinkAccount milinkAccountA = MilinkAccount.a(miAppInfo.getAppId());
            String strA = milinkAccountA != null ? milinkAccountA.a() : null;
            Intent intent = new Intent();
            intent.setAction("com.xiaomi.gamecenter.sdk.mifloat.redpoint");
            intent.setClassName(Client.l, "com.xiaomi.gamecenter.sdk.service.MiFloatPointReceiver");
            intent.putExtra("appInfo", miAppInfo);
            intent.putExtra("pkgName", context.getPackageName());
            intent.putExtra("st", b.b().a());
            intent.putExtra(OneTrackParams.OneTrackEventType.EVENT_MILINK, strA);
            intent.putExtra("lastLoginTime", b.b().h());
            if (accountTypeE == AccountType.AccountType_MI) {
                intent.putExtra("accountType", 10);
            } else {
                intent.putExtra("accountType", accountTypeE.ordinal());
            }
            intent.putExtra("session", b.b().g());
            Logger.d(str, "appInfo " + miAppInfo);
            Logger.d(str, "pkgName " + context.getPackageName());
            Logger.d(str, "st " + b.b().a());
            Logger.d(str, "milink " + strA);
            Logger.d(str, "lastLoginTime " + b.b().h());
            Logger.d(str, "accountType " + accountTypeE);
            Logger.d(str, "session " + b.b().g());
            Logger.d(str, "intent " + intent);
            context.sendBroadcast(intent);
        } catch (Exception e2) {
            Logger.e(c, "reqRedPoint error" + Logger.getStackTraceString(e2));
        }
    }

    private static void a(Context context, Intent intent) {
        if (PatchProxy.proxy(new Object[]{context, intent}, null, changeQuickRedirect, true, 1600, new Class[]{Context.class, Intent.class}, Void.TYPE).isSupported) {
            return;
        }
        Activity activityF = MiAntiSDK.f();
        if (activityF != null) {
            activityF.startActivity(intent);
        } else {
            if (context instanceof Activity) {
                return;
            }
            intent.addFlags(268435456);
            context.startActivity(intent);
        }
    }

    public static void a(final Context context, final MiAppEntry miAppEntry) {
        if (PatchProxy.proxy(new Object[]{context, miAppEntry}, null, changeQuickRedirect, true, 1594, new Class[]{Context.class, MiAppEntry.class}, Void.TYPE).isSupported) {
            return;
        }
        HyUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1601, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                try {
                    new MessageRequest_MiFloatMenuConfig(context, miAppEntry).a();
                } catch (Exception e2) {
                    Logger.e(a.c, e2.getMessage());
                }
            }
        });
    }

    public static boolean a() {
        return e;
    }

    public static boolean a(final Context context, String str, final String str2) {
        final String str3 = str;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str3, str2}, null, changeQuickRedirect, true, 1596, new Class[]{Context.class, String.class, String.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (context == null) {
            return false;
        }
        try {
        } catch (Exception e2) {
            Logger.e(c, "action error" + Logger.getStackTraceString(e2));
        }
        if (UiUtils.a(str3) == UiUtils.SchemeType.HTTP) {
            Intent intent = new Intent("android.intent.action.VIEW");
            intent.setData(Uri.parse(str3));
            a(context, intent);
            return true;
        }
        if (str3.startsWith("migamecenter://") || str3.startsWith("migamecenter://acc_exchange")) {
            str3 = "miservicesdk://open_gamecenter?url=" + URLEncoder.encode(str3, RSASignature.c);
        }
        if (str3.startsWith("miservicesdk://") && d(context)) {
            HyUtils.a(context, 7600000L, str2, new HyUtils.b() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.2
                public static ChangeQuickRedirect changeQuickRedirect;

                @Override // com.xiaomi.gamecenter.sdk.utils.HyUtils.b
                public void a() {
                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1602, new Class[0], Void.TYPE).isSupported) {
                        return;
                    }
                    a.a(context, str3, str2);
                }

                @Override // com.xiaomi.gamecenter.sdk.utils.HyUtils.b
                public void b() {
                }

                @Override // com.xiaomi.gamecenter.sdk.utils.HyUtils.b
                public void c() {
                }
            });
            return false;
        }
        MiAppInfo miAppInfo = MiCommplatform.getInstance().getMiAppInfo();
        AccountType accountTypeE = PackgeInfoHelper.a().e(miAppInfo.getAppId());
        MilinkAccount milinkAccountA = MilinkAccount.a(miAppInfo.getAppId());
        String strA = milinkAccountA != null ? milinkAccountA.a() : null;
        Intent intent2 = new Intent("android.intent.action.VIEW");
        intent2.setData(Uri.parse(str3));
        if (str3.startsWith("miservicesdk://")) {
            intent2.putExtra("appInfo", miAppInfo);
        } else if (str3.startsWith("mioauthsdk")) {
            intent2.setPackage(context.getPackageName());
        }
        intent2.putExtra("pkgName", context.getPackageName());
        intent2.putExtra("st", b.b().a());
        intent2.putExtra(OneTrackParams.OneTrackEventType.EVENT_MILINK, strA);
        intent2.putExtra("lastLoginTime", b.b().h());
        intent2.putExtra("appName", b(context));
        if (accountTypeE == AccountType.AccountType_MI) {
            intent2.putExtra("accountType", 10);
        } else {
            intent2.putExtra("accountType", accountTypeE.ordinal());
        }
        intent2.putExtra("session", b.b().g());
        if (str3.startsWith("miservicesdk://")) {
            MiAppInfo.sServiceVerCode = Client.d(context);
            if (MiAppInfo.sServiceVerCode < 7600000) {
                HyUtils.a(context, 7600000L, str2, new HyUtils.b() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.3
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // com.xiaomi.gamecenter.sdk.utils.HyUtils.b
                    public void a() {
                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1603, new Class[0], Void.TYPE).isSupported) {
                            return;
                        }
                        a.a(context, str3, str2);
                    }

                    @Override // com.xiaomi.gamecenter.sdk.utils.HyUtils.b
                    public void b() {
                    }

                    @Override // com.xiaomi.gamecenter.sdk.utils.HyUtils.b
                    public void c() {
                    }
                });
                return false;
            }
            ServiceToken serviceTokenA = ServiceToken.a(MiCommplatform.appInfo.getAppId());
            String strD = serviceTokenA != null ? serviceTokenA.d() : ReporterUtils.getFuid();
            intent2.putExtra(BaseMiActivity.a, new MiAppEntry(MiCommplatform.appInfo));
            intent2.putExtra(a.C0079a.g, ProDefine.a());
            intent2.putExtra("acc", strD);
        }
        String str4 = c;
        Logger.d(str4, "appInfo " + miAppInfo);
        Logger.d(str4, "pkgName " + context.getPackageName());
        Logger.d(str4, "st " + b.b().a());
        Logger.d(str4, "milink " + strA);
        Logger.d(str4, "lastLoginTime " + b.b().h());
        Logger.d(str4, "accountType " + accountTypeE);
        Logger.d(str4, "session " + b.b().g());
        Logger.d(str4, "intent " + intent2);
        a(context, intent2);
        return true;
    }

    public static String b(Context context) {
        PackageManager packageManager;
        Object applicationLabel;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1597, new Class[]{Context.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            applicationLabel = patchProxyResultProxy.result;
        } else {
            ApplicationInfo applicationInfo = null;
            try {
                packageManager = context.getPackageManager();
                try {
                    applicationInfo = packageManager.getApplicationInfo(context.getPackageName(), 0);
                } catch (PackageManager.NameNotFoundException unused) {
                }
            } catch (PackageManager.NameNotFoundException unused2) {
                packageManager = null;
            }
            applicationLabel = packageManager.getApplicationLabel(applicationInfo);
        }
        return (String) applicationLabel;
    }

    public static boolean c(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1598, new Class[]{Context.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        e = false;
        if (c.e(context)) {
            return false;
        }
        int i = a;
        if (i == 1) {
            e = true;
            return true;
        }
        if (i == 2) {
            return false;
        }
        boolean zJ = b.b().j();
        e = zJ;
        return zJ;
    }

    private static boolean d(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1599, new Class[]{Context.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        try {
            boolean zE = HyUtils.e(context);
            int iD = Client.d(context);
            if (zE && iD >= d) {
                if (iD >= PluginVersionCode.a()) {
                    return false;
                }
            }
            return true;
        } catch (Exception e2) {
            Logger.e(c, "showFloatInSDK error" + Logger.getStackTraceString(e2));
            return false;
        }
    }
}
