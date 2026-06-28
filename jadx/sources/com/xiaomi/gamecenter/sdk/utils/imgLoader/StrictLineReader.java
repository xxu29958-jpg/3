package com.xiaomi.gamecenter.sdk.utils.imgLoader;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import java.io.Closeable;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes3.dex */
public class StrictLineReader implements Closeable {
    private static final byte a = 13;
    private static final byte b = 10;
    public static ChangeQuickRedirect changeQuickRedirect;
    private final InputStream c;
    private final Charset d;
    private byte[] e;
    private int f;
    private int g;

    public StrictLineReader(InputStream inputStream, int i, Charset charset) {
        if (inputStream == null || charset == null) {
            throw null;
        }
        if (i < 0) {
            throw new IllegalArgumentException("capacity <= 0");
        }
        if (!charset.equals(f.a)) {
            throw new IllegalArgumentException("Unsupported encoding");
        }
        this.c = inputStream;
        this.d = charset;
        this.e = new byte[i];
    }

    public StrictLineReader(InputStream inputStream, Charset charset) {
        this(inputStream, 8192, charset);
    }

    private void c() throws IOException {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2123, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        InputStream inputStream = this.c;
        byte[] bArr = this.e;
        int i = inputStream.read(bArr, 0, bArr.length);
        if (i == -1) {
            throw new EOFException();
        }
        this.f = 0;
        this.g = i;
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x0045  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public java.lang.String a() throws java.io.IOException {
        /*
            r8 = this;
            r0 = 0
            java.lang.Object[] r1 = new java.lang.Object[r0]
            com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect r3 = com.xiaomi.gamecenter.sdk.utils.imgLoader.StrictLineReader.changeQuickRedirect
            java.lang.Class[] r6 = new java.lang.Class[r0]
            java.lang.Class<java.lang.String> r7 = java.lang.String.class
            r4 = 0
            r5 = 2122(0x84a, float:2.974E-42)
            r2 = r8
            com.xiaomi.gamecenter.sdk.robust.PatchProxyResult r0 = com.xiaomi.gamecenter.sdk.robust.PatchProxy.proxy(r1, r2, r3, r4, r5, r6, r7)
            boolean r1 = r0.isSupported
            if (r1 == 0) goto L1a
            java.lang.Object r0 = r0.result
            java.lang.String r0 = (java.lang.String) r0
            return r0
        L1a:
            java.io.InputStream r1 = r2.c
            monitor-enter(r1)
            byte[] r0 = r2.e     // Catch: java.lang.Throwable -> La5
            if (r0 == 0) goto L9d
            int r0 = r2.f     // Catch: java.lang.Throwable -> La5
            int r3 = r2.g     // Catch: java.lang.Throwable -> La5
            if (r0 < r3) goto L2a
            r8.c()     // Catch: java.lang.Throwable -> La5
        L2a:
            int r0 = r2.f     // Catch: java.lang.Throwable -> La5
        L2c:
            int r3 = r2.g     // Catch: java.lang.Throwable -> La5
            r4 = 10
            if (r0 == r3) goto L5f
            byte[] r3 = r2.e     // Catch: java.lang.Throwable -> La5
            r5 = r3[r0]     // Catch: java.lang.Throwable -> La5
            if (r5 != r4) goto L5c
            int r4 = r2.f     // Catch: java.lang.Throwable -> La5
            if (r0 == r4) goto L45
            int r4 = r0 + (-1)
            r3 = r3[r4]     // Catch: java.lang.Throwable -> La5
            r5 = 13
            if (r3 != r5) goto L45
            goto L46
        L45:
            r4 = r0
        L46:
            java.lang.String r3 = new java.lang.String     // Catch: java.lang.Throwable -> La5
            byte[] r5 = r2.e     // Catch: java.lang.Throwable -> La5
            int r6 = r2.f     // Catch: java.lang.Throwable -> La5
            int r4 = r4 - r6
            java.nio.charset.Charset r7 = r2.d     // Catch: java.lang.Throwable -> La5
            java.lang.String r7 = r7.name()     // Catch: java.lang.Throwable -> La5
            r3.<init>(r5, r6, r4, r7)     // Catch: java.lang.Throwable -> La5
            int r0 = r0 + 1
            r2.f = r0     // Catch: java.lang.Throwable -> La5
            monitor-exit(r1)     // Catch: java.lang.Throwable -> La5
            return r3
        L5c:
            int r0 = r0 + 1
            goto L2c
        L5f:
            com.xiaomi.gamecenter.sdk.utils.imgLoader.StrictLineReader$1 r0 = new com.xiaomi.gamecenter.sdk.utils.imgLoader.StrictLineReader$1     // Catch: java.lang.Throwable -> La5
            int r3 = r2.g     // Catch: java.lang.Throwable -> La5
            int r5 = r2.f     // Catch: java.lang.Throwable -> La5
            int r3 = r3 - r5
            int r3 = r3 + 80
            r0.<init>(r3)     // Catch: java.lang.Throwable -> La5
        L6b:
            byte[] r3 = r2.e     // Catch: java.lang.Throwable -> La5
            int r5 = r2.f     // Catch: java.lang.Throwable -> La5
            int r6 = r2.g     // Catch: java.lang.Throwable -> La5
            int r6 = r6 - r5
            r0.write(r3, r5, r6)     // Catch: java.lang.Throwable -> La5
            r3 = -1
            r2.g = r3     // Catch: java.lang.Throwable -> La5
            r8.c()     // Catch: java.lang.Throwable -> La5
            int r3 = r2.f     // Catch: java.lang.Throwable -> La5
        L7d:
            int r5 = r2.g     // Catch: java.lang.Throwable -> La5
            if (r3 == r5) goto L6b
            byte[] r5 = r2.e     // Catch: java.lang.Throwable -> La5
            r6 = r5[r3]     // Catch: java.lang.Throwable -> La5
            if (r6 != r4) goto L9a
            int r4 = r2.f     // Catch: java.lang.Throwable -> La5
            if (r3 == r4) goto L90
            int r6 = r3 - r4
            r0.write(r5, r4, r6)     // Catch: java.lang.Throwable -> La5
        L90:
            int r3 = r3 + 1
            r2.f = r3     // Catch: java.lang.Throwable -> La5
            java.lang.String r0 = r0.toString()     // Catch: java.lang.Throwable -> La5
            monitor-exit(r1)     // Catch: java.lang.Throwable -> La5
            return r0
        L9a:
            int r3 = r3 + 1
            goto L7d
        L9d:
            java.io.IOException r0 = new java.io.IOException     // Catch: java.lang.Throwable -> La5
            java.lang.String r3 = "LineReader is closed"
            r0.<init>(r3)     // Catch: java.lang.Throwable -> La5
            throw r0     // Catch: java.lang.Throwable -> La5
        La5:
            r0 = move-exception
            monitor-exit(r1)     // Catch: java.lang.Throwable -> La5
            throw r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.utils.imgLoader.StrictLineReader.a():java.lang.String");
    }

    public boolean b() {
        return this.g == -1;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2121, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        synchronized (this.c) {
            if (this.e != null) {
                this.e = null;
                this.c.close();
            }
        }
    }
}
