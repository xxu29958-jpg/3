package com.xiaomi.gamecenter.channel.frs;

import java.io.File;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.Arrays;

/* JADX INFO: loaded from: classes3.dex */
public class b {
    private final int a;
    private final ByteBuffer b;
    private final int c;

    b(int i, ByteBuffer byteBuffer) {
        this.a = i;
        if (byteBuffer.order() != ByteOrder.LITTLE_ENDIAN) {
            throw new IllegalArgumentException("ByteBuffer byte order must be little endian");
        }
        this.b = byteBuffer;
        this.c = byteBuffer.remaining() + 12;
    }

    public static void a(File file, boolean z) {
        d.a(file, 1296648281, false);
    }

    public int a() {
        return this.a;
    }

    public byte[] b() {
        byte[] bArrArray = this.b.array();
        int iArrayOffset = this.b.arrayOffset();
        return Arrays.copyOfRange(bArrArray, this.b.position() + iArrayOffset, iArrayOffset + this.b.limit());
    }

    public int c() {
        return this.c;
    }
}
