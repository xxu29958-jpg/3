package com.netease.htprotect.c.a;

import android.content.Context;
import android.util.Log;
import cn.thinkingdata.core.router.TRouterMap;
import com.netease.htprotect.c.a.c;
import java.io.File;
import java.io.FilenameFilter;
import java.io.IOException;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class d {
    private static final String g = "lib";
    protected final Set<String> a;
    protected final c.b b;
    protected final c.a c;
    protected boolean d;
    protected boolean e;
    protected c.d f;

    /* JADX INFO: renamed from: com.netease.htprotect.c.a.d$2, reason: invalid class name */
    final class AnonymousClass2 implements FilenameFilter {
        final /* synthetic */ String a;

        AnonymousClass2(String str) {
            this.a = str;
        }

        @Override // java.io.FilenameFilter
        public final boolean accept(File file, String str) {
            return str.startsWith(this.a);
        }
    }

    protected d() {
        this(new e(), new a());
    }

    private d(c.b bVar, c.a aVar) {
        this.a = new HashSet();
        this.b = bVar;
        this.c = aVar;
    }

    private static File a(Context context) {
        return context.getDir(g, 0);
    }

    private void a(Context context, String str) {
        a(context, str, (String) null, (c.InterfaceC0051c) null);
    }

    private void a(Context context, String str, c.InterfaceC0051c interfaceC0051c) {
        a(context, str, (String) null, interfaceC0051c);
    }

    private void a(Context context, String str, String str2) {
        a(context, str, str2, (c.InterfaceC0051c) null);
    }

    public static void a(String str, Object... objArr) {
        String.format(Locale.US, str, objArr);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(Context context, String str, String str2) {
        if (this.a.contains(str) && !this.d) {
            a("%s already loaded previously!", str);
            return;
        }
        try {
            this.b.a(str);
            this.a.add(str);
            a("%s (%s) was loaded normally!", str, str2);
        } catch (UnsatisfiedLinkError e) {
            a("Loading the library normally failed: %s", Log.getStackTraceString(e));
            a("%s (%s) was not loaded normally, re-linking...", str, str2);
            File fileC = c(context, str, str2);
            if (!fileC.exists() || this.d) {
                if (this.d) {
                    a("Forcing a re-link of %s (%s)...", str, str2);
                }
                File dir = context.getDir(g, 0);
                File fileC2 = c(context, str, str2);
                File[] fileArrListFiles = dir.listFiles(new AnonymousClass2(this.b.c(str)));
                if (fileArrListFiles != null) {
                    for (File file : fileArrListFiles) {
                        if (this.d || !file.getAbsolutePath().equals(fileC2.getAbsolutePath())) {
                            file.delete();
                        }
                    }
                }
                this.c.a(context, this.b.a(), this.b.c(str), fileC);
            }
            try {
                if (this.e) {
                    com.netease.htprotect.c.a.a.f fVar = null;
                    try {
                        com.netease.htprotect.c.a.a.f fVar2 = new com.netease.htprotect.c.a.a.f(fileC);
                        try {
                            List<String> listA = fVar2.a();
                            fVar2.close();
                            Iterator<String> it = listA.iterator();
                            while (it.hasNext()) {
                                a(context, this.b.d(it.next()), (String) null, (c.InterfaceC0051c) null);
                            }
                        } catch (Throwable th) {
                            th = th;
                            fVar = fVar2;
                            fVar.close();
                            throw th;
                        }
                    } catch (Throwable th2) {
                        th = th2;
                    }
                }
            } catch (IOException unused) {
            }
            this.b.b(fileC.getAbsolutePath());
            this.a.add(str);
            a("%s (%s) was re-linked!", str, str2);
        }
    }

    private File c(Context context, String str, String str2) {
        String strC = this.b.c(str);
        return f.a(str2) ? new File(context.getDir(g, 0), strC) : new File(context.getDir(g, 0), strC + TRouterMap.DOT + str2);
    }

    private static void c() {
    }

    private void d(Context context, String str, String str2) {
        File dir = context.getDir(g, 0);
        File fileC = c(context, str, str2);
        File[] fileArrListFiles = dir.listFiles(new AnonymousClass2(this.b.c(str)));
        if (fileArrListFiles == null) {
            return;
        }
        for (File file : fileArrListFiles) {
            if (this.d || !file.getAbsolutePath().equals(fileC.getAbsolutePath())) {
                file.delete();
            }
        }
    }

    public final d a() {
        this.d = true;
        return this;
    }

    public final d a(c.d dVar) {
        this.f = dVar;
        return this;
    }

    public final void a(final Context context, final String str, final String str2, final c.InterfaceC0051c interfaceC0051c) {
        if (context == null) {
            throw new IllegalArgumentException("Given context is null");
        }
        if (f.a(str)) {
            throw new IllegalArgumentException("Given library is either null or empty");
        }
        a("Beginning load of %s...", str);
        if (interfaceC0051c == null) {
            b(context, str, str2);
        } else {
            new Thread(new Runnable() { // from class: com.netease.htprotect.c.a.d.1
                @Override // java.lang.Runnable
                public final void run() {
                    try {
                        d.this.b(context, str, str2);
                    } catch (b | UnsatisfiedLinkError unused) {
                    }
                }
            }).start();
        }
    }

    public final d b() {
        this.e = true;
        return this;
    }
}
