package com.netease.mobsec.sdk.oaid;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.os.IBinder;
import android.os.IInterface;
import com.netease.mobsec.sdk.oaid.k;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public class h {
    public static final ThreadPoolExecutor a = new ThreadPoolExecutor(0, 3, 60, TimeUnit.SECONDS, new LinkedBlockingQueue(2048), new ThreadPoolExecutor.DiscardPolicy());

    public static final class a {
        public final String a;

        public a(String str, boolean z) {
            this.a = str;
        }
    }

    public static a a(Context context) {
        k c0059a;
        try {
            context.getPackageManager().getPackageInfo(f.a(context), 128);
            i iVar = new i();
            Intent intent = new Intent("com.uodis.opendevice.OPENIDS_SERVICE");
            intent.setPackage(f.a(context));
            if (!context.bindService(intent, iVar, 1)) {
                return null;
            }
            try {
                IBinder iBinderA = iVar.a();
                int i = k.a.a;
                if (iBinderA == null) {
                    c0059a = null;
                } else {
                    IInterface iInterfaceQueryLocalInterface = iBinderA.queryLocalInterface(com.alipay.sdk.m.c.b.a);
                    c0059a = (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof k)) ? new k.a.C0059a(iBinderA) : (k) iInterfaceQueryLocalInterface;
                }
                a aVar = new a(c0059a.c(), c0059a.e());
                try {
                    context.unbindService(iVar);
                } catch (Exception unused) {
                }
                return aVar;
            } catch (Exception unused2) {
                context.unbindService(iVar);
                return null;
            } catch (Throwable th) {
                try {
                    context.unbindService(iVar);
                } catch (Exception unused3) {
                }
                throw th;
            }
        } catch (PackageManager.NameNotFoundException | Exception unused4) {
            return null;
        }
    }
}
