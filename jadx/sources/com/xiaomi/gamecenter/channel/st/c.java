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
public class c {
    private final Object a;
    private final Object b;

    private c(Object obj, Object obj2) {
        this.a = obj;
        this.b = obj2;
    }

    public static c a(Object obj, Object obj2) {
        return new c(obj, obj2);
    }

    public static String a(String str, String str2) throws com.xiaomi.gamecenter.channel.st.qw.b, NoSuchAlgorithmException, IOException {
        b bVar;
        ByteBuffer byteBuffer;
        int i;
        int i2;
        int i3;
        File file = new File(str);
        if (!file.exists()) {
            return null;
        }
        b bVarB = b(file);
        Map mapA = a((ByteBuffer) bVarB.b.a());
        if (!mapA.containsKey(1896449818)) {
            throw new com.xiaomi.gamecenter.channel.st.qw.b("No APK V2 Signature Scheme block in APK Signing Block");
        }
        if (!mapA.containsKey(1296648281)) {
            return null;
        }
        mapA.remove(1296648281);
        ByteBuffer byteBufferA = a(mapA);
        byte[] bArrArray = byteBufferA.array();
        int iRemaining = ((ByteBuffer) bVarB.a.a()).remaining();
        long jRemaining = ((ByteBuffer) bVarB.b.a()).remaining();
        long jLongValue = ((Long) bVarB.c.b()).longValue();
        int iLongValue = ((int) ((Long) bVarB.d.b()).longValue()) + 16;
        RandomAccessFile randomAccessFile = new RandomAccessFile(str, "r");
        byte[] bArr = new byte[8192];
        long length = randomAccessFile.length();
        MessageDigest messageDigest = MessageDigest.getInstance(str2);
        int i4 = 0;
        boolean z = false;
        boolean z2 = false;
        boolean z3 = false;
        boolean z4 = false;
        while (true) {
            long j = i4;
            if (j < length) {
                if (z && !z2) {
                    messageDigest.update(bArrArray);
                    randomAccessFile.seek(jLongValue);
                    i4 = (int) (j + jRemaining);
                    z2 = true;
                }
                if (!z4 || z3) {
                    bVar = bVarB;
                    byteBuffer = byteBufferA;
                    i = 0;
                } else {
                    i = 0;
                    bVar = bVarB;
                    byteBuffer = byteBufferA;
                    int iLongValue2 = (int) (((Long) bVarB.c.b()).longValue() - (jRemaining - ((long) byteBufferA.remaining())));
                    messageDigest.update(new byte[]{(byte) iLongValue2, (byte) (iLongValue2 >> 8), (byte) (iLongValue2 >> 16), (byte) (iLongValue2 >>> 24)});
                    randomAccessFile.skipBytes(4);
                    i4 += 4;
                    z3 = true;
                }
                if (!z && i4 + 8192 > iRemaining) {
                    i2 = iRemaining - i4;
                    i3 = i;
                    z = true;
                } else if (z4 || i4 + 8192 <= iLongValue) {
                    long j2 = length - ((long) i4);
                    if (j2 > 8192) {
                        j2 = 8192;
                    }
                    i2 = (int) j2;
                    i3 = i;
                } else {
                    i2 = iLongValue - i4;
                    i3 = i;
                    z4 = true;
                }
                int i5 = randomAccessFile.read(bArr, i3, i2);
                if (i5 == -1) {
                    break;
                }
                i4 += i5;
                messageDigest.update(bArr, i3, i5);
                bVarB = bVar;
                byteBufferA = byteBuffer;
            } else {
                break;
            }
        }
        randomAccessFile.close();
        return com.xiaomi.gamecenter.channel.st.st.a.a(messageDigest.digest());
    }

    public static ByteBuffer a(File file) throws com.xiaomi.gamecenter.channel.st.qw.b {
        if (file == null || !file.exists() || !file.isFile()) {
            return null;
        }
        RandomAccessFile randomAccessFile = new RandomAccessFile(file, "r");
        c cVarA = com.xiaomi.gamecenter.channel.st.qw.a.a(randomAccessFile);
        ByteBuffer byteBuffer = (ByteBuffer) cVarA.a();
        long jLongValue = ((Long) cVarA.b()).longValue();
        if (e.a(randomAccessFile, jLongValue)) {
            throw new com.xiaomi.gamecenter.channel.st.qw.b("ZIP64 APK not supported");
        }
        return (ByteBuffer) com.xiaomi.gamecenter.channel.st.qw.a.a(randomAccessFile, com.xiaomi.gamecenter.channel.st.qw.a.a(byteBuffer, jLongValue)).a();
    }

    private static ByteBuffer a(RandomAccessFile randomAccessFile, long j, int i) throws IOException {
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(i);
        byteBufferAllocate.order(ByteOrder.LITTLE_ENDIAN);
        randomAccessFile.seek(j);
        randomAccessFile.readFully(byteBufferAllocate.array(), byteBufferAllocate.arrayOffset(), byteBufferAllocate.capacity());
        return byteBufferAllocate;
    }

    public static ByteBuffer a(Map map) {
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

    public static Map a(ByteBuffer byteBuffer) throws com.xiaomi.gamecenter.channel.st.qw.b {
        com.xiaomi.gamecenter.channel.st.qw.a.a(byteBuffer);
        ByteBuffer byteBufferA = com.xiaomi.gamecenter.channel.st.qw.a.a(byteBuffer, 8, byteBuffer.capacity() - 24);
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        int i = 0;
        while (byteBufferA.hasRemaining()) {
            i++;
            if (byteBufferA.remaining() < 8) {
                throw new com.xiaomi.gamecenter.channel.st.qw.b("Insufficient data to read size of APK Signing Block entry #" + i);
            }
            long j = byteBufferA.getLong();
            if (j < 4 || j > 2147483647L) {
                throw new com.xiaomi.gamecenter.channel.st.qw.b("APK Signing Block entry #" + i + " size out of range: " + j);
            }
            int i2 = (int) j;
            int iPosition = byteBufferA.position() + i2;
            if (i2 > byteBufferA.remaining()) {
                throw new com.xiaomi.gamecenter.channel.st.qw.b("APK Signing Block entry #" + i + " size out of range: " + i2 + ", available: " + byteBufferA.remaining());
            }
            linkedHashMap.put(Integer.valueOf(byteBufferA.getInt()), com.xiaomi.gamecenter.channel.st.qw.a.a(byteBufferA, i2 - 4));
            byteBufferA.position(iPosition);
        }
        if (!linkedHashMap.isEmpty()) {
            return linkedHashMap;
        }
        throw new com.xiaomi.gamecenter.channel.st.qw.b("not have Id-Value Pair in APK Signing Block entry #" + i);
    }

    public static boolean a(File file, boolean z) {
        try {
            return a(a(file)).containsKey(1896449818);
        } catch (com.xiaomi.gamecenter.channel.st.qw.b unused) {
            return false;
        } catch (IOException e) {
            e.printStackTrace();
            return false;
        }
    }

    public static b b(File file) throws com.xiaomi.gamecenter.channel.st.qw.b {
        RandomAccessFile randomAccessFile = new RandomAccessFile(file, "r");
        c cVarA = com.xiaomi.gamecenter.channel.st.qw.a.a(randomAccessFile);
        ByteBuffer byteBuffer = (ByteBuffer) cVarA.a();
        long jLongValue = ((Long) cVarA.b()).longValue();
        if (e.a(randomAccessFile, jLongValue)) {
            throw new com.xiaomi.gamecenter.channel.st.qw.b("ZIP64 APK not supported");
        }
        long jA = com.xiaomi.gamecenter.channel.st.qw.a.a(byteBuffer, jLongValue);
        c cVarA2 = com.xiaomi.gamecenter.channel.st.qw.a.a(randomAccessFile, jA);
        c cVarA3 = a(a(randomAccessFile, jA, (int) (jLongValue - jA)), Long.valueOf(jA));
        c cVarA4 = a((Object) a(randomAccessFile, 0L, (int) ((Long) cVarA2.b()).longValue()), (Object) 0L);
        b bVar = new b();
        bVar.a = cVarA4;
        bVar.b = cVarA2;
        bVar.c = cVarA3;
        bVar.d = cVarA;
        return bVar;
    }

    public Object a() {
        return this.a;
    }

    public Object b() {
        return this.b;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        c cVar = (c) obj;
        Object obj2 = this.a;
        if (obj2 == null) {
            if (cVar.a != null) {
                return false;
            }
        } else if (!obj2.equals(cVar.a)) {
            return false;
        }
        Object obj3 = this.b;
        Object obj4 = cVar.b;
        if (obj3 == null) {
            if (obj4 != null) {
                return false;
            }
        } else if (!obj3.equals(obj4)) {
            return false;
        }
        return true;
    }

    public int hashCode() {
        Object obj = this.a;
        int iHashCode = ((obj == null ? 0 : obj.hashCode()) + 31) * 31;
        Object obj2 = this.b;
        return iHashCode + (obj2 != null ? obj2.hashCode() : 0);
    }

    public String toString() {
        return "first = " + this.a + " , second = " + this.b;
    }
}
