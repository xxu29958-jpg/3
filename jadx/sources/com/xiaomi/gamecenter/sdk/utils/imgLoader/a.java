package com.xiaomi.gamecenter.sdk.utils.imgLoader;

import cn.thinkingdata.core.router.TRouterMap;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import cz.msebera.android.httpclient.message.TokenParser;
import java.io.BufferedWriter;
import java.io.Closeable;
import java.io.EOFException;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.FilterOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.Reader;
import java.io.Writer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.concurrent.Callable;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes3.dex */
public final class a implements Closeable {
    static final String a = "journal";
    static final String b = "journal.tmp";
    static final String c = "journal.bkp";
    public static ChangeQuickRedirect changeQuickRedirect = null;
    static final String d = "libcore.io.DiskLruCache";
    static final String e = "1";
    static final long f = -1;
    private static final String j = "CLEAN";
    private static final String k = "DIRTY";
    private static final String l = "REMOVE";
    private static final String m = "READ";
    private final File n;
    private final File o;
    private final File p;
    private final File q;
    private final int r;
    private long s;
    private final int t;
    private Writer v;
    private int x;
    static final String g = "[a-z0-9_-]{1,120}";
    static final Pattern h = Pattern.compile(g);
    private static final OutputStream A = new OutputStream() { // from class: com.xiaomi.gamecenter.sdk.utils.imgLoader.a.2
        public static ChangeQuickRedirect changeQuickRedirect;

        @Override // java.io.OutputStream
        public void write(int i) throws IOException {
        }
    };
    private long u = 0;
    private final LinkedHashMap<String, b> w = new LinkedHashMap<>(0, 0.75f, true);
    private long y = 0;
    final ThreadPoolExecutor i = new ThreadPoolExecutor(0, 1, 60, TimeUnit.SECONDS, new LinkedBlockingQueue());
    private final Callable<Void> z = new Callable<Void>() { // from class: com.xiaomi.gamecenter.sdk.utils.imgLoader.a.1
        public static ChangeQuickRedirect changeQuickRedirect;

        public Void a() throws Exception {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.dV, new Class[0], Void.class);
            if (patchProxyResultProxy.isSupported) {
                return (Void) patchProxyResultProxy.result;
            }
            synchronized (a.this) {
                if (a.this.v == null) {
                    return null;
                }
                a.b(a.this);
                if (a.c(a.this)) {
                    a.d(a.this);
                    a.this.x = 0;
                }
                return null;
            }
        }

        /* JADX WARN: Type inference failed for: r0v3, types: [java.lang.Object, java.lang.Void] */
        @Override // java.util.concurrent.Callable
        public /* synthetic */ Void call() throws Exception {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2056, new Class[0], Object.class);
            if (!patchProxyResultProxy.isSupported) {
                return a();
            }
            ?? r0 = patchProxyResultProxy.result;
            return r0;
        }
    };

    /* JADX INFO: renamed from: com.xiaomi.gamecenter.sdk.utils.imgLoader.a$a, reason: collision with other inner class name */
    public final class C0077a {
        public static ChangeQuickRedirect changeQuickRedirect;
        private final b b;
        private final boolean[] c;
        private boolean d;
        private boolean e;

        /* JADX INFO: renamed from: com.xiaomi.gamecenter.sdk.utils.imgLoader.a$a$a, reason: collision with other inner class name */
        public class C0078a extends FilterOutputStream {
            public static ChangeQuickRedirect changeQuickRedirect;

            private C0078a(OutputStream outputStream) {
                super(outputStream);
            }

            @Override // java.io.FilterOutputStream, java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
            public void close() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.ee, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                try {
                    this.out.close();
                } catch (IOException unused) {
                    C0077a.this.d = true;
                }
            }

            @Override // java.io.FilterOutputStream, java.io.OutputStream, java.io.Flushable
            public void flush() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.ef, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                try {
                    this.out.flush();
                } catch (IOException unused) {
                    C0077a.this.d = true;
                }
            }

            @Override // java.io.FilterOutputStream, java.io.OutputStream
            public void write(int i) {
                if (PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, SDefine.ec, new Class[]{Integer.TYPE}, Void.TYPE).isSupported) {
                    return;
                }
                try {
                    this.out.write(i);
                } catch (IOException unused) {
                    C0077a.this.d = true;
                }
            }

            @Override // java.io.FilterOutputStream, java.io.OutputStream
            public void write(byte[] bArr, int i, int i2) {
                Object[] objArr = {bArr, new Integer(i), new Integer(i2)};
                ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
                Class cls = Integer.TYPE;
                if (PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, SDefine.ed, new Class[]{byte[].class, cls, cls}, Void.TYPE).isSupported) {
                    return;
                }
                try {
                    this.out.write(bArr, i, i2);
                } catch (IOException unused) {
                    C0077a.this.d = true;
                }
            }
        }

        private C0077a(b bVar) {
            this.b = bVar;
            this.c = bVar.d ? null : new boolean[a.this.t];
        }

        public InputStream a(int i) throws IOException {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, SDefine.dW, new Class[]{Integer.TYPE}, InputStream.class);
            if (patchProxyResultProxy.isSupported) {
                return (InputStream) patchProxyResultProxy.result;
            }
            synchronized (a.this) {
                if (this.b.e != this) {
                    throw new IllegalStateException();
                }
                if (!this.b.d) {
                    return null;
                }
                try {
                    return new FileInputStream(this.b.a(i));
                } catch (FileNotFoundException unused) {
                    return null;
                }
            }
        }

        public void a() throws Throwable {
            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.dZ, new Class[0], Void.TYPE).isSupported) {
                return;
            }
            if (this.d) {
                a.a(a.this, this, false);
                a.this.c(this.b.b);
            } else {
                a.a(a.this, this, true);
            }
            this.e = true;
        }

        public void a(int i, String str) throws Throwable {
            Throwable th;
            OutputStreamWriter outputStreamWriter;
            if (PatchProxy.proxy(new Object[]{new Integer(i), str}, this, changeQuickRedirect, false, SDefine.dY, new Class[]{Integer.TYPE, String.class}, Void.TYPE).isSupported) {
                return;
            }
            OutputStreamWriter outputStreamWriter2 = null;
            try {
                outputStreamWriter = new OutputStreamWriter(c(i), f.b);
            } catch (Throwable th2) {
                th = th2;
            }
            try {
                outputStreamWriter.write(str);
                f.a(outputStreamWriter);
            } catch (Throwable th3) {
                th = th3;
                outputStreamWriter2 = outputStreamWriter;
                f.a(outputStreamWriter2);
                throw th;
            }
        }

        public String b(int i) throws IOException {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, SDefine.dX, new Class[]{Integer.TYPE}, String.class);
            if (patchProxyResultProxy.isSupported) {
                return (String) patchProxyResultProxy.result;
            }
            InputStream inputStreamA = a(i);
            if (inputStreamA != null) {
                return a.a(inputStreamA);
            }
            return null;
        }

        public void b() throws Throwable {
            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.ea, new Class[0], Void.TYPE).isSupported) {
                return;
            }
            a.a(a.this, this, false);
        }

        public OutputStream c(int i) throws IOException {
            FileOutputStream fileOutputStream;
            C0078a c0078a;
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 2059, new Class[]{Integer.TYPE}, OutputStream.class);
            if (patchProxyResultProxy.isSupported) {
                return (OutputStream) patchProxyResultProxy.result;
            }
            if (i < 0 || i >= a.this.t) {
                throw new IllegalArgumentException("Expected index " + i + " to be greater than 0 and less than the maximum value count of " + a.this.t);
            }
            synchronized (a.this) {
                if (this.b.e != this) {
                    throw new IllegalStateException();
                }
                if (!this.b.d) {
                    this.c[i] = true;
                }
                File fileB = this.b.b(i);
                try {
                    fileOutputStream = new FileOutputStream(fileB);
                } catch (FileNotFoundException unused) {
                    a.this.n.mkdirs();
                    try {
                        fileOutputStream = new FileOutputStream(fileB);
                    } catch (FileNotFoundException unused2) {
                        return a.A;
                    }
                }
                c0078a = new C0078a(fileOutputStream);
            }
            return c0078a;
        }

        public void c() throws Throwable {
            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.eb, new Class[0], Void.TYPE).isSupported || this.e) {
                return;
            }
            try {
                b();
            } catch (IOException unused) {
            }
        }
    }

    public final class b {
        public static ChangeQuickRedirect changeQuickRedirect;
        private final String b;
        private final long[] c;
        private boolean d;
        private C0077a e;
        private long f;

        private b(String str) {
            this.b = str;
            this.c = new long[a.this.t];
        }

        static /* synthetic */ void a(b bVar, String[] strArr) throws IOException {
            if (PatchProxy.proxy(new Object[]{bVar, strArr}, null, changeQuickRedirect, true, SDefine.ek, new Class[]{b.class, String[].class}, Void.TYPE).isSupported) {
                return;
            }
            bVar.a(strArr);
        }

        private void a(String[] strArr) throws IOException {
            if (PatchProxy.proxy(new Object[]{strArr}, this, changeQuickRedirect, false, 2069, new Class[]{String[].class}, Void.TYPE).isSupported) {
                return;
            }
            if (strArr.length != a.this.t) {
                throw b(strArr);
            }
            for (int i = 0; i < strArr.length; i++) {
                try {
                    this.c[i] = Long.parseLong(strArr[i]);
                } catch (NumberFormatException unused) {
                    throw b(strArr);
                }
            }
        }

        private IOException b(String[] strArr) throws IOException {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{strArr}, this, changeQuickRedirect, false, SDefine.eh, new Class[]{String[].class}, IOException.class);
            if (patchProxyResultProxy.isSupported) {
                return (IOException) patchProxyResultProxy.result;
            }
            throw new IOException("unexpected journal line: " + Arrays.toString(strArr));
        }

        public File a(int i) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, SDefine.ei, new Class[]{Integer.TYPE}, File.class);
            if (patchProxyResultProxy.isSupported) {
                return (File) patchProxyResultProxy.result;
            }
            return new File(a.this.n, this.b + TRouterMap.DOT + i);
        }

        public String a() throws IOException {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.eg, new Class[0], String.class);
            if (patchProxyResultProxy.isSupported) {
                return (String) patchProxyResultProxy.result;
            }
            StringBuilder sb = new StringBuilder();
            for (long j : this.c) {
                sb.append(TokenParser.SP);
                sb.append(j);
            }
            return sb.toString();
        }

        public File b(int i) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, SDefine.ej, new Class[]{Integer.TYPE}, File.class);
            if (patchProxyResultProxy.isSupported) {
                return (File) patchProxyResultProxy.result;
            }
            return new File(a.this.n, this.b + TRouterMap.DOT + i + ".tmp");
        }
    }

    public final class c implements Closeable {
        public static ChangeQuickRedirect changeQuickRedirect;
        private final String b;
        private final long c;
        private final InputStream[] d;
        private final long[] e;

        private c(String str, long j, InputStream[] inputStreamArr, long[] jArr) {
            this.b = str;
            this.c = j;
            this.d = inputStreamArr;
            this.e = jArr;
        }

        public C0077a a() throws IOException {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.el, new Class[0], C0077a.class);
            return patchProxyResultProxy.isSupported ? (C0077a) patchProxyResultProxy.result : a.a(a.this, this.b, this.c);
        }

        public InputStream a(int i) {
            return this.d[i];
        }

        public String b(int i) throws IOException {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, SDefine.em, new Class[]{Integer.TYPE}, String.class);
            return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : a.a(a(i));
        }

        public long c(int i) {
            return this.e[i];
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public void close() {
            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2076, new Class[0], Void.TYPE).isSupported) {
                return;
            }
            for (InputStream inputStream : this.d) {
                f.a(inputStream);
            }
        }
    }

    private a(File file, int i, int i2, long j2) {
        this.n = file;
        this.r = i;
        this.o = new File(file, a);
        this.p = new File(file, b);
        this.q = new File(file, c);
        this.t = i2;
        this.s = j2;
    }

    static /* synthetic */ C0077a a(a aVar, String str, long j2) throws IOException {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{aVar, str, new Long(j2)}, null, changeQuickRedirect, true, SDefine.dS, new Class[]{a.class, String.class, Long.TYPE}, C0077a.class);
        return patchProxyResultProxy.isSupported ? (C0077a) patchProxyResultProxy.result : aVar.a(str, j2);
    }

    private synchronized C0077a a(String str, long j2) throws Throwable {
        try {
            try {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, new Long(j2)}, this, changeQuickRedirect, false, 2037, new Class[]{String.class, Long.TYPE}, C0077a.class);
                if (patchProxyResultProxy.isSupported) {
                    return (C0077a) patchProxyResultProxy.result;
                }
                l();
                e(str);
                b bVar = this.w.get(str);
                if (j2 != f && (bVar == null || bVar.f != j2)) {
                    return null;
                }
                if (bVar == null) {
                    bVar = new b(str);
                    this.w.put(str, bVar);
                } else if (bVar.e != null) {
                    return null;
                }
                C0077a c0077a = new C0077a(bVar);
                bVar.e = c0077a;
                this.v.write("DIRTY " + str + '\n');
                this.v.flush();
                return c0077a;
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            throw th;
        }
    }

    public static a a(File file, int i, int i2, long j2) throws Throwable {
        Object[] objArr = {file, new Integer(i), new Integer(i2), new Long(j2)};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Integer.TYPE;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, null, changeQuickRedirect2, true, SDefine.dD, new Class[]{File.class, cls, cls, Long.TYPE}, a.class);
        if (patchProxyResultProxy.isSupported) {
            return (a) patchProxyResultProxy.result;
        }
        if (j2 <= 0) {
            throw new IllegalArgumentException("maxSize <= 0");
        }
        if (i2 <= 0) {
            throw new IllegalArgumentException("valueCount <= 0");
        }
        File file2 = new File(file, c);
        if (file2.exists()) {
            File file3 = new File(file, a);
            if (file3.exists()) {
                file2.delete();
            } else {
                a(file2, file3, false);
            }
        }
        a aVar = new a(file, i, i2, j2);
        if (aVar.o.exists()) {
            try {
                aVar.h();
                aVar.i();
                return aVar;
            } catch (IOException e2) {
                System.out.println("DiskLruCache " + file + " is corrupt: " + e2.getMessage() + ", removing");
                aVar.f();
            }
        }
        file.mkdirs();
        a aVar2 = new a(file, i, i2, j2);
        aVar2.j();
        return aVar2;
    }

    static /* synthetic */ String a(InputStream inputStream) throws IOException {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{inputStream}, null, changeQuickRedirect, true, SDefine.dT, new Class[]{InputStream.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : b(inputStream);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private synchronized void a(C0077a c0077a, boolean z) throws Throwable {
        try {
            try {
                if (PatchProxy.proxy(new Object[]{c0077a, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 2039, new Class[]{C0077a.class, Boolean.TYPE}, Void.TYPE).isSupported) {
                    return;
                }
                b bVar = c0077a.b;
                if (bVar.e != c0077a) {
                    throw new IllegalStateException();
                }
                if (z && !bVar.d) {
                    for (int i = 0; i < this.t; i++) {
                        if (!c0077a.c[i]) {
                            c0077a.b();
                            throw new IllegalStateException("Newly created entry didn't create value for index " + i);
                        }
                        if (!bVar.b(i).exists()) {
                            c0077a.b();
                            return;
                        }
                    }
                }
                for (int i2 = 0; i2 < this.t; i2++) {
                    File fileB = bVar.b(i2);
                    if (!z) {
                        a(fileB);
                    } else if (fileB.exists()) {
                        File fileA = bVar.a(i2);
                        fileB.renameTo(fileA);
                        long j2 = bVar.c[i2];
                        long length = fileA.length();
                        bVar.c[i2] = length;
                        this.u = (this.u - j2) + length;
                    }
                }
                this.x++;
                bVar.e = null;
                if (((bVar.d ? 1 : 0) | (z ? 1 : 0)) != 0) {
                    bVar.d = true;
                    this.v.write("CLEAN " + bVar.b + bVar.a() + '\n');
                    if (z) {
                        long j3 = this.y;
                        this.y = 1 + j3;
                        bVar.f = j3;
                    }
                } else {
                    this.w.remove(bVar.b);
                    this.v.write("REMOVE " + bVar.b + '\n');
                }
                this.v.flush();
                if (this.u > this.s || k()) {
                    this.i.submit(this.z);
                }
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    static /* synthetic */ void a(a aVar, C0077a c0077a, boolean z) throws Throwable {
        if (PatchProxy.proxy(new Object[]{aVar, c0077a, new Byte(z ? (byte) 1 : (byte) 0)}, null, changeQuickRedirect, true, SDefine.dU, new Class[]{a.class, C0077a.class, Boolean.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        aVar.a(c0077a, z);
    }

    private static void a(File file) throws IOException {
        if (!PatchProxy.proxy(new Object[]{file}, null, changeQuickRedirect, true, 2033, new Class[]{File.class}, Void.TYPE).isSupported && file.exists() && !file.delete()) {
            throw new IOException();
        }
    }

    private static void a(File file, File file2, boolean z) throws IOException {
        if (PatchProxy.proxy(new Object[]{file, file2, new Byte(z ? (byte) 1 : (byte) 0)}, null, changeQuickRedirect, true, 2034, new Class[]{File.class, File.class, Boolean.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        if (z) {
            a(file2);
        }
        if (!file.renameTo(file2)) {
            throw new IOException();
        }
    }

    private static String b(InputStream inputStream) throws IOException {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{inputStream}, null, changeQuickRedirect, true, 2048, new Class[]{InputStream.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : f.a((Reader) new InputStreamReader(inputStream, f.b));
    }

    static /* synthetic */ void b(a aVar) throws Throwable {
        if (PatchProxy.proxy(new Object[]{aVar}, null, changeQuickRedirect, true, 2049, new Class[]{a.class}, Void.TYPE).isSupported) {
            return;
        }
        aVar.m();
    }

    static /* synthetic */ boolean c(a aVar) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{aVar}, null, changeQuickRedirect, true, SDefine.dQ, new Class[]{a.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : aVar.k();
    }

    static /* synthetic */ void d(a aVar) throws Throwable {
        if (PatchProxy.proxy(new Object[]{aVar}, null, changeQuickRedirect, true, SDefine.dR, new Class[]{a.class}, Void.TYPE).isSupported) {
            return;
        }
        aVar.j();
    }

    private void d(String str) throws IOException {
        String strSubstring;
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, SDefine.dG, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        int iIndexOf = str.indexOf(32);
        if (iIndexOf == -1) {
            throw new IOException("unexpected journal line: " + str);
        }
        int i = iIndexOf + 1;
        int iIndexOf2 = str.indexOf(32, i);
        if (iIndexOf2 == -1) {
            strSubstring = str.substring(i);
            if (iIndexOf == 6 && str.startsWith(l)) {
                this.w.remove(strSubstring);
                return;
            }
        } else {
            strSubstring = str.substring(i, iIndexOf2);
        }
        b bVar = this.w.get(strSubstring);
        if (bVar == null) {
            bVar = new b(strSubstring);
            this.w.put(strSubstring, bVar);
        }
        if (iIndexOf2 != -1 && iIndexOf == 5 && str.startsWith(j)) {
            String[] strArrSplit = str.substring(iIndexOf2 + 1).split(" ");
            bVar.d = true;
            bVar.e = null;
            b.a(bVar, strArrSplit);
            return;
        }
        if (iIndexOf2 == -1 && iIndexOf == 5 && str.startsWith(k)) {
            bVar.e = new C0077a(bVar);
        } else {
            if (iIndexOf2 == -1 && iIndexOf == 4 && str.startsWith(m)) {
                return;
            }
            throw new IOException("unexpected journal line: " + str);
        }
    }

    private void e(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, SDefine.dP, new Class[]{String.class}, Void.TYPE).isSupported || h.matcher(str).matches()) {
            return;
        }
        throw new IllegalArgumentException("keys must match regex [a-z0-9_-]{1,120}: \"" + str + "\"");
    }

    private void h() throws IOException {
        int i = 0;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.dE, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        StrictLineReader strictLineReader = new StrictLineReader(new FileInputStream(this.o), f.a);
        try {
            String strA = strictLineReader.a();
            String strA2 = strictLineReader.a();
            String strA3 = strictLineReader.a();
            String strA4 = strictLineReader.a();
            String strA5 = strictLineReader.a();
            if (!d.equals(strA) || !"1".equals(strA2) || !Integer.toString(this.r).equals(strA3) || !Integer.toString(this.t).equals(strA4) || !"".equals(strA5)) {
                throw new IOException("unexpected journal header: [" + strA + ", " + strA2 + ", " + strA4 + ", " + strA5 + "]");
            }
            while (true) {
                try {
                    d(strictLineReader.a());
                    i++;
                } catch (EOFException unused) {
                    this.x = i - this.w.size();
                    if (strictLineReader.b()) {
                        j();
                    } else {
                        this.v = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(this.o, true), f.a));
                    }
                    f.a(strictLineReader);
                    return;
                }
            }
        } catch (Throwable th) {
            f.a(strictLineReader);
            throw th;
        }
    }

    private void i() throws IOException {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.dH, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        a(this.p);
        Iterator<b> it = this.w.values().iterator();
        while (it.hasNext()) {
            b next = it.next();
            if (next.e == null) {
                for (int i = 0; i < this.t; i++) {
                    this.u += next.c[i];
                }
            } else {
                next.e = null;
                for (int i2 = 0; i2 < this.t; i2++) {
                    a(next.a(i2));
                    a(next.b(i2));
                }
                it.remove();
            }
        }
    }

    private synchronized void j() throws Throwable {
        StringBuilder sb;
        try {
        } catch (Throwable th) {
            th = th;
        }
        try {
            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2032, new Class[0], Void.TYPE).isSupported) {
                return;
            }
            Writer writer = this.v;
            if (writer != null) {
                writer.close();
            }
            BufferedWriter bufferedWriter = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(this.p), f.a));
            try {
                bufferedWriter.write(d);
                bufferedWriter.write("\n");
                bufferedWriter.write("1");
                bufferedWriter.write("\n");
                bufferedWriter.write(Integer.toString(this.r));
                bufferedWriter.write("\n");
                bufferedWriter.write(Integer.toString(this.t));
                bufferedWriter.write("\n");
                bufferedWriter.write("\n");
                for (b bVar : this.w.values()) {
                    if (bVar.e != null) {
                        sb = new StringBuilder();
                        sb.append("DIRTY ");
                        sb.append(bVar.b);
                        sb.append('\n');
                    } else {
                        sb = new StringBuilder();
                        sb.append("CLEAN ");
                        sb.append(bVar.b);
                        sb.append(bVar.a());
                        sb.append('\n');
                    }
                    bufferedWriter.write(sb.toString());
                }
                bufferedWriter.close();
                if (this.o.exists()) {
                    a(this.o, this.q, true);
                }
                a(this.p, this.o, false);
                this.q.delete();
                this.v = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(this.o, true), f.a));
            } catch (Throwable th2) {
                bufferedWriter.close();
                throw th2;
            }
        } catch (Throwable th3) {
            th = th3;
            throw th;
        }
    }

    private boolean k() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.dI, new Class[0], Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        int i = this.x;
        return i >= 2000 && i >= this.w.size();
    }

    private void l() {
        if (!PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.dK, new Class[0], Void.TYPE).isSupported && this.v == null) {
            throw new IllegalStateException("cache is closed");
        }
    }

    private void m() throws Throwable {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.dN, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        while (this.u > this.s) {
            c(this.w.entrySet().iterator().next().getKey());
        }
    }

    public synchronized c a(String str) throws IOException {
        InputStream inputStream;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 2035, new Class[]{String.class}, c.class);
        if (patchProxyResultProxy.isSupported) {
            return (c) patchProxyResultProxy.result;
        }
        l();
        e(str);
        b bVar = this.w.get(str);
        if (bVar == null) {
            return null;
        }
        if (!bVar.d) {
            return null;
        }
        InputStream[] inputStreamArr = new InputStream[this.t];
        for (int i = 0; i < this.t; i++) {
            try {
                inputStreamArr[i] = new FileInputStream(bVar.a(i));
            } catch (FileNotFoundException unused) {
                for (int i2 = 0; i2 < this.t && (inputStream = inputStreamArr[i2]) != null; i2++) {
                    f.a(inputStream);
                }
                return null;
            }
        }
        this.x++;
        this.v.append((CharSequence) ("READ " + str + '\n'));
        if (k()) {
            this.i.submit(this.z);
        }
        return new c(str, bVar.f, inputStreamArr, bVar.c);
    }

    public File a() {
        return this.n;
    }

    public synchronized void a(long j2) throws Throwable {
        try {
            try {
                if (PatchProxy.proxy(new Object[]{new Long(j2)}, this, changeQuickRedirect, false, 2038, new Class[]{Long.TYPE}, Void.TYPE).isSupported) {
                    return;
                }
                this.s = j2;
                this.i.submit(this.z);
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            throw th;
        }
    }

    public synchronized long b() {
        return this.s;
    }

    public C0077a b(String str) throws IOException {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 2036, new Class[]{String.class}, C0077a.class);
        return patchProxyResultProxy.isSupported ? (C0077a) patchProxyResultProxy.result : a(str, f);
    }

    public synchronized long c() {
        return this.u;
    }

    public synchronized boolean c(String str) throws Throwable {
        try {
            try {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, SDefine.dJ, new Class[]{String.class}, Boolean.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Boolean) patchProxyResultProxy.result).booleanValue();
                }
                l();
                e(str);
                b bVar = this.w.get(str);
                if (bVar != null && bVar.e == null) {
                    for (int i = 0; i < this.t; i++) {
                        File fileA = bVar.a(i);
                        if (fileA.exists() && !fileA.delete()) {
                            throw new IOException("failed to delete " + fileA);
                        }
                        this.u -= bVar.c[i];
                        bVar.c[i] = 0;
                    }
                    this.x++;
                    this.v.append((CharSequence) ("REMOVE " + str + '\n'));
                    this.w.remove(str);
                    if (k()) {
                        this.i.submit(this.z);
                    }
                    return true;
                }
                return false;
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public synchronized void close() throws Throwable {
        try {
            try {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.dM, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                if (this.v == null) {
                    return;
                }
                for (b bVar : new ArrayList(this.w.values())) {
                    if (bVar.e != null) {
                        bVar.e.b();
                    }
                }
                m();
                this.v.close();
                this.v = null;
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    public synchronized boolean d() {
        return this.v == null;
    }

    public synchronized void e() throws Throwable {
        try {
            try {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.dL, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                l();
                m();
                this.v.flush();
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    public void f() throws Throwable {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.dO, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        close();
        f.a(this.n);
    }
}
