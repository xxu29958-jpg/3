package com.netease.htprotect.c.a.a;

import com.netease.htprotect.c.a.a.c;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/* JADX INFO: loaded from: classes.dex */
public final class j extends c.d {
    public j(f fVar, c.b bVar) throws IOException {
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(8);
        byteBufferAllocate.order(bVar.d ? ByteOrder.BIG_ENDIAN : ByteOrder.LITTLE_ENDIAN);
        this.a = fVar.b(byteBufferAllocate, bVar.g + ((long) (bVar.j * 0)) + 44);
    }
}
