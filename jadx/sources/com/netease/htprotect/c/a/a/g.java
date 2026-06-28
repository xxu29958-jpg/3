package com.netease.htprotect.c.a.a;

import com.netease.htprotect.c.a.a.c;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/* JADX INFO: loaded from: classes.dex */
public final class g extends c.AbstractC0050c {
    public g(f fVar, c.b bVar, long j) throws IOException {
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(4);
        byteBufferAllocate.order(bVar.d ? ByteOrder.BIG_ENDIAN : ByteOrder.LITTLE_ENDIAN);
        long j2 = bVar.f + (j * ((long) bVar.h));
        this.c = fVar.b(byteBufferAllocate, j2);
        this.d = fVar.b(byteBufferAllocate, 4 + j2);
        this.e = fVar.b(byteBufferAllocate, 8 + j2);
        this.f = fVar.b(byteBufferAllocate, j2 + 20);
    }
}
