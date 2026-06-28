package com.xiaomi.gamecenter.sdk.utils.imgLoader;

import android.content.Context;
import android.os.Handler;
import android.widget.ImageView;
import com.xiaomi.gamecenter.sdk.entry.Image;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.utils.HyUtils;
import java.util.LinkedList;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes3.dex */
public class c implements b {
    static final String a = "MiGameImgLoader";
    static final int b = -1;
    static final int c = 0;
    public static ChangeQuickRedirect changeQuickRedirect = null;
    static final int d = 1;
    static final int e = 2;
    private static volatile c q;
    private ExecutorService i;
    private Handler j;
    private String l;
    private ConcurrentHashMap<Integer, ImgLoadTask> m;
    private ConcurrentHashMap<ImageView, Integer> n;
    private LinkedList<e> o;
    private AtomicInteger p;
    private volatile boolean f = false;
    private volatile boolean g = false;
    private boolean h = false;
    private int k = -1;

    private c() {
    }

    public static c a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 2077, new Class[0], c.class);
        if (patchProxyResultProxy.isSupported) {
            return (c) patchProxyResultProxy.result;
        }
        if (q == null) {
            synchronized (c.class) {
                if (q == null) {
                    q = new c();
                }
            }
        }
        return q;
    }

    private void a(final Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 2078, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        this.f = true;
        if (this.m == null) {
            this.p = new AtomicInteger();
            this.m = new ConcurrentHashMap<>();
            this.p.getAndSet(0);
        }
        this.i = HyUtils.a();
        this.n = new ConcurrentHashMap<>();
        Handler handler = new Handler() { // from class: com.xiaomi.gamecenter.sdk.utils.imgLoader.ImageLoader$1
            public static ChangeQuickRedirect changeQuickRedirect;

            /* JADX WARN: Removed duplicated region for block: B:26:0x00c3  */
            @Override // android.os.Handler
            /*
                Code decompiled incorrectly, please refer to instructions dump.
                To view partially-correct add '--show-bad-code' argument
            */
            public void handleMessage(android.os.Message r9) {
                /*
                    Method dump skipped, instruction units count: 256
                    To view this dump add '--comments-level debug' option
                */
                throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.utils.imgLoader.ImageLoader$1.handleMessage(android.os.Message):void");
            }
        };
        this.j = handler;
        handler.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.utils.imgLoader.c.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() throws Throwable {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2084, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                d.a().a(context.getApplicationContext(), c.this.j);
            }
        });
    }

    public ImgLoadTask a(Context context, Image image) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, image}, this, changeQuickRedirect, false, SDefine.en, new Class[]{Context.class, Image.class}, ImgLoadTask.class);
        return patchProxyResultProxy.isSupported ? (ImgLoadTask) patchProxyResultProxy.result : a(context, image.getImagePath());
    }

    public ImgLoadTask a(Context context, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str}, this, changeQuickRedirect, false, 2079, new Class[]{Context.class, String.class}, ImgLoadTask.class);
        if (patchProxyResultProxy.isSupported) {
            return (ImgLoadTask) patchProxyResultProxy.result;
        }
        if (!this.f) {
            a(context);
        }
        this.l = str;
        ImgLoadTask imgLoadTaskA = new ImgLoadTask(this.p.get(), this.l, this).a(this.k);
        this.m.put(Integer.valueOf(imgLoadTaskA.c()), imgLoadTaskA);
        this.p.getAndIncrement();
        return imgLoadTaskA;
    }

    @Override // com.xiaomi.gamecenter.sdk.utils.imgLoader.b
    public void a(int i) {
        if (PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, SDefine.eo, new Class[]{Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        ConcurrentHashMap<ImageView, Integer> concurrentHashMap = this.n;
        if (concurrentHashMap == null) {
            Logger.e(a, "ImgList is null!");
        } else {
            if (!concurrentHashMap.containsKey(this.m.get(Integer.valueOf(i)).f())) {
                this.n.put(this.m.get(Integer.valueOf(i)).f(), Integer.valueOf(i));
                return;
            }
            ConcurrentHashMap<Integer, ImgLoadTask> concurrentHashMap2 = this.m;
            concurrentHashMap2.get(this.n.get(concurrentHashMap2.get(Integer.valueOf(i)).f())).d();
            this.n.put(this.m.get(Integer.valueOf(i)).f(), Integer.valueOf(i));
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.utils.imgLoader.b
    public void a(e eVar) {
        if (PatchProxy.proxy(new Object[]{eVar}, this, changeQuickRedirect, false, 2082, new Class[]{e.class}, Void.TYPE).isSupported || eVar == null) {
            return;
        }
        eVar.a(this.j);
        if (!this.g) {
            if (this.o == null) {
                this.o = new LinkedList<>();
            }
            this.o.add(eVar);
        } else {
            if (this.i == null) {
                this.i = HyUtils.a();
            }
            if (!this.h) {
                eVar.a();
            }
            this.i.submit(eVar);
        }
    }

    public c b(int i) {
        this.k = i;
        return this;
    }
}
