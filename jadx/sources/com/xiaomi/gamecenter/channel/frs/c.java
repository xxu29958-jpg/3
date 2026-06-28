package com.xiaomi.gamecenter.channel.frs;

import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public final class c {
    public static void a(File file, File file2, int i) throws com.xiaomi.gamecenter.channel.st.qw.b, IOException {
        com.xiaomi.gamecenter.channel.st.b bVarB = com.xiaomi.gamecenter.channel.st.c.b(file);
        if (i == 1896449818) {
            throw new RuntimeException("deleteIdValueByteBufferMap , idValue cant be signature scheme idValue  is empty");
        }
        Map mapA = com.xiaomi.gamecenter.channel.st.c.a((ByteBuffer) bVarB.b.a());
        if (!mapA.containsKey(1896449818)) {
            throw new com.xiaomi.gamecenter.channel.st.qw.b("No APK V2 Signature Scheme block in APK Signing Block");
        }
        if (!mapA.containsKey(Integer.valueOf(i))) {
            throw new com.xiaomi.gamecenter.channel.st.qw.b("No Block Id " + i + " in APK Signing Block");
        }
        mapA.remove(Integer.valueOf(i));
        ByteBuffer byteBufferA = com.xiaomi.gamecenter.channel.st.c.a(mapA);
        ByteBuffer byteBuffer = (ByteBuffer) bVarB.a.a();
        ByteBuffer byteBuffer2 = (ByteBuffer) bVarB.c.a();
        ByteBuffer byteBuffer3 = (ByteBuffer) bVarB.d.a();
        com.xiaomi.gamecenter.channel.st.qw.e.a(byteBuffer3, ((Long) bVarB.c.b()).longValue() - ((long) (((ByteBuffer) bVarB.b.a()).remaining() - byteBufferA.remaining())));
        RandomAccessFile randomAccessFile = new RandomAccessFile(file2, "rw");
        long jRemaining = byteBuffer.remaining() + byteBufferA.remaining() + byteBuffer2.remaining() + byteBuffer3.remaining();
        randomAccessFile.seek(0L);
        randomAccessFile.write(byteBuffer.array(), byteBuffer.arrayOffset() + byteBuffer.position(), byteBuffer.remaining());
        randomAccessFile.write(byteBufferA.array(), byteBufferA.arrayOffset() + byteBufferA.position(), byteBufferA.remaining());
        randomAccessFile.write(byteBuffer2.array(), byteBuffer2.arrayOffset() + byteBuffer2.position(), byteBuffer2.remaining());
        randomAccessFile.write(byteBuffer3.array(), byteBuffer3.arrayOffset() + byteBuffer3.position(), byteBuffer3.remaining());
        randomAccessFile.setLength(jRemaining);
    }
}
