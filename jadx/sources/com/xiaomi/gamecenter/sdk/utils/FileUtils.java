package com.xiaomi.gamecenter.sdk.utils;

import android.content.Context;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.RandomAccessFile;

/* JADX INFO: loaded from: classes3.dex */
public final class FileUtils {
    public static ChangeQuickRedirect changeQuickRedirect;

    public static void a(String str) {
        String[] list;
        if (PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1805, new Class[]{String.class}, Void.TYPE).isSupported || (list = new File(str, "").list()) == null) {
            return;
        }
        for (String str2 : list) {
            new File(str, str2).delete();
        }
    }

    public static boolean a(Context context, int i, File file, boolean z) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, new Integer(i), file, new Byte(z ? (byte) 1 : (byte) 0)}, null, changeQuickRedirect, true, 1808, new Class[]{Context.class, Integer.TYPE, File.class, Boolean.TYPE}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (!file.exists() || z) {
            return a(context.getResources().openRawResource(i), file);
        }
        return true;
    }

    public static boolean a(File file, File file2) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{file, file2}, null, changeQuickRedirect, true, 1803, new Class[]{File.class, File.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (!file.exists()) {
            return false;
        }
        try {
            return file.renameTo(file2);
        } catch (Exception unused) {
            return false;
        }
    }

    private static boolean a(InputStream inputStream, File file) throws Throwable {
        Throwable th;
        RandomAccessFile randomAccessFile;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{inputStream, file}, null, changeQuickRedirect, true, 1806, new Class[]{InputStream.class, File.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        RandomAccessFile randomAccessFile2 = null;
        try {
            randomAccessFile = new RandomAccessFile(file, "rw");
        } catch (Exception unused) {
        } catch (Throwable th2) {
            th = th2;
        }
        try {
            byte[] bArr = new byte[2048];
            while (true) {
                int i = inputStream.read(bArr);
                if (i != -1) {
                    randomAccessFile.write(bArr, 0, i);
                } else {
                    try {
                        break;
                    } catch (Exception unused2) {
                    }
                }
            }
            randomAccessFile.close();
            try {
                inputStream.close();
            } catch (Exception unused3) {
            }
            return true;
        } catch (Exception unused4) {
            randomAccessFile2 = randomAccessFile;
            try {
                randomAccessFile2.close();
            } catch (Exception unused5) {
            }
            try {
                inputStream.close();
            } catch (Exception unused6) {
            }
            return false;
        } catch (Throwable th3) {
            th = th3;
            randomAccessFile2 = randomAccessFile;
            try {
                randomAccessFile2.close();
            } catch (Exception unused7) {
            }
            try {
                inputStream.close();
                throw th;
            } catch (Exception unused8) {
                throw th;
            }
        }
    }

    public static boolean a(String str, File file, boolean z) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, file, new Byte(z ? (byte) 1 : (byte) 0)}, null, changeQuickRedirect, true, 1809, new Class[]{String.class, File.class, Boolean.TYPE}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (!file.exists() || z) {
            return a(FileUtils.class.getResourceAsStream(str), file);
        }
        return true;
    }

    public static boolean a(String str, String str2, byte[] bArr) throws Throwable {
        Throwable th;
        FileOutputStream fileOutputStream;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2, bArr}, null, changeQuickRedirect, true, 1804, new Class[]{String.class, String.class, byte[].class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        FileOutputStream fileOutputStream2 = null;
        try {
            File file = new File(str);
            file.mkdirs();
            fileOutputStream = new FileOutputStream(new File(file, str2));
        } catch (Exception unused) {
        } catch (Throwable th2) {
            th = th2;
        }
        try {
            fileOutputStream.write(bArr);
            try {
                fileOutputStream.flush();
                fileOutputStream.close();
            } catch (IOException unused2) {
            }
            return true;
        } catch (Exception unused3) {
            fileOutputStream2 = fileOutputStream;
            if (fileOutputStream2 != null) {
                try {
                    fileOutputStream2.flush();
                    fileOutputStream2.close();
                } catch (IOException unused4) {
                }
            }
            return false;
        } catch (Throwable th3) {
            th = th3;
            fileOutputStream2 = fileOutputStream;
            if (fileOutputStream2 == null) {
                throw th;
            }
            try {
                fileOutputStream2.flush();
                fileOutputStream2.close();
                throw th;
            } catch (IOException unused5) {
                throw th;
            }
        }
    }

    public static InputStream b(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1810, new Class[]{String.class}, InputStream.class);
        return patchProxyResultProxy.isSupported ? (InputStream) patchProxyResultProxy.result : FileUtils.class.getResourceAsStream(str);
    }

    public static boolean b(File file, File file2) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{file, file2}, null, changeQuickRedirect, true, 1807, new Class[]{File.class, File.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (!file.exists()) {
            return false;
        }
        try {
            byte[] bArr = new byte[2048];
            RandomAccessFile randomAccessFile = new RandomAccessFile(file, "r");
            RandomAccessFile randomAccessFile2 = new RandomAccessFile(file2, "rw");
            while (true) {
                int i = randomAccessFile.read(bArr);
                if (i == -1) {
                    randomAccessFile.close();
                    randomAccessFile2.close();
                    return true;
                }
                randomAccessFile2.write(bArr, 0, i);
            }
        } catch (Exception unused) {
            return false;
        }
    }
}
