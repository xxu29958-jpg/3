package com.xiaomi.gamecenter.sdk.anti;

import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.ResourceUtil;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class AppAntiStateChangeListener implements b {
    public static final String a = "marquee_message";
    public static final String b = ".jar.mifloat.message";
    public static final String c = "broadcast_type";
    public static ChangeQuickRedirect changeQuickRedirect = null;
    public static final String d = "broadcast_messgae";
    private Context e;
    private a f;

    /* JADX INFO: renamed from: com.xiaomi.gamecenter.sdk.anti.AppAntiStateChangeListener$2, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass2 {
        static final /* synthetic */ int[] a;

        static {
            int[] iArr = new int[MiAntiState.valuesCustom().length];
            a = iArr;
            try {
                iArr[MiAntiState.STATE_10_MIN_LEFT.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                a[MiAntiState.STATE_20_MIN_LEFT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                a[MiAntiState.STATE_10_MIN_TO_10_PM.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                a[MiAntiState.STATE_20_MIN_TO_10_PM.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                a[MiAntiState.STATE_APP_BACKGROUND.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                a[MiAntiState.STATE_APP_FOREGROUND.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                a[MiAntiState.STATE_5_MIN_LEFT.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                a[MiAntiState.STATE_NO_TIME_LEFT.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                a[MiAntiState.STATE_5_MIN_TO_10_PM.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                a[MiAntiState.STATE_CAN_NOT_PLAY.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                a[MiAntiState.STATE_VISITOR_NO_TIME_LEFT.ordinal()] = 11;
            } catch (NoSuchFieldError unused11) {
            }
        }
    }

    public interface a {
        boolean a();
    }

    public AppAntiStateChangeListener(Context context, a aVar) {
        this.e = context;
        this.f = aVar;
    }

    private String a(Resources resources, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{resources, str}, this, changeQuickRedirect, false, 386, new Class[]{Resources.class, String.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : resources.getString(ResourceUtil.b(this.e, str));
    }

    public static void a(Context context, String str, String str2, String str3) {
        String str4;
        if (PatchProxy.proxy(new Object[]{context, str, str2, str3}, null, changeQuickRedirect, true, 389, new Class[]{Context.class, String.class, String.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        Intent intent = new Intent();
        intent.putExtra(c, str);
        if (TextUtils.isEmpty(str2)) {
            str4 = "";
        } else {
            intent.putExtra(d, str2);
            str4 = new String(com.xiaomi.gamecenter.sdk.utils.a.a(str2));
        }
        intent.setAction(str3 + b);
        context.sendBroadcast(intent);
        Logger.d("sendBroadcastToJar========>type:" + str + "====action:" + intent.getAction() + "\n message:" + str4);
    }

    /* JADX WARN: Can't wrap try/catch for region: R(14:5|(14:7|(2:9|(1:(1:50)(1:13))(1:14))(1:15)|16|41|19|(1:21)(1:22)|23|24|47|25|45|26|31|(1:51)(5:34|43|35|36|37))(1:17)|18|41|19|(0)(0)|23|24|47|25|45|26|31|(0)(0)) */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x0228, code lost:
    
        r21 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x022a, code lost:
    
        r14 = null;
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x022b, code lost:
    
        r2 = r14;
     */
    /* JADX WARN: Removed duplicated region for block: B:21:0x01cf  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x01d1  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x0233  */
    /* JADX WARN: Removed duplicated region for block: B:51:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void a(com.xiaomi.gamecenter.sdk.anti.MiAntiState r30, com.xiaomi.gamecenter.sdk.anti.core.reporter.ReportResult r31, java.lang.String r32) {
        /*
            Method dump skipped, instruction units count: 667
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.anti.AppAntiStateChangeListener.a(com.xiaomi.gamecenter.sdk.anti.MiAntiState, com.xiaomi.gamecenter.sdk.anti.core.reporter.ReportResult, java.lang.String):void");
    }

    private void a(JSONObject jSONObject, String str) {
        if (PatchProxy.proxy(new Object[]{jSONObject, str}, this, changeQuickRedirect, false, 388, new Class[]{JSONObject.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        Logger.d(MiAntiSDK.a, str + " show alert view ");
        if (TextUtils.isEmpty(MiAntiSDK.e())) {
            return;
        }
        JSONObject jSONObject2 = new JSONObject();
        try {
            jSONObject2.put("marqueeMsg", jSONObject);
            a(this.e, a, com.xiaomi.gamecenter.sdk.utils.a.a(jSONObject2.toString().getBytes()), this.e.getPackageName());
        } catch (JSONException unused) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:25:0x0174  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x0177  */
    @Override // com.xiaomi.gamecenter.sdk.anti.b
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(java.lang.String r27, com.xiaomi.gamecenter.sdk.anti.MiAntiState r28, com.xiaomi.gamecenter.sdk.anti.core.reporter.ReportResult r29) {
        /*
            Method dump skipped, instruction units count: 466
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.anti.AppAntiStateChangeListener.a(java.lang.String, com.xiaomi.gamecenter.sdk.anti.MiAntiState, com.xiaomi.gamecenter.sdk.anti.core.reporter.ReportResult):void");
    }
}
