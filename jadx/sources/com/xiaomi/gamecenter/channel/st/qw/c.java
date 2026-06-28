package com.xiaomi.gamecenter.channel.st.qw;

import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes3.dex */
public final class c {
    public static com.xiaomi.gamecenter.channel.st.c a(RandomAccessFile randomAccessFile) throws d, IOException {
        com.xiaomi.gamecenter.channel.st.c cVarA = e.a(randomAccessFile);
        if (cVarA != null) {
            return cVarA;
        }
        throw new d("Not an APK file: ZIP End of Central Directory record not found");
    }

    public static boolean a(String str) {
        try {
            RandomAccessFile randomAccessFile = new RandomAccessFile(str, "r");
            try {
                if (b(randomAccessFile) != null) {
                    randomAccessFile.close();
                    return true;
                }
                randomAccessFile.close();
                return false;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    try {
                        randomAccessFile.close();
                    } catch (Throwable th3) {
                        th.addSuppressed(th3);
                    }
                    throw th2;
                }
            }
        } catch (d | IOException unused) {
            return false;
        }
    }

    private static com.xiaomi.gamecenter.channel.st.d b(RandomAccessFile randomAccessFile) throws IOException {
        try {
            com.xiaomi.gamecenter.channel.st.c cVarA = e.a(randomAccessFile);
            if (cVarA == null) {
                throw new b("Not an APK file: ZIP End of Central Directory record not found");
            }
            ByteBuffer byteBuffer = (ByteBuffer) cVarA.a();
            long jLongValue = ((Long) cVarA.b()).longValue();
            if (e.a(randomAccessFile, jLongValue)) {
                throw new b("ZIP64 APK not supported");
            }
            long jA = a.a(byteBuffer, jLongValue);
            com.xiaomi.gamecenter.channel.st.c cVarA2 = a.a(randomAccessFile, jA);
            ByteBuffer byteBuffer2 = (ByteBuffer) cVarA2.a();
            long jLongValue2 = ((Long) cVarA2.b()).longValue();
            a.a(byteBuffer2);
            ByteBuffer byteBufferA = a.a(byteBuffer2, 8, byteBuffer2.capacity() - 24);
            int i = 0;
            while (byteBufferA.hasRemaining()) {
                i++;
                if (byteBufferA.remaining() < 8) {
                    throw new b("Insufficient data to read size of APK Signing Block entry #" + i);
                }
                long j = byteBufferA.getLong();
                if (j < 4 || j > 2147483647L) {
                    throw new b("APK Signing Block entry #" + i + " size out of range: " + j);
                }
                int i2 = (int) j;
                int iPosition = byteBufferA.position() + i2;
                if (i2 > byteBufferA.remaining()) {
                    throw new b("APK Signing Block entry #" + i + " size out of range: " + i2 + ", available: " + byteBufferA.remaining());
                }
                if (byteBufferA.getInt() == -262969152) {
                    return new com.xiaomi.gamecenter.channel.st.d(a.a(byteBufferA, i2 - 4), jLongValue2, jA, jLongValue, byteBuffer);
                }
                byteBufferA.position(iPosition);
            }
            throw new b("No block with ID -262969152 in APK Signing Block.");
        } catch (b unused) {
            return null;
        }
    }
}
