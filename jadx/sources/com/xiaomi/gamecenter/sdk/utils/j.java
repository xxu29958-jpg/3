package com.xiaomi.gamecenter.sdk.utils;

import android.content.Context;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.RandomAccessFile;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes3.dex */
public class j implements c {
    private static j a;
    public static ChangeQuickRedirect changeQuickRedirect;
    private Context b;
    private File d;
    private ConcurrentHashMap<String, String> e = new ConcurrentHashMap<>();
    private String c = "walixiaomigamece";

    private j(Context context, File file) throws Throwable {
        this.b = context;
        a(file);
        this.d = file;
    }

    public static void a(Context context, File file) throws EInvalidException {
        if (!PatchProxy.proxy(new Object[]{context, file}, null, changeQuickRedirect, true, SDefine.dp, new Class[]{Context.class, File.class}, Void.TYPE).isSupported && a == null) {
            a = new j(context, file);
        }
    }

    private synchronized void a(File file) throws Throwable {
        byte[] bArr;
        try {
            try {
                if (PatchProxy.proxy(new Object[]{file}, this, changeQuickRedirect, false, SDefine.dA, new Class[]{File.class}, Void.TYPE).isSupported) {
                    return;
                }
                try {
                    RandomAccessFile randomAccessFile = new RandomAccessFile(file, "r");
                    bArr = new byte[(int) randomAccessFile.length()];
                    randomAccessFile.readFully(bArr);
                    randomAccessFile.close();
                } catch (Exception unused) {
                    bArr = null;
                }
                if (bArr != null && bArr.length >= 16) {
                    byte[] bArr2 = new byte[16];
                    byte[] bArr3 = new byte[bArr.length - 16];
                    System.arraycopy(bArr, 0, bArr2, 0, 16);
                    System.arraycopy(bArr, 16, bArr3, 0, bArr.length - 16);
                    byte[] bArrB = MD5.b(bArr3);
                    for (int i = 0; i < 16; i++) {
                        if (bArr2[i] != bArrB[i]) {
                            throw new EInvalidException();
                        }
                    }
                    try {
                        DataInputStream dataInputStream = new DataInputStream(new ByteArrayInputStream(AESEncryption.b(bArr3, this.c.getBytes())));
                        try {
                            short s = dataInputStream.readShort();
                            for (int i2 = 0; i2 < s; i2++) {
                                this.e.put(dataInputStream.readUTF(), dataInputStream.readUTF());
                            }
                        } catch (Exception unused2) {
                        }
                    } catch (Exception unused3) {
                    }
                }
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    public static j c() {
        return a;
    }

    @Override // com.xiaomi.gamecenter.sdk.utils.c
    public int a(String str, int i) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, new Integer(i)}, this, changeQuickRedirect, false, SDefine.ds, new Class[]{String.class, Integer.TYPE}, Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        if (this.e.containsKey(str)) {
            String str2 = this.e.get(str);
            if (!TextUtils.isEmpty(str2)) {
                return Integer.parseInt(str2);
            }
        }
        return i;
    }

    @Override // com.xiaomi.gamecenter.sdk.utils.c
    public synchronized long a(String str, long j) throws Throwable {
        try {
            try {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, new Long(j)}, this, changeQuickRedirect, false, SDefine.dt, new Class[]{String.class, Long.TYPE}, Long.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Long) patchProxyResultProxy.result).longValue();
                }
                if (!this.e.containsKey(str)) {
                    return j;
                }
                String strA = a(str, String.valueOf(j));
                if (TextUtils.isEmpty(strA)) {
                    return j;
                }
                return Long.parseLong(strA);
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.utils.c
    public synchronized String a(String str) throws Throwable {
        try {
            try {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, SDefine.dq, new Class[]{String.class}, String.class);
                if (patchProxyResultProxy.isSupported) {
                    return (String) patchProxyResultProxy.result;
                }
                return this.e.get(str);
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            throw th;
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.utils.c
    public synchronized String a(String str, String str2) throws Throwable {
        try {
            try {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2}, this, changeQuickRedirect, false, SDefine.dr, new Class[]{String.class, String.class}, String.class);
                if (patchProxyResultProxy.isSupported) {
                    return (String) patchProxyResultProxy.result;
                }
                if (!this.e.containsKey(str)) {
                    return str2;
                }
                return a(str);
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.utils.c
    public synchronized void a() {
        try {
            try {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.dy, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                DataOutputStream dataOutputStream = new DataOutputStream(byteArrayOutputStream);
                try {
                    dataOutputStream.writeShort(this.e.size());
                    for (Map.Entry<String, String> entry : this.e.entrySet()) {
                        dataOutputStream.writeUTF(entry.getKey());
                        dataOutputStream.writeUTF(entry.getValue());
                    }
                    try {
                        byte[] bArrA = AESEncryption.a(byteArrayOutputStream.toByteArray(), this.c.getBytes());
                        byte[] bArrB = MD5.b(bArrA);
                        try {
                            FileOutputStream fileOutputStream = new FileOutputStream(this.d);
                            fileOutputStream.write(bArrB, 0, 16);
                            fileOutputStream.write(bArrA);
                            fileOutputStream.close();
                        } catch (Exception unused) {
                        }
                    } catch (Exception unused2) {
                    }
                } catch (Exception unused3) {
                }
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            throw th;
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.utils.c
    public void a(h hVar) {
    }

    @Override // com.xiaomi.gamecenter.sdk.utils.c
    public synchronized boolean a(String str, boolean z) throws Throwable {
        try {
            try {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, SDefine.du, new Class[]{String.class, Boolean.TYPE}, Boolean.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Boolean) patchProxyResultProxy.result).booleanValue();
                }
                if (!this.e.containsKey(str)) {
                    return z;
                }
                String strA = a(str, String.valueOf(z));
                if (TextUtils.isEmpty(strA)) {
                    return z;
                }
                return Boolean.parseBoolean(strA);
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.utils.c
    public void b() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.dz, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        BaseUtils.a().execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.utils.j.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.dC, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                j.this.a();
            }
        });
    }

    @Override // com.xiaomi.gamecenter.sdk.utils.c
    public void b(h hVar) {
    }

    @Override // com.xiaomi.gamecenter.sdk.utils.c
    public synchronized void b(String str) throws Throwable {
        try {
            try {
                if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, SDefine.dB, new Class[]{String.class}, Void.TYPE).isSupported) {
                    return;
                }
                this.e.remove(str);
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.utils.c
    public synchronized void b(String str, int i) throws Throwable {
        try {
            try {
                if (PatchProxy.proxy(new Object[]{str, new Integer(i)}, this, changeQuickRedirect, false, SDefine.dw, new Class[]{String.class, Integer.TYPE}, Void.TYPE).isSupported) {
                    return;
                }
                this.e.put(str, String.valueOf(i));
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.utils.c
    public synchronized void b(String str, long j) throws Throwable {
        try {
            try {
                if (PatchProxy.proxy(new Object[]{str, new Long(j)}, this, changeQuickRedirect, false, 2021, new Class[]{String.class, Long.TYPE}, Void.TYPE).isSupported) {
                    return;
                }
                this.e.put(str, String.valueOf(j));
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.utils.c
    public synchronized void b(String str, String str2) throws Throwable {
        try {
            try {
                if (PatchProxy.proxy(new Object[]{str, str2}, this, changeQuickRedirect, false, SDefine.dv, new Class[]{String.class, String.class}, Void.TYPE).isSupported) {
                    return;
                }
                if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
                    throw new IllegalArgumentException("key or value is null ");
                }
                this.e.put(str, str2);
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.utils.c
    public synchronized void b(String str, boolean z) {
        try {
            try {
                if (PatchProxy.proxy(new Object[]{str, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, SDefine.dx, new Class[]{String.class, Boolean.TYPE}, Void.TYPE).isSupported) {
                    return;
                }
                this.e.put(str, String.valueOf(z));
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }
}
