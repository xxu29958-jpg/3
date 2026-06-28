package com.xiaomi.gamecenter.sdk.anti.ui;

import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.anti.MiAntiSDK;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;

/* JADX INFO: loaded from: classes3.dex */
public class b {
    private static final b a = new b();
    public static ChangeQuickRedirect changeQuickRedirect;
    private Context b;

    private b() {
    }

    public static b a() {
        return a;
    }

    public void a(Context context) {
        this.b = context;
    }

    public void a(String str, int i, String str2, String str3, String str4, int i2, boolean z, String str5, long j) {
        Object[] objArr = {str, new Integer(i), str2, str3, str4, new Integer(i2), new Byte(z ? (byte) 1 : (byte) 0), str5, new Long(j)};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Integer.TYPE;
        if (PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 533, new Class[]{String.class, cls, String.class, String.class, String.class, cls, Boolean.TYPE, String.class, Long.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        Intent intent = new Intent(this.b, (Class<?>) MiAntiAlertActivity.class);
        intent.putExtra(MiAntiAlertActivity.a, str);
        intent.putExtra(MiAntiAlertActivity.b, i);
        intent.putExtra(MiAntiAlertActivity.c, str2);
        intent.putExtra(MiAntiAlertActivity.d, str3);
        intent.putExtra(MiAntiAlertActivity.e, str4);
        intent.putExtra(MiAntiAlertActivity.e, str4);
        intent.putExtra(MiAntiAlertActivity.f, i2);
        intent.putExtra(MiAntiAlertActivity.h, str5);
        intent.putExtra(MiAntiAlertActivity.g, z);
        intent.putExtra(MiAntiAlertActivity.i, j);
        Logger.i(MiAntiSDK.a, "try to show cover as MiAntiAlertActivity");
        if (!TextUtils.equals(str, MiAntiSDK.e()) || MiAntiSDK.f() == null) {
            return;
        }
        MiAntiSDK.f().startActivity(intent);
    }

    public boolean b() {
        return this.b != null;
    }
}
