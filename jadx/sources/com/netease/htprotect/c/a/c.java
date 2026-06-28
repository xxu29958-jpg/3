package com.netease.htprotect.c.a;

import android.content.Context;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    public interface a {
        void a(Context context, String[] strArr, String str, File file);
    }

    public interface b {
        void a(String str);

        String[] a();

        void b(String str);

        String c(String str);

        String d(String str);
    }

    /* JADX INFO: renamed from: com.netease.htprotect.c.a.c$c, reason: collision with other inner class name */
    public interface InterfaceC0051c {
        void a();

        void b();
    }

    public interface d {
        void a();
    }

    private c() {
    }

    private static com.netease.htprotect.c.a.d a() {
        return new com.netease.htprotect.c.a.d().a();
    }

    private static com.netease.htprotect.c.a.d a(d dVar) {
        return new com.netease.htprotect.c.a.d().a(dVar);
    }

    private static void a(Context context, String str) {
        a(context, str, null, null);
    }

    private static void a(Context context, String str, InterfaceC0051c interfaceC0051c) {
        a(context, str, null, interfaceC0051c);
    }

    private static void a(Context context, String str, String str2) {
        a(context, str, str2, null);
    }

    public static void a(Context context, String str, String str2, InterfaceC0051c interfaceC0051c) {
        new com.netease.htprotect.c.a.d().a(context, str, str2, interfaceC0051c);
    }

    private static com.netease.htprotect.c.a.d b() {
        return new com.netease.htprotect.c.a.d().b();
    }
}
