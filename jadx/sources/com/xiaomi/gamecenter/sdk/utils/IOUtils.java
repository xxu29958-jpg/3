package com.xiaomi.gamecenter.sdk.utils;

import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.Enumeration;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipInputStream;

/* JADX INFO: loaded from: classes3.dex */
public class IOUtils {
    private static final String a = "IOUtil";
    public static ChangeQuickRedirect changeQuickRedirect;

    public static String a(byte[] bArr) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{bArr}, null, changeQuickRedirect, true, 1856, new Class[]{byte[].class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        if (bArr == null) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        for (byte b : bArr) {
            String hexString = Integer.toHexString(b & 255);
            while (hexString.length() < 2) {
                hexString = SDefine.p + hexString;
            }
            sb.append(hexString);
        }
        return sb.toString();
    }

    public static void a(Closeable closeable) {
        if (PatchProxy.proxy(new Object[]{closeable}, null, changeQuickRedirect, true, 1862, new Class[]{Closeable.class}, Void.TYPE).isSupported || closeable == null) {
            return;
        }
        try {
            closeable.close();
        } catch (Exception unused) {
        }
    }

    private static void a(String str, String str2) {
        if (PatchProxy.proxy(new Object[]{str, str2}, null, changeQuickRedirect, true, 1857, new Class[]{String.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        File file = new File(str + "/" + str2);
        if (file.isDirectory()) {
            return;
        }
        file.mkdirs();
    }

    public static boolean a(File file, String str) throws Throwable {
        Throwable th;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{file, str}, null, changeQuickRedirect, true, 1860, new Class[]{File.class, String.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        ZipFile zipFile = null;
        if (str != null) {
            try {
                if (str.endsWith("/")) {
                    ZipFile zipFile2 = new ZipFile(file);
                    try {
                        Enumeration<? extends ZipEntry> enumerationEntries = zipFile2.entries();
                        byte[] bArr = new byte[1024];
                        while (enumerationEntries.hasMoreElements()) {
                            ZipEntry zipEntryNextElement = enumerationEntries.nextElement();
                            Logger.e(a, "ze.getName() = " + zipEntryNextElement.getName());
                            if (zipEntryNextElement.isDirectory()) {
                                a(str, zipEntryNextElement.getName());
                            } else {
                                b(str, zipEntryNextElement.getName());
                                FileOutputStream fileOutputStream = new FileOutputStream(str + zipEntryNextElement.getName());
                                BufferedInputStream bufferedInputStream = new BufferedInputStream(zipFile2.getInputStream(zipEntryNextElement));
                                while (true) {
                                    int i = bufferedInputStream.read(bArr, 0, 1024);
                                    if (i == -1) {
                                        break;
                                    }
                                    fileOutputStream.write(bArr, 0, i);
                                }
                                a((Closeable) bufferedInputStream);
                                a(fileOutputStream);
                            }
                        }
                        try {
                            zipFile2.close();
                        } catch (Exception unused) {
                        }
                        return true;
                    } catch (Exception unused2) {
                        zipFile = zipFile2;
                        if (zipFile != null) {
                            try {
                                zipFile.close();
                            } catch (Exception unused3) {
                            }
                        }
                        return false;
                    } catch (Throwable th2) {
                        th = th2;
                        zipFile = zipFile2;
                        if (zipFile == null) {
                            throw th;
                        }
                        try {
                            zipFile.close();
                            throw th;
                        } catch (Exception unused4) {
                            throw th;
                        }
                    }
                }
            } catch (Exception unused5) {
            } catch (Throwable th3) {
                th = th3;
            }
        }
        throw new IllegalArgumentException("folderPath must be not null and end with /");
    }

    public static boolean a(File file, String str, String str2) throws Throwable {
        Throwable th;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{file, str, str2}, null, changeQuickRedirect, true, 1861, new Class[]{File.class, String.class, String.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        ZipFile zipFile = null;
        if (str != null) {
            try {
                if (str.endsWith("/")) {
                    Pattern patternCompile = Pattern.compile(str2);
                    ZipFile zipFile2 = new ZipFile(file);
                    try {
                        Enumeration<? extends ZipEntry> enumerationEntries = zipFile2.entries();
                        byte[] bArr = new byte[1024];
                        while (enumerationEntries.hasMoreElements()) {
                            ZipEntry zipEntryNextElement = enumerationEntries.nextElement();
                            Logger.e(a, "ze.getName() = " + zipEntryNextElement.getName());
                            Matcher matcher = patternCompile.matcher(zipEntryNextElement.getName());
                            if (matcher != null && matcher.find()) {
                                if (zipEntryNextElement.isDirectory()) {
                                    a(str, zipEntryNextElement.getName());
                                } else {
                                    b(str, zipEntryNextElement.getName());
                                    FileOutputStream fileOutputStream = new FileOutputStream(str + zipEntryNextElement.getName());
                                    BufferedInputStream bufferedInputStream = new BufferedInputStream(zipFile2.getInputStream(zipEntryNextElement));
                                    while (true) {
                                        int i = bufferedInputStream.read(bArr, 0, 1024);
                                        if (i == -1) {
                                            break;
                                        }
                                        fileOutputStream.write(bArr, 0, i);
                                    }
                                    a((Closeable) bufferedInputStream);
                                    a(fileOutputStream);
                                }
                            }
                        }
                        try {
                            zipFile2.close();
                        } catch (Exception unused) {
                        }
                        return true;
                    } catch (Exception unused2) {
                        zipFile = zipFile2;
                        if (zipFile != null) {
                            try {
                                zipFile.close();
                            } catch (Exception unused3) {
                            }
                        }
                        return false;
                    } catch (Throwable th2) {
                        th = th2;
                        zipFile = zipFile2;
                        if (zipFile == null) {
                            throw th;
                        }
                        try {
                            zipFile.close();
                            throw th;
                        } catch (Exception unused4) {
                            throw th;
                        }
                    }
                }
            } catch (Exception unused5) {
            } catch (Throwable th3) {
                th = th3;
            }
        }
        throw new IllegalArgumentException("folderPath must be not null and end with /");
    }

    public static boolean a(InputStream inputStream, String str) throws Throwable {
        Throwable th;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{inputStream, str}, null, changeQuickRedirect, true, 1859, new Class[]{InputStream.class, String.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        ZipInputStream zipInputStream = null;
        if (str != null) {
            try {
                if (str.endsWith("/")) {
                    byte[] bArr = new byte[1024];
                    ZipInputStream zipInputStream2 = new ZipInputStream(inputStream);
                    while (true) {
                        try {
                            ZipEntry nextEntry = zipInputStream2.getNextEntry();
                            if (nextEntry == null) {
                                break;
                            }
                            Logger.e(a, "zip entry is " + nextEntry.getName());
                            if (nextEntry.isDirectory()) {
                                a(str, nextEntry.getName());
                            } else {
                                b(str, nextEntry.getName());
                                FileOutputStream fileOutputStream = new FileOutputStream(str + nextEntry.getName());
                                while (true) {
                                    int i = zipInputStream2.read(bArr, 0, 1024);
                                    if (i == -1) {
                                        break;
                                    }
                                    fileOutputStream.write(bArr, 0, i);
                                }
                                zipInputStream2.closeEntry();
                                fileOutputStream.close();
                            }
                        } catch (Exception unused) {
                            zipInputStream = zipInputStream2;
                            if (zipInputStream != null) {
                                try {
                                    zipInputStream.close();
                                } catch (IOException unused2) {
                                }
                            }
                            a((Closeable) inputStream);
                            return false;
                        } catch (Throwable th2) {
                            th = th2;
                            zipInputStream = zipInputStream2;
                            if (zipInputStream != null) {
                                try {
                                    zipInputStream.close();
                                } catch (IOException unused3) {
                                }
                            }
                            a((Closeable) inputStream);
                            throw th;
                        }
                    }
                    zipInputStream2.close();
                    try {
                        zipInputStream2.close();
                    } catch (IOException unused4) {
                    }
                    a((Closeable) inputStream);
                    return true;
                }
            } catch (Exception unused5) {
            } catch (Throwable th3) {
                th = th3;
            }
        }
        throw new IllegalArgumentException("folderPath must be not null and end with /");
    }

    public static byte[] a(InputStream inputStream) throws IOException {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{inputStream}, null, changeQuickRedirect, true, 1853, new Class[]{InputStream.class}, byte[].class);
        return patchProxyResultProxy.isSupported ? (byte[]) patchProxyResultProxy.result : a(inputStream, 1024);
    }

    public static byte[] a(InputStream inputStream, int i) throws IOException {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{inputStream, new Integer(i)}, null, changeQuickRedirect, true, 1854, new Class[]{InputStream.class, Integer.TYPE}, byte[].class);
        if (patchProxyResultProxy.isSupported) {
            return (byte[]) patchProxyResultProxy.result;
        }
        if (inputStream == null) {
            return null;
        }
        if (i < 1) {
            i = 1;
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[i];
        while (true) {
            int i2 = inputStream.read(bArr);
            if (i2 == -1) {
                byteArrayOutputStream.close();
                inputStream.close();
                return byteArrayOutputStream.toByteArray();
            }
            byteArrayOutputStream.write(bArr, 0, i2);
        }
    }

    private static void b(String str, String str2) {
        int iLastIndexOf;
        if (PatchProxy.proxy(new Object[]{str, str2}, null, changeQuickRedirect, true, 1858, new Class[]{String.class, String.class}, Void.TYPE).isSupported || str2 == null || (iLastIndexOf = str2.lastIndexOf("/")) < 0) {
            return;
        }
        File file = new File(str + "/" + str2.substring(0, iLastIndexOf + 1));
        if (file.isDirectory()) {
            return;
        }
        file.mkdirs();
    }

    public static byte[] b(InputStream inputStream) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{inputStream}, null, changeQuickRedirect, true, 1855, new Class[]{InputStream.class}, byte[].class);
        if (patchProxyResultProxy.isSupported) {
            return (byte[]) patchProxyResultProxy.result;
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[8192];
        while (true) {
            try {
                int i = inputStream.read(bArr, 0, 8192);
                if (i <= 0) {
                    byte[] byteArray = byteArrayOutputStream.toByteArray();
                    a((Closeable) inputStream);
                    a(byteArrayOutputStream);
                    return byteArray;
                }
                byteArrayOutputStream.write(bArr, 0, i);
            } catch (Exception unused) {
                a((Closeable) inputStream);
                a(byteArrayOutputStream);
                return null;
            } catch (Throwable th) {
                a((Closeable) inputStream);
                a(byteArrayOutputStream);
                throw th;
            }
        }
    }
}
