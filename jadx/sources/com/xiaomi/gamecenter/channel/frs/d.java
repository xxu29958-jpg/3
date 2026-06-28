package com.xiaomi.gamecenter.channel.frs;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.channels.FileChannel;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.UUID;

/* JADX INFO: loaded from: classes3.dex */
public final class d {
    public static void a(File file, int i, String str, boolean z) throws Throwable {
        try {
            byte[] bArrA = com.xiaomi.gamecenter.channel.st.b.a(str);
            ByteBuffer byteBufferAllocate = ByteBuffer.allocate(bArrA.length);
            byteBufferAllocate.order(ByteOrder.LITTLE_ENDIAN);
            byteBufferAllocate.put(bArrA, 0, bArrA.length);
            byteBufferAllocate.flip();
            a(file, 1296648281, byteBufferAllocate, z);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private static void a(File file, int i, ByteBuffer byteBuffer, boolean z) throws Throwable {
        HashMap map = new HashMap();
        map.put(Integer.valueOf(i), byteBuffer);
        a(file, map, z);
    }

    public static void a(File file, int i, boolean z) {
        a(file, new f(1296648281), z);
    }

    private static void a(File file, g gVar, boolean z) throws Throwable {
        RandomAccessFile randomAccessFile;
        byte[] bArr;
        File file2;
        FileChannel fileChannel = null;
        FileOutputStream fileOutputStream = null;
        FileInputStream fileInputStream = null;
        fileChannel = null;
        try {
            randomAccessFile = new RandomAccessFile(file, "rw");
            try {
                FileChannel channel = randomAccessFile.getChannel();
                try {
                    long jA = a.a(channel);
                    long jA2 = a.a(channel, jA);
                    com.xiaomi.gamecenter.channel.st.c cVarB = a.b(channel, jA2);
                    ByteBuffer byteBuffer = (ByteBuffer) cVarB.a();
                    long jLongValue = ((Long) cVarB.b()).longValue();
                    Map mapA = a.a(byteBuffer);
                    boolean z2 = mapA.remove(1114793335) != null;
                    a aVarA = gVar.a(mapA);
                    if (z2) {
                        Iterator it = aVarA.a().iterator();
                        int iC = 0;
                        while (it.hasNext()) {
                            iC += ((b) it.next()).c();
                        }
                        int i = iC + 32;
                        if (i % 4096 != 0) {
                            int i2 = i % 4096;
                            int i3 = 4084 - i2;
                            if (i3 < 0) {
                                i3 = 8180 - i2;
                            }
                            aVarA.a(new b(1114793335, ByteBuffer.allocate(i3).order(ByteOrder.LITTLE_ENDIAN)));
                        }
                    }
                    if (jLongValue != 0 && jA2 != 0) {
                        randomAccessFile.seek(jA2);
                        if (z) {
                            file2 = new File(file.getParent(), UUID.randomUUID().toString());
                            try {
                                FileOutputStream fileOutputStream2 = new FileOutputStream(file2);
                                try {
                                    byte[] bArr2 = new byte[1024];
                                    while (true) {
                                        int i4 = randomAccessFile.read(bArr2);
                                        if (i4 <= 0) {
                                            break;
                                        } else {
                                            fileOutputStream2.write(bArr2, 0, i4);
                                        }
                                    }
                                    fileOutputStream2.close();
                                    bArr = null;
                                } catch (Throwable th) {
                                    th = th;
                                    fileOutputStream = fileOutputStream2;
                                    if (fileOutputStream != null) {
                                        fileOutputStream.close();
                                    }
                                    throw th;
                                }
                            } catch (Throwable th2) {
                                th = th2;
                            }
                        } else {
                            bArr = new byte[(int) (channel.size() - jA2)];
                            randomAccessFile.read(bArr);
                            file2 = null;
                        }
                        channel.position(jLongValue);
                        long jA3 = aVarA.a(randomAccessFile);
                        if (z) {
                            try {
                                FileInputStream fileInputStream2 = new FileInputStream(file2);
                                try {
                                    byte[] bArr3 = new byte[1024];
                                    while (true) {
                                        int i5 = fileInputStream2.read(bArr3);
                                        if (i5 <= 0) {
                                            break;
                                        } else {
                                            randomAccessFile.write(bArr3, 0, i5);
                                        }
                                    }
                                    fileInputStream2.close();
                                    file2.delete();
                                } catch (Throwable th3) {
                                    th = th3;
                                    fileInputStream = fileInputStream2;
                                    if (fileInputStream != null) {
                                        fileInputStream.close();
                                    }
                                    file2.delete();
                                    throw th;
                                }
                            } catch (Throwable th4) {
                                th = th4;
                            }
                        } else {
                            randomAccessFile.write(bArr);
                        }
                        randomAccessFile.setLength(randomAccessFile.getFilePointer());
                        randomAccessFile.seek((channel.size() - jA) - 6);
                        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(4);
                        byteBufferAllocate.order(ByteOrder.LITTLE_ENDIAN);
                        byteBufferAllocate.putInt((int) (((jA3 + jA2) + 8) - (jA2 - jLongValue)));
                        byteBufferAllocate.flip();
                        randomAccessFile.write(byteBufferAllocate.array());
                    }
                    if (channel != null) {
                        channel.close();
                    }
                    randomAccessFile.close();
                } catch (Throwable th5) {
                    th = th5;
                    fileChannel = channel;
                    if (fileChannel != null) {
                        fileChannel.close();
                    }
                    if (randomAccessFile != null) {
                        randomAccessFile.close();
                    }
                    throw th;
                }
            } catch (Throwable th6) {
                th = th6;
            }
        } catch (Throwable th7) {
            th = th7;
            randomAccessFile = null;
        }
    }

    private static void a(File file, Map map, boolean z) throws Throwable {
        a(file, new e(map), z);
    }
}
