package com.xiaomi.gamecenter.channel.st;

import com.xiaomi.gamecenter.channel.st.qw.e;
import java.io.DataInput;
import java.io.DataOutput;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import javax.crypto.Cipher;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: loaded from: classes3.dex */
public class b {
    public c a;
    public c b;
    public c c;
    public c d;

    public static String a(File file) throws Throwable {
        RandomAccessFile randomAccessFile = null;
        try {
            RandomAccessFile randomAccessFile2 = new RandomAccessFile(file, "r");
            try {
                long length = randomAccessFile2.length();
                byte[] bArr = a.a;
                byte[] bArr2 = new byte[6];
                byte[] bArr3 = a.a;
                randomAccessFile2.seek(length - 6);
                randomAccessFile2.readFully(bArr2);
                if (!b(bArr2)) {
                    throw new Exception("zip v1 magic not found");
                }
                long j = length - 8;
                randomAccessFile2.seek(j);
                int iA = a(randomAccessFile2);
                if (iA <= 0) {
                    throw new Exception("zip channel info not found");
                }
                randomAccessFile2.seek(j - ((long) iA));
                byte[] bArr4 = new byte[iA];
                randomAccessFile2.readFully(bArr4);
                String str = new String(a(bArr4), "UTF-8");
                randomAccessFile2.close();
                return str;
            } catch (Throwable th) {
                th = th;
                randomAccessFile = randomAccessFile2;
                if (randomAccessFile != null) {
                    randomAccessFile.close();
                }
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    public static String a(String str, String str2) throws NoSuchAlgorithmException, IOException {
        RandomAccessFile randomAccessFile = new RandomAccessFile(str, "r");
        long length = randomAccessFile.length();
        byte[] bArr = a.a;
        byte[] bArr2 = new byte[6];
        byte[] bArr3 = a.a;
        randomAccessFile.seek(length - 6);
        randomAccessFile.readFully(bArr2);
        if (b(bArr2)) {
            randomAccessFile.seek(length - 8);
            short sA = a(randomAccessFile);
            if (sA > 0) {
                long j = 0;
                randomAccessFile.seek(0L);
                MessageDigest messageDigest = MessageDigest.getInstance(str2);
                byte[] bArr4 = new byte[8192];
                long length2 = randomAccessFile.length();
                byte[] bArr5 = a.a;
                long j2 = length2 - ((long) (sA + 10));
                while (j < j2) {
                    long j3 = j2 - j;
                    if (j3 > 8192) {
                        j3 = 8192;
                    }
                    int i = randomAccessFile.read(bArr4, 0, (int) j3);
                    if (i == -1) {
                        break;
                    }
                    j += (long) i;
                    messageDigest.update(bArr4, 0, i);
                }
                messageDigest.update((byte) 0);
                messageDigest.update((byte) 0);
                randomAccessFile.close();
                return com.xiaomi.gamecenter.channel.st.st.a.a(messageDigest.digest());
            }
        }
        randomAccessFile.close();
        return null;
    }

    private static short a(DataInput dataInput) throws IOException {
        byte[] bArr = new byte[2];
        dataInput.readFully(bArr);
        return ByteBuffer.wrap(bArr).order(ByteOrder.LITTLE_ENDIAN).getShort(0);
    }

    private static void a(int i, DataOutput dataOutput) throws IOException {
        ByteBuffer byteBufferOrder = ByteBuffer.allocate(2).order(ByteOrder.LITTLE_ENDIAN);
        byteBufferOrder.putShort((short) i);
        dataOutput.write(byteBufferOrder.array());
    }

    public static void a(File file, String str) throws Exception {
        c cVarA;
        if (file == null || !file.exists() || !file.isFile() || str == null || str.isEmpty()) {
            throw new Exception("param error , file : " + file + " , channel : " + str);
        }
        byte[] bArrA = a(str);
        if (file != null && file.exists() && file.isFile()) {
            RandomAccessFile randomAccessFile = new RandomAccessFile(file, "r");
            cVarA = com.xiaomi.gamecenter.channel.st.qw.a.a(randomAccessFile);
            if (e.a(randomAccessFile, ((Long) cVarA.b()).longValue())) {
                throw new com.xiaomi.gamecenter.channel.st.qw.b("ZIP64 APK not supported");
            }
        } else {
            cVarA = null;
        }
        if (((ByteBuffer) cVarA.a()).remaining() == 22) {
            RandomAccessFile randomAccessFile2 = new RandomAccessFile(file, "rw");
            randomAccessFile2.seek(file.length() - 2);
            int length = bArrA.length;
            byte[] bArr = a.a;
            a(length + 8, randomAccessFile2);
            randomAccessFile2.write(bArrA);
            a(bArrA.length, randomAccessFile2);
            randomAccessFile2.write(a.a);
            randomAccessFile2.close();
            return;
        }
        if (e(file)) {
            return;
        }
        int iA = e.a((ByteBuffer) cVarA.a(), 20);
        int length2 = bArrA.length + iA;
        byte[] bArr2 = a.a;
        RandomAccessFile randomAccessFile3 = new RandomAccessFile(file, "rw");
        randomAccessFile3.seek(((Long) cVarA.b()).longValue() + 20);
        a(length2 + 8, randomAccessFile3);
        randomAccessFile3.seek(((Long) cVarA.b()).longValue() + 22 + ((long) iA));
        randomAccessFile3.write(bArrA);
        a(bArrA.length, randomAccessFile3);
        randomAccessFile3.write(a.a);
        randomAccessFile3.close();
    }

    public static byte[] a(String str) throws Exception {
        try {
            byte[] bArrB = b("1f7b169c846f218ab552fa82fbf86758");
            if (bArrB == null) {
                System.out.print("Key为空null");
                throw new Exception("Key为空null");
            }
            if (bArrB.length != 16) {
                throw new Exception("Key长度不是16位");
            }
            SecretKeySpec secretKeySpec = new SecretKeySpec(bArrB, "AES");
            Cipher cipher = Cipher.getInstance("AES/ECB/PKCS5Padding");
            cipher.init(1, secretKeySpec);
            return cipher.doFinal(str.getBytes("UTF-8"));
        } catch (Exception e) {
            System.out.println("AES加密失败");
            throw new Exception("AES加密错误", e);
        }
    }

    public static byte[] a(byte[] bArr) throws Exception {
        try {
            byte[] bArrB = b("1f7b169c846f218ab552fa82fbf86758");
            if (bArrB == null) {
                System.out.print("Key为空null");
                throw new Exception("Key为空null");
            }
            if (bArrB.length != 16) {
                throw new Exception("Key长度不是16位");
            }
            SecretKeySpec secretKeySpec = new SecretKeySpec(bArrB, "AES");
            Cipher cipher = Cipher.getInstance("AES/ECB/PKCS5Padding");
            cipher.init(2, secretKeySpec);
            return cipher.doFinal(bArr);
        } catch (Exception e) {
            System.out.println("AES解密失败");
            throw new Exception("AES加密错误", e);
        }
    }

    public static boolean b(File file) throws Exception {
        RandomAccessFile randomAccessFile;
        if (file == null || !file.exists() || !file.isFile()) {
            throw new Exception("param error , file : " + file);
        }
        RandomAccessFile randomAccessFile2 = null;
        try {
            randomAccessFile = new RandomAccessFile(file, "rw");
        } catch (Throwable th) {
            th = th;
        }
        try {
            long length = randomAccessFile.length();
            byte[] bArr = a.a;
            byte[] bArr2 = new byte[6];
            byte[] bArr3 = a.a;
            randomAccessFile.seek(length - 6);
            randomAccessFile.readFully(bArr2);
            if (!b(bArr2)) {
                throw new Exception("zip v1 magic not found");
            }
            long j = length - 8;
            randomAccessFile.seek(j);
            short sA = a(randomAccessFile);
            if (sA <= 0) {
                throw new Exception("zip channel info not found");
            }
            randomAccessFile.seek((j - ((long) sA)) - 2);
            a(0, randomAccessFile);
            long length2 = file.length();
            byte[] bArr4 = a.a;
            randomAccessFile.setLength(length2 - ((long) (sA + 8)));
            randomAccessFile.close();
            randomAccessFile.close();
            return true;
        } catch (Throwable th2) {
            th = th2;
            randomAccessFile2 = randomAccessFile;
            if (randomAccessFile2 != null) {
                randomAccessFile2.close();
            }
            throw th;
        }
    }

    private static boolean b(byte[] bArr) {
        int length = bArr.length;
        byte[] bArr2 = a.a;
        if (length != 6) {
            return false;
        }
        int i = 0;
        while (true) {
            byte[] bArr3 = a.a;
            if (i >= 6) {
                return true;
            }
            if (bArr[i] != a.a[i]) {
                return false;
            }
            i++;
        }
    }

    public static byte[] b(String str) {
        int length = str.length();
        if (length % 2 == 1) {
            return null;
        }
        int i = length / 2;
        byte[] bArr = new byte[i];
        for (int i2 = 0; i2 != i; i2++) {
            int i3 = i2 << 1;
            bArr[i2] = (byte) Integer.parseInt(str.substring(i3, i3 + 2), 16);
        }
        return bArr;
    }

    public static boolean c(File file) throws Exception {
        if (file == null || !file.exists() || !file.isFile()) {
            throw new Exception("param error , file : " + file);
        }
        a(file);
        RandomAccessFile randomAccessFile = null;
        try {
            RandomAccessFile randomAccessFile2 = new RandomAccessFile(file, "rw");
            try {
                long length = randomAccessFile2.length();
                byte[] bArr = a.a;
                byte[] bArr2 = new byte[6];
                byte[] bArr3 = a.a;
                randomAccessFile2.seek(length - 6);
                randomAccessFile2.readFully(bArr2);
                if (!b(bArr2)) {
                    throw new Exception("zip v1 magic not found");
                }
                long j = length - 8;
                randomAccessFile2.seek(j);
                short sA = a(randomAccessFile2);
                if (sA <= 0) {
                    throw new Exception("zip channel info not found");
                }
                randomAccessFile2.seek((j - ((long) sA)) - 2);
                a(0, randomAccessFile2);
                long length2 = file.length();
                byte[] bArr4 = a.a;
                randomAccessFile2.setLength(length2 - ((long) (sA + 8)));
                randomAccessFile2.close();
                randomAccessFile2.close();
                return true;
            } catch (Throwable th) {
                th = th;
                randomAccessFile = randomAccessFile2;
                if (randomAccessFile != null) {
                    randomAccessFile.close();
                }
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:8:0x0027, code lost:
    
        r1.getJarEntry(r2.getName());
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static boolean d(java.io.File r5) {
        /*
            r0 = 1
            java.util.jar.JarFile r1 = new java.util.jar.JarFile     // Catch: java.io.IOException -> L2f
            r1.<init>(r5)     // Catch: java.io.IOException -> L2f
            java.lang.String r5 = "META-INF/MANIFEST.MF"
            r1.getJarEntry(r5)     // Catch: java.io.IOException -> L2f
            java.util.Enumeration r5 = r1.entries()     // Catch: java.io.IOException -> L2f
        Lf:
            boolean r2 = r5.hasMoreElements()     // Catch: java.io.IOException -> L2f
            if (r2 == 0) goto L2e
            java.lang.Object r2 = r5.nextElement()     // Catch: java.io.IOException -> L2f
            java.util.jar.JarEntry r2 = (java.util.jar.JarEntry) r2     // Catch: java.io.IOException -> L2f
            java.lang.String r3 = r2.getName()     // Catch: java.io.IOException -> L2f
            java.lang.String r4 = "META-INF/\\w+\\.SF"
            boolean r3 = r3.matches(r4)     // Catch: java.io.IOException -> L2f
            if (r3 == 0) goto Lf
            java.lang.String r5 = r2.getName()     // Catch: java.io.IOException -> L2f
            r1.getJarEntry(r5)     // Catch: java.io.IOException -> L2f
        L2e:
            return r0
        L2f:
            r5 = move-exception
            r5.printStackTrace()
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.channel.st.b.d(java.io.File):boolean");
    }

    private static boolean e(File file) throws Throwable {
        RandomAccessFile randomAccessFile = null;
        try {
            RandomAccessFile randomAccessFile2 = new RandomAccessFile(file, "r");
            try {
                long length = randomAccessFile2.length();
                byte[] bArr = a.a;
                byte[] bArr2 = new byte[6];
                byte[] bArr3 = a.a;
                randomAccessFile2.seek(length - 6);
                randomAccessFile2.readFully(bArr2);
                boolean zB = b(bArr2);
                randomAccessFile2.close();
                return zB;
            } catch (Throwable th) {
                th = th;
                randomAccessFile = randomAccessFile2;
                if (randomAccessFile != null) {
                    randomAccessFile.close();
                }
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    public String toString() {
        return "mContentEntry : " + this.a + " , mSchemeV2Block : " + this.b + " , mCentralDir : " + this.c + " , mEocd : " + this.d;
    }
}
