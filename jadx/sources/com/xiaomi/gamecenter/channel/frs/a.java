package com.xiaomi.gamecenter.channel.frs;

import java.io.DataOutput;
import java.io.IOException;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.channels.FileChannel;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class a {
    private final List a = new ArrayList();

    a() {
    }

    public static long a(FileChannel fileChannel) throws IOException {
        long size = fileChannel.size();
        if (size < 22) {
            throw new IOException("APK too small for ZIP End of Central Directory (EOCD) record");
        }
        long j = size - 22;
        long jMin = Math.min(j, 65535L);
        int i = 0;
        while (true) {
            long j2 = i;
            if (j2 > jMin) {
                throw new IOException("ZIP End of Central Directory (EOCD) record not found");
            }
            long j3 = j - j2;
            ByteBuffer byteBufferAllocate = ByteBuffer.allocate(4);
            fileChannel.position(j3);
            fileChannel.read(byteBufferAllocate);
            byteBufferAllocate.order(ByteOrder.LITTLE_ENDIAN);
            if (byteBufferAllocate.getInt(0) == 101010256) {
                ByteBuffer byteBufferAllocate2 = ByteBuffer.allocate(2);
                fileChannel.position(j3 + 20);
                fileChannel.read(byteBufferAllocate2);
                byteBufferAllocate2.order(ByteOrder.LITTLE_ENDIAN);
                short s = byteBufferAllocate2.getShort(0);
                if (s == i) {
                    return s;
                }
            }
            i++;
        }
    }

    public static long a(FileChannel fileChannel, long j) throws IOException {
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(4);
        byteBufferAllocate.order(ByteOrder.LITTLE_ENDIAN);
        fileChannel.position((fileChannel.size() - j) - 6);
        fileChannel.read(byteBufferAllocate);
        return byteBufferAllocate.getInt(0);
    }

    private static ByteBuffer a(ByteBuffer byteBuffer, int i) {
        if (i < 0) {
            throw new IllegalArgumentException("size: " + i);
        }
        int iLimit = byteBuffer.limit();
        int iPosition = byteBuffer.position();
        int i2 = i + iPosition;
        if (i2 < iPosition || i2 > iLimit) {
            throw new BufferUnderflowException();
        }
        byteBuffer.limit(i2);
        try {
            ByteBuffer byteBufferSlice = byteBuffer.slice();
            byteBufferSlice.order(byteBuffer.order());
            byteBuffer.position(i2);
            return byteBufferSlice;
        } finally {
            byteBuffer.limit(iLimit);
        }
    }

    private static ByteBuffer a(ByteBuffer byteBuffer, int i, int i2) {
        if (i2 < 8) {
            throw new IllegalArgumentException("end < start: " + i2 + " < 8");
        }
        int iCapacity = byteBuffer.capacity();
        if (i2 > byteBuffer.capacity()) {
            throw new IllegalArgumentException("end > capacity: " + i2 + " > " + iCapacity);
        }
        int iLimit = byteBuffer.limit();
        int iPosition = byteBuffer.position();
        try {
            byteBuffer.position(0);
            byteBuffer.limit(i2);
            byteBuffer.position(8);
            ByteBuffer byteBufferSlice = byteBuffer.slice();
            byteBufferSlice.order(byteBuffer.order());
            return byteBufferSlice;
        } finally {
            byteBuffer.position(0);
            byteBuffer.limit(iLimit);
            byteBuffer.position(iPosition);
        }
    }

    public static Map a(ByteBuffer byteBuffer) throws h {
        if (byteBuffer.order() != ByteOrder.LITTLE_ENDIAN) {
            throw new IllegalArgumentException("ByteBuffer byte order must be little endian");
        }
        ByteBuffer byteBufferA = a(byteBuffer, 8, byteBuffer.capacity() - 24);
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        int i = 0;
        while (byteBufferA.hasRemaining()) {
            i++;
            if (byteBufferA.remaining() < 8) {
                throw new h("Insufficient data to read size of APK Signing Block entry #" + i);
            }
            long j = byteBufferA.getLong();
            if (j < 4 || j > 2147483647L) {
                throw new h("APK Signing Block entry #" + i + " size out of range: " + j);
            }
            int i2 = (int) j;
            int iPosition = byteBufferA.position() + i2;
            if (i2 > byteBufferA.remaining()) {
                throw new h("APK Signing Block entry #" + i + " size out of range: " + i2 + ", available: " + byteBufferA.remaining());
            }
            linkedHashMap.put(Integer.valueOf(byteBufferA.getInt()), a(byteBufferA, i2 - 4));
            byteBufferA.position(iPosition);
        }
        return linkedHashMap;
    }

    public static com.xiaomi.gamecenter.channel.st.c b(FileChannel fileChannel, long j) throws h, IOException {
        if (j < 32) {
            throw new h("APK too small for APK Signing Block. ZIP Central Directory offset: " + j);
        }
        fileChannel.position(j - 24);
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(24);
        fileChannel.read(byteBufferAllocate);
        byteBufferAllocate.order(ByteOrder.LITTLE_ENDIAN);
        if (byteBufferAllocate.getLong(8) != 2334950737559900225L || byteBufferAllocate.getLong(16) != 3617552046287187010L) {
            throw new h("No APK Signing Block before ZIP Central Directory");
        }
        long j2 = byteBufferAllocate.getLong(0);
        if (j2 < byteBufferAllocate.capacity() || j2 > 2147483639) {
            throw new h("APK Signing Block size out of range: " + j2);
        }
        int i = (int) (8 + j2);
        long j3 = j - ((long) i);
        if (j3 < 0) {
            throw new h("APK Signing Block offset out of range: " + j3);
        }
        fileChannel.position(j3);
        ByteBuffer byteBufferAllocate2 = ByteBuffer.allocate(i);
        fileChannel.read(byteBufferAllocate2);
        byteBufferAllocate2.order(ByteOrder.LITTLE_ENDIAN);
        long j4 = byteBufferAllocate2.getLong(0);
        if (j4 == j2) {
            return com.xiaomi.gamecenter.channel.st.c.a(byteBufferAllocate2, Long.valueOf(j3));
        }
        throw new h("APK Signing Block sizes in header and footer do not match: " + j4 + " vs " + j2);
    }

    public long a(DataOutput dataOutput) throws IOException {
        long length = 24;
        for (int i = 0; i < this.a.size(); i++) {
            length += (long) (((b) this.a.get(i)).b().length + 12);
        }
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(8);
        byteBufferAllocate.order(ByteOrder.LITTLE_ENDIAN);
        byteBufferAllocate.putLong(length);
        byteBufferAllocate.flip();
        dataOutput.write(byteBufferAllocate.array());
        for (int i2 = 0; i2 < this.a.size(); i2++) {
            b bVar = (b) this.a.get(i2);
            byte[] bArrB = bVar.b();
            ByteBuffer byteBufferAllocate2 = ByteBuffer.allocate(8);
            byteBufferAllocate2.order(ByteOrder.LITTLE_ENDIAN);
            byteBufferAllocate2.putLong(bArrB.length + 4);
            byteBufferAllocate2.flip();
            dataOutput.write(byteBufferAllocate2.array());
            ByteBuffer byteBufferAllocate3 = ByteBuffer.allocate(4);
            byteBufferAllocate3.order(ByteOrder.LITTLE_ENDIAN);
            byteBufferAllocate3.putInt(bVar.a());
            byteBufferAllocate3.flip();
            dataOutput.write(byteBufferAllocate3.array());
            dataOutput.write(bArrB);
        }
        ByteBuffer byteBufferAllocate4 = ByteBuffer.allocate(8);
        byteBufferAllocate4.order(ByteOrder.LITTLE_ENDIAN);
        byteBufferAllocate4.putLong(length);
        byteBufferAllocate4.flip();
        dataOutput.write(byteBufferAllocate4.array());
        ByteBuffer byteBufferAllocate5 = ByteBuffer.allocate(8);
        byteBufferAllocate5.order(ByteOrder.LITTLE_ENDIAN);
        byteBufferAllocate5.putLong(2334950737559900225L);
        byteBufferAllocate5.flip();
        dataOutput.write(byteBufferAllocate5.array());
        ByteBuffer byteBufferAllocate6 = ByteBuffer.allocate(8);
        byteBufferAllocate6.order(ByteOrder.LITTLE_ENDIAN);
        byteBufferAllocate6.putLong(3617552046287187010L);
        byteBufferAllocate6.flip();
        dataOutput.write(byteBufferAllocate6.array());
        return length;
    }

    public List a() {
        return this.a;
    }

    public void a(b bVar) {
        this.a.add(bVar);
    }
}
