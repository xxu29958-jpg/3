package com.xiaomi.gamecenter.sdk.utils;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.text.TextUtils;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.TextView;
import android.widget.Toast;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.ResourceUtil;
import com.xiaomi.gamecenter.sdk.anti.MiAntiSDK;
import com.xiaomi.gamecenter.sdk.entry.SdkServiceUpgradeConfig;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.oauth.jar.BuildConfig;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.utils.OSUtils;
import java.io.IOException;
import java.net.URLEncoder;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes3.dex */
public class HyUtils {
    public static final String a = "com.xiaomi.gamecenter.sdk.service";
    public static final String b = "nL8I9SjJ9sR7j6duPjLAEkWODaEavKn4";
    public static String c = "微信登录，小号登录等更多功能，请安装并使用小米游戏服务登录 >";
    public static ChangeQuickRedirect changeQuickRedirect = null;
    public static String d = "#66000000";
    public static int e = 10;
    public static String f = null;
    public static final int g = 570556416;
    public static List<String> h = null;
    public static List<String> i = null;
    private static final String j = "com.xiaomi.gamecenter";
    private static long k;

    /* JADX INFO: renamed from: com.xiaomi.gamecenter.sdk.utils.HyUtils$2, reason: invalid class name */
    public class AnonymousClass2 implements View.OnClickListener {
        public static ChangeQuickRedirect changeQuickRedirect;
        final /* synthetic */ Context a;
        final /* synthetic */ Button b;
        final /* synthetic */ long c;
        final /* synthetic */ AlertDialog d;
        final /* synthetic */ b e;

        AnonymousClass2(Context context, Button button, long j, AlertDialog alertDialog, b bVar) {
            this.a = context;
            this.b = button;
            this.c = j;
            this.d = alertDialog;
            this.e = bVar;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1842, new Class[]{View.class}, Void.TYPE).isSupported) {
                return;
            }
            HyUtils.i(this.a);
            view.postDelayed(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.utils.HyUtils.2.1
                public static ChangeQuickRedirect changeQuickRedirect;

                @Override // java.lang.Runnable
                public void run() {
                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1843, new Class[0], Void.TYPE).isSupported) {
                        return;
                    }
                    AnonymousClass2.this.b.setText("已安装，继续");
                    AnonymousClass2.this.b.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.utils.HyUtils.2.1.1
                        public static ChangeQuickRedirect changeQuickRedirect;

                        @Override // android.view.View.OnClickListener
                        public void onClick(View view2) {
                            if (PatchProxy.proxy(new Object[]{view2}, this, changeQuickRedirect, false, 1844, new Class[]{View.class}, Void.TYPE).isSupported) {
                                return;
                            }
                            long jD = Client.d(AnonymousClass2.this.a);
                            if (jD < AnonymousClass2.this.c || jD == 0) {
                                Toast.makeText(AnonymousClass2.this.a, "请升级后继续", 0).show();
                                HyUtils.i(AnonymousClass2.this.a);
                            } else {
                                AnonymousClass2.this.d.dismiss();
                                AnonymousClass2.this.e.a();
                            }
                        }
                    });
                }
            }, 300L);
        }
    }

    /* JADX INFO: renamed from: com.xiaomi.gamecenter.sdk.utils.HyUtils$4, reason: invalid class name */
    public class AnonymousClass4 implements View.OnClickListener {
        public static ChangeQuickRedirect changeQuickRedirect;
        final /* synthetic */ String a;
        final /* synthetic */ Context b;
        final /* synthetic */ Button c;
        final /* synthetic */ AlertDialog d;
        final /* synthetic */ a e;

        AnonymousClass4(String str, Context context, Button button, AlertDialog alertDialog, a aVar) {
            this.a = str;
            this.b = context;
            this.c = button;
            this.d = alertDialog;
            this.e = aVar;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1846, new Class[]{View.class}, Void.TYPE).isSupported) {
                return;
            }
            Logger.i(Logger.DEF_TAG, "退维弹窗用户同意安装");
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.ey).exception(this.a).build());
            HyUtils.i(this.b);
            view.postDelayed(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.utils.HyUtils.4.1
                public static ChangeQuickRedirect changeQuickRedirect;

                @Override // java.lang.Runnable
                public void run() {
                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1847, new Class[0], Void.TYPE).isSupported) {
                        return;
                    }
                    AnonymousClass4.this.c.setText("已安装，继续");
                    AnonymousClass4.this.c.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.utils.HyUtils.4.1.1
                        public static ChangeQuickRedirect changeQuickRedirect;

                        @Override // android.view.View.OnClickListener
                        public void onClick(View view2) {
                            if (PatchProxy.proxy(new Object[]{view2}, this, changeQuickRedirect, false, 1848, new Class[]{View.class}, Void.TYPE).isSupported) {
                                return;
                            }
                            Logger.i(Logger.DEF_TAG, "退维弹窗用户点击-已安装");
                            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.ez).exception(AnonymousClass4.this.a).build());
                            long jD = Client.d(AnonymousClass4.this.b);
                            if (jD <= SdkServiceUpgradeConfig.getInstance().getConfig().getMinVersion() || jD == 0) {
                                Logger.i(Logger.DEF_TAG, "退维弹窗游戏服务未升级");
                                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eB).exception(AnonymousClass4.this.a).build());
                                Toast.makeText(AnonymousClass4.this.b, "请升级后继续", 0).show();
                                HyUtils.i(AnonymousClass4.this.b);
                                return;
                            }
                            AnonymousClass4.this.d.dismiss();
                            AnonymousClass4.this.e.a();
                            Logger.i(Logger.DEF_TAG, "退维策略游戏服务升级成功");
                            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eA).exception(AnonymousClass4.this.a).build());
                        }
                    });
                }
            }, 300L);
        }
    }

    public interface a {
        void a();

        void b();

        void c();

        void d();
    }

    public interface b {
        void a();

        void b();

        void c();
    }

    public static final class c {
        public static ChangeQuickRedirect changeQuickRedirect;

        private c() {
        }

        public static Object a(int i, String str) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i), str}, null, changeQuickRedirect, true, 1850, new Class[]{Integer.TYPE, String.class}, Object.class);
            if (patchProxyResultProxy.isSupported) {
                return patchProxyResultProxy.result;
            }
            try {
                switch (i) {
                    case 1:
                        return Integer.valueOf(str);
                    case 2:
                        return Long.valueOf(str);
                    case 3:
                        return str;
                    case 4:
                        return Boolean.valueOf(str);
                    case 5:
                        return Float.valueOf(str);
                    case 6:
                        return Double.valueOf(str);
                    default:
                        return null;
                }
            } catch (Exception unused) {
                return null;
            }
        }
    }

    static {
        f = DebugUtils.b() ? "http://migc-fe-staging.g.mi.com/sdk-fe/guildSdk2/index.html?" : "https://static.g.mi.com/game/newAct/guildSdk2/index.html?";
        h = null;
        i = null;
    }

    public static String a(List<ParamEntry> list) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{list}, null, changeQuickRedirect, true, 1826, new Class[]{List.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        Collections.sort(list, new Comparator<ParamEntry>() { // from class: com.xiaomi.gamecenter.sdk.utils.HyUtils.1
            public static ChangeQuickRedirect changeQuickRedirect;

            public int a(ParamEntry paramEntry, ParamEntry paramEntry2) {
                PatchProxyResult patchProxyResultProxy2 = PatchProxy.proxy(new Object[]{paramEntry, paramEntry2}, this, changeQuickRedirect, false, 1840, new Class[]{ParamEntry.class, ParamEntry.class}, Integer.TYPE);
                return patchProxyResultProxy2.isSupported ? ((Integer) patchProxyResultProxy2.result).intValue() : paramEntry.a().compareTo(paramEntry2.a());
            }

            @Override // java.util.Comparator
            public /* synthetic */ int compare(ParamEntry paramEntry, ParamEntry paramEntry2) {
                PatchProxyResult patchProxyResultProxy2 = PatchProxy.proxy(new Object[]{paramEntry, paramEntry2}, this, changeQuickRedirect, false, 1841, new Class[]{Object.class, Object.class}, Integer.TYPE);
                return patchProxyResultProxy2.isSupported ? ((Integer) patchProxyResultProxy2.result).intValue() : a(paramEntry, paramEntry2);
            }
        });
        StringBuffer stringBuffer = new StringBuffer();
        for (ParamEntry paramEntry : list) {
            stringBuffer.append(paramEntry.a()).append("=").append(paramEntry.b()).append(com.alipay.sdk.m.s.a.n);
        }
        String string = stringBuffer.toString();
        return string.endsWith(com.alipay.sdk.m.s.a.n) ? string.substring(0, string.length() - 1) : string;
    }

    public static String a(Map<String, String> map) {
        StringBuilder sb;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{map}, null, changeQuickRedirect, true, 1821, new Class[]{Map.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        ArrayList arrayList = new ArrayList(map.keySet());
        Collections.sort(arrayList);
        String string = "";
        for (int i2 = 0; i2 < arrayList.size(); i2++) {
            String str = (String) arrayList.get(i2);
            String str2 = map.get(str);
            if (!TextUtils.isEmpty(str2)) {
                if (i2 == arrayList.size() - 1) {
                    sb = new StringBuilder();
                    sb.append(string);
                    sb.append(str);
                    sb.append("=");
                    sb.append(str2);
                } else {
                    sb = new StringBuilder();
                    sb.append(string);
                    sb.append(str);
                    sb.append("=");
                    sb.append(str2);
                    sb.append(com.alipay.sdk.m.s.a.n);
                }
                string = sb.toString();
            }
        }
        return string;
    }

    public static String a(byte[] bArr) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{bArr}, null, changeQuickRedirect, true, 1825, new Class[]{byte[].class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (bArr == null) {
            return null;
        }
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("MD5");
            messageDigest.update(bArr);
            StringBuffer stringBuffer = new StringBuffer();
            byte[] bArrDigest = messageDigest.digest();
            for (int i2 = 0; i2 < bArrDigest.length; i2++) {
                int i3 = bArrDigest[i2];
                if (i3 < 0) {
                    i3 += 256;
                }
                if (i3 < 16) {
                    stringBuffer.append(SDefine.p);
                }
                stringBuffer.append(Integer.toHexString(i3));
            }
            return stringBuffer.toString();
        } catch (NoSuchAlgorithmException unused) {
            return null;
        }
    }

    public static ExecutorService a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1820, new Class[0], ExecutorService.class);
        return patchProxyResultProxy.isSupported ? (ExecutorService) patchProxyResultProxy.result : BaseUtils.a();
    }

    public static JSONArray a(String[] strArr) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{strArr}, null, changeQuickRedirect, true, 1823, new Class[]{String[].class}, JSONArray.class);
        if (patchProxyResultProxy.isSupported) {
            return (JSONArray) patchProxyResultProxy.result;
        }
        JSONArray jSONArray = new JSONArray();
        if (strArr == null || strArr.length <= 0) {
            jSONArray.put("ALIPAY");
            return jSONArray;
        }
        for (String str : strArr) {
            jSONArray.put(str);
        }
        return jSONArray;
    }

    public static void a(Context context, long j2, String str, final b bVar) {
        if (PatchProxy.proxy(new Object[]{context, new Long(j2), str, bVar}, null, changeQuickRedirect, true, 1835, new Class[]{Context.class, Long.TYPE, String.class, b.class}, Void.TYPE).isSupported) {
            return;
        }
        Activity activityF = MiAntiSDK.f();
        if (activityF == null) {
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eH).build());
            bVar.c();
            return;
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(activityF);
        View viewInflate = LayoutInflater.from(context).inflate(ResourceUtil.a(context, "mio_dialog_download_service"), (ViewGroup) null);
        Button button = (Button) viewInflate.findViewById(ResourceUtil.e(context, "btn_right"));
        Button button2 = (Button) viewInflate.findViewById(ResourceUtil.e(context, "btn_left"));
        ((TextView) viewInflate.findViewById(ResourceUtils.d(context, "tv_info"))).setText(context.getResources().getString(ResourceUtils.b(context, "ask_download_service"), str));
        final AlertDialog alertDialogCreate = builder.create();
        if (activityF.isFinishing()) {
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eH).build());
            bVar.c();
            return;
        }
        alertDialogCreate.show();
        alertDialogCreate.getWindow().setContentView(viewInflate);
        alertDialogCreate.getWindow().getDecorView().setPadding(0, 0, 0, 0);
        alertDialogCreate.getWindow().getDecorView().setBackgroundColor(0);
        alertDialogCreate.getWindow().setGravity(17);
        alertDialogCreate.setCancelable(false);
        alertDialogCreate.setCanceledOnTouchOutside(false);
        button.setOnClickListener(new AnonymousClass2(context, button, j2, alertDialogCreate, bVar));
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.utils.HyUtils.3
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1845, new Class[]{View.class}, Void.TYPE).isSupported) {
                    return;
                }
                alertDialogCreate.dismiss();
                bVar.b();
            }
        });
    }

    public static void a(Context context, String str) {
        if (PatchProxy.proxy(new Object[]{context, str}, null, changeQuickRedirect, true, 1838, new Class[]{Context.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        Intent intent = new Intent();
        intent.setAction("android.intent.action.VIEW");
        intent.setData(Uri.parse(str));
        intent.addFlags(268435456);
        try {
            context.startActivity(intent);
        } catch (Exception e2) {
            Logger.e("", "openBrowser异常" + Log.getStackTraceString(e2));
            Toast.makeText(context, "需要浏览器才能打开链接", 0).show();
        }
    }

    public static void a(Context context, final String str, boolean z, int i2, final a aVar) throws Throwable {
        OneTrackNumBean oneTrackNumBeanBuild;
        if (PatchProxy.proxy(new Object[]{context, str, new Byte(z ? (byte) 1 : (byte) 0), new Integer(i2), aVar}, null, changeQuickRedirect, true, 1836, new Class[]{Context.class, String.class, Boolean.TYPE, Integer.TYPE, a.class}, Void.TYPE).isSupported) {
            return;
        }
        Activity activityF = MiAntiSDK.f();
        if (activityF == null) {
            Logger.e(Logger.DEF_TAG, "activity == null");
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eF).exception(str).build());
            aVar.d();
            return;
        }
        boolean zIsDialogUnExhaust = SdkServiceUpgradeConfig.getInstance().isDialogUnExhaust(str, i2);
        if (!z && !zIsDialogUnExhaust) {
            Logger.i(Logger.DEF_TAG, "退维弹窗弹出次数用尽");
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.ex).exception(str).build());
            aVar.c();
            return;
        }
        SdkServiceUpgradeConfig.getInstance().saveShowDialog(str, i2);
        AlertDialog.Builder builder = new AlertDialog.Builder(activityF);
        View viewInflate = LayoutInflater.from(context).inflate(ResourceUtil.a(context, "mio_dialog_download_service"), (ViewGroup) null);
        Button button = (Button) viewInflate.findViewById(ResourceUtil.e(context, "btn_right"));
        Button button2 = (Button) viewInflate.findViewById(ResourceUtil.e(context, "btn_left"));
        if (z) {
            Logger.i(Logger.DEF_TAG, "退维弹窗为强更类型");
            oneTrackNumBeanBuild = new OneTrackNumBean.Builder().num(SDefine.ev).exception(str).build();
            button2.setVisibility(8);
            button2.setClickable(false);
        } else {
            Logger.i(Logger.DEF_TAG, "退维弹窗为非强更类型");
            oneTrackNumBeanBuild = new OneTrackNumBean.Builder().num(SDefine.ew).exception(str).build();
            button2.setVisibility(0);
            button2.setClickable(true);
        }
        DataCollectFactory.trackNum(oneTrackNumBeanBuild);
        ((TextView) viewInflate.findViewById(ResourceUtils.d(context, "tv_info"))).setText(context.getResources().getString(ResourceUtils.b(context, "ask_download_service"), "登录"));
        final AlertDialog alertDialogCreate = builder.create();
        if (activityF.isFinishing()) {
            Logger.e(Logger.DEF_TAG, "activity is Finishing");
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eG).exception(str).build());
            aVar.d();
            return;
        }
        alertDialogCreate.show();
        alertDialogCreate.getWindow().setContentView(viewInflate);
        alertDialogCreate.getWindow().getDecorView().setPadding(0, 0, 0, 0);
        alertDialogCreate.getWindow().getDecorView().setBackgroundColor(0);
        alertDialogCreate.getWindow().setGravity(17);
        alertDialogCreate.setCancelable(false);
        alertDialogCreate.setCanceledOnTouchOutside(false);
        button.setOnClickListener(new AnonymousClass4(str, context, button, alertDialogCreate, aVar));
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.utils.HyUtils.5
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1849, new Class[]{View.class}, Void.TYPE).isSupported) {
                    return;
                }
                Logger.i(Logger.DEF_TAG, "退维弹窗用户点击取消");
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.eC).exception(str).build());
                alertDialogCreate.dismiss();
                aVar.b();
            }
        });
    }

    public static void a(String str, String str2) {
        if (PatchProxy.proxy(new Object[]{str, str2}, null, changeQuickRedirect, true, 1828, new Class[]{String.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        try {
            Runtime.getRuntime().exec("chmod " + str + " " + str2);
        } catch (IOException unused) {
        }
    }

    public static boolean a(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1822, new Class[]{Context.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : context.getPackageManager().getPackageInfo("com.tencent.mm", 0) != null;
    }

    public static synchronized boolean b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1824, new Class[0], Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - k < 500) {
            return true;
        }
        k = jCurrentTimeMillis;
        return false;
    }

    public static boolean b(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1827, new Class[]{Context.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (g.c(context)) {
            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dG).build());
            return true;
        }
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.dH).build());
        return false;
    }

    public static String c(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1829, new Class[]{Context.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        StringBuilder sb = new StringBuilder();
        try {
            OSUtils.ROM romA = OSUtils.a();
            sb.append("serviceVersion=");
            sb.append(Client.c(context));
            sb.append("&ua=");
            sb.append(URLEncoder.encode(Client.g, RSASignature.c));
            sb.append("&os=");
            sb.append(URLEncoder.encode(romA.name(), RSASignature.c));
            sb.append("&osVersion=");
            sb.append(URLEncoder.encode(romA.getVersion(), RSASignature.c));
            sb.append("&brand=");
            sb.append(URLEncoder.encode(Build.BRAND, RSASignature.c));
            sb.append("&androidApiLevel=");
            sb.append(Build.VERSION.SDK_INT);
            sb.append("&systemVersion=");
            sb.append(URLEncoder.encode(Build.VERSION.RELEASE, RSASignature.c));
            sb.append("&model=");
            sb.append(URLEncoder.encode(Build.MODEL, RSASignature.c));
            sb.append("&manufacturer=");
            sb.append(URLEncoder.encode(Build.MANUFACTURER, RSASignature.c));
            sb.append("&device=");
            sb.append(URLEncoder.encode(Build.DEVICE, RSASignature.c));
            sb.append("&sdkVersion=");
            sb.append(BuildConfig.f);
        } catch (Exception unused) {
        }
        return sb.toString();
    }

    public static boolean d(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1830, new Class[]{Context.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (context == null) {
            return false;
        }
        if (context instanceof Activity) {
            Activity activity = (Activity) context;
            if (activity.isFinishing() || activity.isDestroyed()) {
                return false;
            }
        }
        return true;
    }

    public static boolean e(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1831, new Class[]{Context.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        try {
            return context.getPackageManager().getApplicationInfo(Client.l, 128) != null;
        } catch (Exception e2) {
            Logger.e("HyUtils_isSdkServiceExist_ex:" + e2.getMessage());
            return false;
        }
    }

    public static boolean f(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1832, new Class[]{Context.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        try {
            return context.getPackageManager().getApplicationInfo(j, 128) != null;
        } catch (Exception e2) {
            Logger.e(e2.getMessage());
            return false;
        }
    }

    public static int g(Context context) {
        int iIntValue = 0;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1833, new Class[]{Context.class}, Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        Cursor cursorQuery = context.getContentResolver().query(Uri.parse("content://com.tencent.mm.sdk.plugin.provider/sharedpref"), new String[]{"_id", "key", "type", "value"}, "key = ?", new String[]{"_build_info_sdk_int_"}, null);
        if (cursorQuery == null) {
            return 0;
        }
        int columnIndex = cursorQuery.getColumnIndex("type");
        int columnIndex2 = cursorQuery.getColumnIndex("value");
        if (cursorQuery.moveToFirst()) {
            try {
                iIntValue = ((Integer) c.a(cursorQuery.getInt(columnIndex), cursorQuery.getString(columnIndex2))).intValue();
            } catch (Exception unused) {
            }
        }
        cursorQuery.close();
        return iIntValue;
    }

    public static boolean h(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1834, new Class[]{Context.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : context.getPackageManager().getPackageInfo(a, 64).versionCode >= 480900;
    }

    static /* synthetic */ void i(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1839, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        j(context);
    }

    private static void j(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1837, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        if (!Client.h(context)) {
            a(context.getApplicationContext(), DebugUtils.b() ? "http://migame-manager-staging.g.mi.srv/sdkservice/api/sdkconfig/game/url" : "https://hysdkservice.g.mi.com/sdkservice/api/sdkconfig/game/url");
            return;
        }
        Intent intent = new Intent("android.intent.action.VIEW", Uri.parse("mimarket://details?id=com.xiaomi.gamecenter.sdk.service&detailStyle=1"));
        intent.addFlags(268435456);
        context.startActivity(intent);
    }
}
