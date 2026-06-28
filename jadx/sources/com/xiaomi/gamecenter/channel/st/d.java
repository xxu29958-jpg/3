package com.xiaomi.gamecenter.channel.st;

import com.xiaomi.gamecenter.channel.st.qw.e;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class d {
    private final ByteBuffer a;
    private final long b;
    private final long c;
    private final long d;
    private final ByteBuffer e;

    public d(ByteBuffer byteBuffer, long j, long j2, long j3, ByteBuffer byteBuffer2) {
        this.a = byteBuffer;
        this.b = j;
        this.c = j2;
        this.d = j3;
        this.e = byteBuffer2;
    }

    public static String a(String str, String str2) throws com.xiaomi.gamecenter.channel.st.qw.d, NoSuchAlgorithmException, IOException {
        ByteBuffer byteBuffer;
        byte[] bArr;
        boolean z;
        int i;
        File file = new File(str);
        if (!file.exists()) {
            return null;
        }
        RandomAccessFile randomAccessFile = new RandomAccessFile(file, "r");
        c cVarA = com.xiaomi.gamecenter.channel.st.qw.c.a(randomAccessFile);
        ByteBuffer byteBuffer2 = (ByteBuffer) cVarA.a();
        long jLongValue = ((Long) cVarA.b()).longValue();
        if (e.a(randomAccessFile, jLongValue)) {
            throw new com.xiaomi.gamecenter.channel.st.qw.d("ZIP64 APK not supported");
        }
        long jA = e.a(byteBuffer2);
        if (jA > jLongValue) {
            throw new com.xiaomi.gamecenter.channel.st.qw.d("ZIP Central Directory offset out of range: " + jA + ". ZIP End of Central Directory offset: " + jLongValue);
        }
        if (e.b(byteBuffer2) + jA != jLongValue) {
            throw new com.xiaomi.gamecenter.channel.st.qw.d("ZIP Central Directory is not immediately followed by End of Central Directory");
        }
        if (jA < 32) {
            throw new com.xiaomi.gamecenter.channel.st.qw.d("APK too small for APK Signing Block. ZIP Central Directory offset: " + jA);
        }
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(24);
        byteBufferAllocate.order(ByteOrder.LITTLE_ENDIAN);
        randomAccessFile.seek(jA - ((long) byteBufferAllocate.capacity()));
        randomAccessFile.readFully(byteBufferAllocate.array(), byteBufferAllocate.arrayOffset(), byteBufferAllocate.capacity());
        if (byteBufferAllocate.getLong(8) != 2334950737559900225L || byteBufferAllocate.getLong(16) != 3617552046287187010L) {
            throw new com.xiaomi.gamecenter.channel.st.qw.d("No APK Signing Block before ZIP Central Directory");
        }
        long j = byteBufferAllocate.getLong(0);
        if (j < byteBufferAllocate.capacity() || j > 2147483639) {
            throw new com.xiaomi.gamecenter.channel.st.qw.d("APK Signing Block size out of range: " + j);
        }
        int i2 = (int) (8 + j);
        long j2 = jA - ((long) i2);
        if (j2 < 0) {
            throw new com.xiaomi.gamecenter.channel.st.qw.d("APK Signing Block offset out of range: " + j2);
        }
        ByteBuffer byteBufferAllocate2 = ByteBuffer.allocate(i2);
        byteBufferAllocate2.order(ByteOrder.LITTLE_ENDIAN);
        randomAccessFile.seek(j2);
        randomAccessFile.readFully(byteBufferAllocate2.array(), byteBufferAllocate2.arrayOffset(), byteBufferAllocate2.capacity());
        long j3 = byteBufferAllocate2.getLong(0);
        if (j3 != j) {
            throw new com.xiaomi.gamecenter.channel.st.qw.d("APK Signing Block sizes in header and footer do not match: " + j3 + " vs " + j);
        }
        c cVarA2 = c.a(byteBufferAllocate2, Long.valueOf(j2));
        c cVarA3 = c.a(a(randomAccessFile, jA, (int) (jLongValue - jA)), Long.valueOf(jA));
        c cVarA4 = c.a((Object) a(randomAccessFile, 0L, (int) ((Long) cVarA2.b()).longValue()), (Object) 0L);
        b bVar = new b();
        bVar.a = cVarA4;
        bVar.b = cVarA2;
        bVar.c = cVarA3;
        bVar.d = cVarA;
        Map mapA = a((ByteBuffer) bVar.b.a());
        if (!mapA.containsKey(-262969152)) {
            throw new com.xiaomi.gamecenter.channel.st.qw.d("No APK V3 Signature Scheme block in APK Signing Block");
        }
        if (!mapA.containsKey(1296648281)) {
            return null;
        }
        mapA.remove(1296648281);
        ByteBuffer byteBufferA = a(mapA);
        byte[] bArrArray = byteBufferA.array();
        int iRemaining = ((ByteBuffer) bVar.a.a()).remaining();
        long jRemaining = ((ByteBuffer) bVar.b.a()).remaining();
        long jLongValue2 = ((Long) bVar.c.b()).longValue();
        int iLongValue = ((int) ((Long) bVar.d.b()).longValue()) + 16;
        RandomAccessFile randomAccessFile2 = new RandomAccessFile(str, "r");
        byte[] bArr2 = new byte[8192];
        long length = randomAccessFile2.length();
        MessageDigest messageDigest = MessageDigest.getInstance(str2);
        int i3 = 0;
        boolean z2 = false;
        boolean z3 = false;
        boolean z4 = false;
        boolean z5 = false;
        int i4 = 0;
        while (true) {
            long j4 = i3;
            if (j4 < length) {
                if (z2 && !z3) {
                    messageDigest.update(bArrArray);
                    randomAccessFile2.seek(jLongValue2);
                    i3 = (int) (j4 + jRemaining);
                    z3 = true;
                }
                if (!z5 || z4) {
                    byteBuffer = byteBufferA;
                    bArr = bArrArray;
                    z = true;
                } else {
                    z = true;
                    byteBuffer = byteBufferA;
                    bArr = bArrArray;
                    int iLongValue2 = (int) (((Long) bVar.c.b()).longValue() - (jRemaining - ((long) byteBufferA.remaining())));
                    byte b = (byte) iLongValue2;
                    byte b2 = (byte) (iLongValue2 >> 8);
                    byte b3 = (byte) (iLongValue2 >> 16);
                    byte b4 = (byte) (iLongValue2 >>> 24);
                    byte[] bArr3 = new byte[4];
                    bArr3[i4] = b;
                    bArr3[1] = b2;
                    bArr3[2] = b3;
                    bArr3[3] = b4;
                    messageDigest.update(bArr3);
                    randomAccessFile2.skipBytes(4);
                    i3 += 4;
                    z4 = true;
                }
                if (!z2 && i3 + 8192 > iRemaining) {
                    i = iRemaining - i3;
                    z2 = z;
                } else if (z5 || i3 + 8192 <= iLongValue) {
                    long j5 = length - ((long) i3);
                    if (j5 > 8192) {
                        j5 = 8192;
                    }
                    i = (int) j5;
                } else {
                    i = iLongValue - i3;
                    z5 = z;
                }
                int i5 = i4;
                int i6 = randomAccessFile2.read(bArr2, i5, i);
                if (i6 == -1) {
                    break;
                }
                i3 += i6;
                messageDigest.update(bArr2, i5, i6);
                i4 = i5;
                byteBufferA = byteBuffer;
                bArrArray = bArr;
            } else {
                break;
            }
        }
        randomAccessFile2.close();
        return com.xiaomi.gamecenter.channel.st.st.a.a(messageDigest.digest());
    }

    private static ByteBuffer a(RandomAccessFile randomAccessFile, long j, int i) throws IOException {
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(i);
        byteBufferAllocate.order(ByteOrder.LITTLE_ENDIAN);
        randomAccessFile.seek(j);
        randomAccessFile.readFully(byteBufferAllocate.array(), byteBufferAllocate.arrayOffset(), byteBufferAllocate.capacity());
        return byteBufferAllocate;
    }

    private static ByteBuffer a(Map map) {
        if (map == null || map.isEmpty()) {
            throw new RuntimeException("getNewApkV2SchemeBlock , id value pair is empty");
        }
        Iterator it = map.entrySet().iterator();
        long jRemaining = 24;
        while (it.hasNext()) {
            jRemaining += (long) (((ByteBuffer) ((Map.Entry) it.next()).getValue()).remaining() + 12);
        }
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate((int) (8 + jRemaining));
        byteBufferAllocate.order(ByteOrder.LITTLE_ENDIAN);
        byteBufferAllocate.putLong(jRemaining);
        for (Map.Entry entry : map.entrySet()) {
            ByteBuffer byteBuffer = (ByteBuffer) entry.getValue();
            byteBufferAllocate.putLong(byteBuffer.remaining() + 4);
            byteBufferAllocate.putInt(((Integer) entry.getKey()).intValue());
            byteBufferAllocate.put(byteBuffer.array(), byteBuffer.arrayOffset() + byteBuffer.position(), byteBuffer.remaining());
        }
        byteBufferAllocate.putLong(jRemaining);
        byteBufferAllocate.putLong(2334950737559900225L);
        byteBufferAllocate.putLong(3617552046287187010L);
        if (byteBufferAllocate.remaining() > 0) {
            throw new RuntimeException("generateNewApkV2SchemeBlock error");
        }
        byteBufferAllocate.flip();
        return byteBufferAllocate;
    }

    private static Map a(ByteBuffer byteBuffer) throws com.xiaomi.gamecenter.channel.st.qw.d {
        if (byteBuffer.order() != ByteOrder.LITTLE_ENDIAN) {
            throw new IllegalArgumentException("ByteBuffer byte order must be little endian");
        }
        ByteBuffer byteBufferA = com.xiaomi.gamecenter.channel.st.qw.a.a(byteBuffer, 8, byteBuffer.capacity() - 24);
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        int i = 0;
        while (byteBufferA.hasRemaining()) {
            i++;
            if (byteBufferA.remaining() < 8) {
                throw new com.xiaomi.gamecenter.channel.st.qw.d("Insufficient data to read size of APK Signing Block entry #" + i);
            }
            long j = byteBufferA.getLong();
            if (j < 4 || j > 2147483647L) {
                throw new com.xiaomi.gamecenter.channel.st.qw.d("APK Signing Block entry #" + i + " size out of range: " + j);
            }
            int i2 = (int) j;
            int iPosition = byteBufferA.position() + i2;
            if (i2 > byteBufferA.remaining()) {
                throw new com.xiaomi.gamecenter.channel.st.qw.d("APK Signing Block entry #" + i + " size out of range: " + i2 + ", available: " + byteBufferA.remaining());
            }
            linkedHashMap.put(Integer.valueOf(byteBufferA.getInt()), com.xiaomi.gamecenter.channel.st.qw.a.a(byteBufferA, i2 - 4));
            byteBufferA.position(iPosition);
        }
        if (!linkedHashMap.isEmpty()) {
            return linkedHashMap;
        }
        throw new com.xiaomi.gamecenter.channel.st.qw.d("not have Id-Value Pair in APK Signing Block entry #" + i);
    }
}
