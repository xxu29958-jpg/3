package com.xiaomi.gamecenter.sdk.anti.ui;

import android.app.Activity;
import android.os.Bundle;
import com.xiaomi.gamecenter.sdk.anti.MiAntiSDK;
import com.xiaomi.gamecenter.sdk.anti.MiAntiState;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;

/* JADX INFO: loaded from: classes3.dex */
public class MiAntiAlertActivity extends Activity {
    public static String a = "package";
    public static String b = "title_res";
    public static String c = "title";
    public static ChangeQuickRedirect changeQuickRedirect = null;
    public static String d = "content";
    public static String e = "ok_text";
    public static String f = "onclick_type";
    public static String g = "visitor_mode";
    public static String h = "antitype_key";
    public static String i = "remaintime_key";
    public static final int j = 1;
    public static final int k = 2;
    int l = 1;
    String m = "local";
    long n = 0;
    private a o;

    /* JADX INFO: renamed from: com.xiaomi.gamecenter.sdk.anti.ui.MiAntiAlertActivity$2, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass2 {
        static final /* synthetic */ int[] a;

        static {
            int[] iArr = new int[MiAntiState.valuesCustom().length];
            a = iArr;
            try {
                iArr[MiAntiState.STATE_20_MIN_TO_10_PM.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                a[MiAntiState.STATE_10_MIN_TO_10_PM.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                a[MiAntiState.STATE_20_MIN_LEFT.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                a[MiAntiState.STATE_10_MIN_LEFT.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:142:0x0553  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public android.view.View a() {
        /*
            Method dump skipped, instruction units count: 1368
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.anti.ui.MiAntiAlertActivity.a():android.view.View");
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (!PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 528, new Class[0], Void.TYPE).isSupported && this.l == 1) {
            MiAntiSDK.d(getPackageName());
            MiAntiSDK.a(getPackageName());
            super.onBackPressed();
        }
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        if (PatchProxy.proxy(new Object[]{bundle}, this, changeQuickRedirect, false, 526, new Class[]{Bundle.class}, Void.TYPE).isSupported) {
            return;
        }
        super.onCreate(bundle);
        setContentView(a());
        MiAntiSDK.a(false);
        MiAntiSDK.c(getPackageName());
    }

    @Override // android.app.Activity
    public void onDestroy() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 529, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        MiAntiSDK.d(getPackageName());
        super.onDestroy();
    }

    @Override // android.app.Activity
    public void onPause() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 531, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        overridePendingTransition(0, 0);
        super.onPause();
    }

    @Override // android.app.Activity
    public void onStart() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 530, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        getWindow().setWindowAnimations(0);
        super.onStart();
    }
}
