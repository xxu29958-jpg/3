package com.xiaomi.gamecenter.sdk.ui.mifloat.menu;

import android.content.Context;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.ui.mifloat.message.MiMsgEntity;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;

/* JADX INFO: loaded from: classes3.dex */
public class a {
    private static final String a = Logger.DEF_TAG + ".MiFloatMenuManager";
    private static a b;
    public static ChangeQuickRedirect changeQuickRedirect;
    private Context c;
    private int d;
    private int e;
    private MiFloatMenuInfo f;
    private MiAppEntry g;
    private MiFloatMenuWindow h;
    private MiMsgEntity i;

    private a() {
    }

    public static a a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1529, new Class[0], a.class);
        if (patchProxyResultProxy.isSupported) {
            return (a) patchProxyResultProxy.result;
        }
        if (b == null) {
            synchronized (a.class) {
                if (b == null) {
                    b = new a();
                }
            }
        }
        return b;
    }

    private void g() {
        Context context;
        String str;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1532, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        int dimensionPixelSize = this.c.getResources().getDimensionPixelSize(ResourceUtils.g(this.c, "view_dimen_740"));
        int dimensionPixelSize2 = this.c.getResources().getDimensionPixelSize(ResourceUtils.g(this.c, "view_dimen_454"));
        if (this.f.a().size() <= 6) {
            if (this.f.a().size() > 4 && this.f.a().size() <= 6) {
                context = this.c;
                str = "view_dimen_704";
            }
            this.d = dimensionPixelSize;
            this.e = dimensionPixelSize2;
        }
        context = this.c;
        str = "view_dimen_954";
        dimensionPixelSize2 = this.c.getResources().getDimensionPixelSize(ResourceUtils.g(context, str));
        this.d = dimensionPixelSize;
        this.e = dimensionPixelSize2;
    }

    public void a(Context context, MiAppEntry miAppEntry) {
        this.c = context;
        this.g = miAppEntry;
    }

    public void a(MiFloatMenuInfo miFloatMenuInfo) {
        this.f = miFloatMenuInfo;
    }

    public void a(MiMsgEntity miMsgEntity) {
        if (PatchProxy.proxy(new Object[]{miMsgEntity}, this, changeQuickRedirect, false, 1533, new Class[]{MiMsgEntity.class}, Void.TYPE).isSupported) {
            return;
        }
        this.i = miMsgEntity;
        try {
            if (this.h == null || miMsgEntity == null) {
                return;
            }
            if (miMsgEntity.isMessagePoint()) {
                this.h.a();
            } else {
                this.h.b();
            }
            if (miMsgEntity.isGiftPackPoint()) {
                this.h.e();
            } else {
                this.h.f();
            }
            if (miMsgEntity.isGiftPoint()) {
                this.h.c();
            } else {
                this.h.d();
            }
        } catch (Exception e) {
            Logger.e(a, "refreshRedPoint error" + Logger.getStackTraceString(e));
        }
    }

    public void b() {
    }

    public MiFloatMenuWindow c() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1530, new Class[0], MiFloatMenuWindow.class);
        if (patchProxyResultProxy.isSupported) {
            return (MiFloatMenuWindow) patchProxyResultProxy.result;
        }
        MiFloatMenuInfo miFloatMenuInfo = this.f;
        if (miFloatMenuInfo == null || miFloatMenuInfo.a().size() == 0) {
            return null;
        }
        MiFloatMenuWindow miFloatMenuWindow = new MiFloatMenuWindow(this.c, this.g);
        this.h = miFloatMenuWindow;
        miFloatMenuWindow.a(this.f);
        g();
        a(this.i);
        return this.h;
    }

    public void d() {
        MiFloatMenuWindow miFloatMenuWindow;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1531, new Class[0], Void.TYPE).isSupported || (miFloatMenuWindow = this.h) == null) {
            return;
        }
        miFloatMenuWindow.g();
    }

    public int e() {
        return this.e;
    }

    public int f() {
        return this.d;
    }
}
