package com.xiaomi.gamecenter.sdk.utils.imgLoader;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Handler;
import android.text.TextUtils;
import android.util.Base64;
import android.util.LruCache;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.Map;
import java.util.TreeMap;

/* JADX INFO: loaded from: classes3.dex */
public class d {
    static final int a = 1;
    static final int b = -1;
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static final String i = "/Image_Cache";
    private static final long j = 1048576;
    private static volatile d k;
    private LruCache<String, Bitmap> d;
    private Map<String, String> e;
    private boolean c = true;
    private File f = null;
    private File g = null;
    private a h = null;

    private d() {
    }

    public static d a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 2085, new Class[0], d.class);
        if (patchProxyResultProxy.isSupported) {
            return (d) patchProxyResultProxy.result;
        }
        if (k == null) {
            synchronized (d.class) {
                if (k == null) {
                    k = new d();
                }
            }
        }
        return k;
    }

    private void a(Context context) throws Throwable {
        String str;
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, SDefine.eq, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        String strB = b(context);
        if (TextUtils.isEmpty(strB)) {
            str = "Cache file path null!!!";
        } else {
            this.f = new File(strB, i);
            Logger.d("MiGameImgLoader", "Cache dir path:" + this.f.getPath());
            boolean zExists = this.f.exists();
            if (this.e == null) {
                this.e = new HashMap();
            }
            if (zExists) {
                e();
            } else {
                zExists = this.f.mkdirs();
            }
            if (zExists) {
                return;
            }
            this.f = null;
            str = "Cache file creation failed !!!";
        }
        Logger.e("MiGameImgLoader", str);
    }

    private void a(String str, Bitmap bitmap) {
        LruCache<String, Bitmap> lruCache;
        if (PatchProxy.proxy(new Object[]{str, bitmap}, this, changeQuickRedirect, false, 2099, new Class[]{String.class, Bitmap.class}, Void.TYPE).isSupported || (lruCache = this.d) == null || bitmap == null) {
            return;
        }
        lruCache.put(str, bitmap);
    }

    private String b(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, SDefine.et, new Class[]{Context.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        File filesDir = context.getFilesDir();
        if (filesDir != null) {
            return filesDir.getPath();
        }
        return null;
    }

    private void b(String str, Bitmap bitmap) throws Throwable {
        Throwable th;
        if (PatchProxy.proxy(new Object[]{str, bitmap}, this, changeQuickRedirect, false, SDefine.es, new Class[]{String.class, Bitmap.class}, Void.TYPE).isSupported) {
            return;
        }
        FileOutputStream fileOutputStream = null;
        try {
            try {
                FileOutputStream fileOutputStream2 = new FileOutputStream(new File(this.f, str));
                try {
                    bitmap.compress(Bitmap.CompressFormat.PNG, 100, fileOutputStream2);
                    fileOutputStream2.flush();
                    h(str);
                    fileOutputStream2.close();
                } catch (IOException unused) {
                    fileOutputStream = fileOutputStream2;
                    if (fileOutputStream != null) {
                        fileOutputStream.close();
                    }
                } catch (Throwable th2) {
                    th = th2;
                    fileOutputStream = fileOutputStream2;
                    if (fileOutputStream == null) {
                        throw th;
                    }
                    try {
                        fileOutputStream.close();
                        throw th;
                    } catch (IOException unused2) {
                        throw th;
                    }
                }
            } catch (IOException unused3) {
            }
        } catch (IOException unused4) {
        } catch (Throwable th3) {
            th = th3;
        }
    }

    private void d() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.ep, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        int iMaxMemory = (int) (Runtime.getRuntime().maxMemory() / 1024);
        Logger.d("MiGameImgLoader");
        this.d = new LruCache<String, Bitmap>(iMaxMemory / 10) { // from class: com.xiaomi.gamecenter.sdk.utils.imgLoader.d.1
            public static ChangeQuickRedirect changeQuickRedirect;

            public int a(String str, Bitmap bitmap) {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, bitmap}, this, changeQuickRedirect, false, SDefine.ex, new Class[]{String.class, Bitmap.class}, Integer.TYPE);
                return patchProxyResultProxy.isSupported ? ((Integer) patchProxyResultProxy.result).intValue() : (bitmap.getRowBytes() * bitmap.getHeight()) / 1024;
            }

            @Override // android.util.LruCache
            public /* synthetic */ int sizeOf(String str, Bitmap bitmap) {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, bitmap}, this, changeQuickRedirect, false, SDefine.ey, new Class[]{Object.class, Object.class}, Integer.TYPE);
                return patchProxyResultProxy.isSupported ? ((Integer) patchProxyResultProxy.result).intValue() : a(str, bitmap);
            }
        };
    }

    private boolean d(String str) {
        LruCache<String, Bitmap> lruCache;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 2095, new Class[]{String.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : (!this.c || (lruCache = this.d) == null || lruCache.get(str) == null) ? false : true;
    }

    private Bitmap e(String str) {
        Object obj;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 2096, new Class[]{String.class}, Bitmap.class);
        if (patchProxyResultProxy.isSupported) {
            obj = patchProxyResultProxy.result;
        } else {
            if (this.d == null) {
                return null;
            }
            Logger.d("MiGameImgLoader", "Load from memory");
            obj = this.d.get(str);
        }
        return (Bitmap) obj;
    }

    /* JADX WARN: Can't wrap try/catch for region: R(13:14|(2:76|15)|(7:80|16|17|(3:19|(3:84|21|87)(1:86)|85)(1:83)|37|(2:68|47)|(2:66|29))|22|78|23|(2:26|24)|88|27|70|28|66|29) */
    /* JADX WARN: Can't wrap try/catch for region: R(14:14|76|15|(7:80|16|17|(3:19|(3:84|21|87)(1:86)|85)(1:83)|37|(2:68|47)|(2:66|29))|22|78|23|(2:26|24)|88|27|70|28|66|29) */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x00d7, code lost:
    
        r0 = th;
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x00db, code lost:
    
        r3 = r4;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x00e2, code lost:
    
        if (r3 != null) goto L64;
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x00e4, code lost:
    
        r3.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:42:0x00e7, code lost:
    
        if (r1 != null) goto L74;
     */
    /* JADX WARN: Code restructure failed: missing block: B:43:0x00e9, code lost:
    
        r1.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:44:0x00ec, code lost:
    
        throw r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:90:?, code lost:
    
        throw r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:91:?, code lost:
    
        throw r0;
     */
    /* JADX WARN: Removed duplicated region for block: B:52:0x0101 A[LOOP:3: B:51:0x00ff->B:52:0x0101, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:55:0x0125  */
    /* JADX WARN: Removed duplicated region for block: B:68:0x00f0 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:92:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void e() throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 297
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.utils.imgLoader.d.e():void");
    }

    private void f() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.ew, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        TreeMap treeMap = new TreeMap();
        for (String str : this.f.list()) {
            if (!"journal".equals(str) && !this.e.containsKey(str)) {
                new File(this.f, str).delete();
            }
        }
        for (Map.Entry<String, String> entry : this.e.entrySet()) {
            treeMap.put(Long.valueOf(Long.parseLong(entry.getValue())), entry.getKey());
        }
        LinkedList<String> linkedList = new LinkedList();
        int size = treeMap.size() / 2;
        for (Long l : treeMap.keySet()) {
            l.longValue();
            if (size <= 0) {
                break;
            }
            linkedList.add((String) treeMap.get(l));
            size--;
        }
        treeMap.clear();
        for (String str2 : linkedList) {
            File file = new File(this.f, str2);
            Logger.d("MiGameImgLoader", "Delete cache:" + str2);
            file.delete();
            this.e.remove(str2);
        }
        linkedList.clear();
    }

    private boolean f(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 2097, new Class[]{String.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        Map<String, String> map = this.e;
        if (map == null) {
            return false;
        }
        return map.containsKey(str);
    }

    private String g(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, SDefine.eu, new Class[]{String.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : new String(Base64.encode(str.getBytes(), 8)).replace("\n", "");
    }

    private void h(String str) throws Throwable {
        Throwable th;
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, SDefine.ev, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        String strValueOf = String.valueOf(System.currentTimeMillis());
        this.e.put(str, strValueOf);
        FileOutputStream fileOutputStream = null;
        try {
            try {
                if (this.g == null) {
                    this.g = new File(this.f, "journal");
                }
                if (!this.g.exists()) {
                    return;
                }
                FileOutputStream fileOutputStream2 = new FileOutputStream(this.g, true);
                try {
                    fileOutputStream2.write((str + " & " + strValueOf + "\n").getBytes());
                    fileOutputStream2.close();
                    return;
                } catch (IOException unused) {
                    fileOutputStream = fileOutputStream2;
                } catch (Throwable th2) {
                    th = th2;
                    fileOutputStream = fileOutputStream2;
                    if (fileOutputStream == null) {
                        throw th;
                    }
                    try {
                        fileOutputStream.close();
                        throw th;
                    } catch (IOException unused2) {
                        throw th;
                    }
                }
            } catch (IOException unused3) {
                return;
            }
        } catch (IOException unused4) {
        } catch (Throwable th3) {
            th = th3;
        }
        if (fileOutputStream != null) {
            fileOutputStream.close();
        }
    }

    int a(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 2087, new Class[]{String.class}, Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        if (TextUtils.isEmpty(str)) {
            return -1;
        }
        String strG = g(str);
        return (d(strG) || f(strG)) ? 1 : -1;
    }

    void a(Context context, Handler handler) throws Throwable {
        if (PatchProxy.proxy(new Object[]{context, handler}, this, changeQuickRedirect, false, 2086, new Class[]{Context.class, Handler.class}, Void.TYPE).isSupported) {
            return;
        }
        Logger.d("MiGameImgLoader", "Cache start init");
        if (k == null) {
            Logger.e("MiGameImgLoader", "Cache init failed");
            handler.sendEmptyMessage(-1);
        } else {
            d();
            a(context);
            handler.sendEmptyMessage(0);
            Logger.d("MiGameImgLoader", "Cache init success");
        }
    }

    void a(String str, Bitmap bitmap, boolean z) throws Throwable {
        if (PatchProxy.proxy(new Object[]{str, bitmap, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 2089, new Class[]{String.class, Bitmap.class, Boolean.TYPE}, Void.TYPE).isSupported || TextUtils.isEmpty(str) || bitmap == null) {
            return;
        }
        String strG = g(str);
        if (this.c) {
            a(strG, bitmap);
        }
        if (z) {
            b(strG, bitmap);
        }
    }

    public void a(boolean z) {
        this.c = z;
    }

    Bitmap b(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 2088, new Class[]{String.class}, Bitmap.class);
        if (patchProxyResultProxy.isSupported) {
            return (Bitmap) patchProxyResultProxy.result;
        }
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        String strG = g(str);
        if (d(strG) && this.c) {
            return e(strG);
        }
        if (f(strG)) {
            return c(strG);
        }
        return null;
    }

    public void b() {
        LruCache<String, Bitmap> lruCache;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2090, new Class[0], Void.TYPE).isSupported || (lruCache = this.d) == null) {
            return;
        }
        lruCache.evictAll();
    }

    public Bitmap c(String str) throws Throwable {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 2098, new Class[]{String.class}, Bitmap.class);
        if (patchProxyResultProxy.isSupported) {
            return (Bitmap) patchProxyResultProxy.result;
        }
        if (this.f == null) {
            return null;
        }
        Bitmap bitmapDecodeFile = BitmapFactory.decodeFile(new File(this.f, str).getPath());
        Logger.d("MiGameImgLoader", "Load from disk");
        h(str);
        return bitmapDecodeFile;
    }

    public void c() {
        File file;
        File[] fileArrListFiles;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2091, new Class[0], Void.TYPE).isSupported || (file = this.f) == null || !file.exists() || (fileArrListFiles = this.f.listFiles()) == null) {
            return;
        }
        for (File file2 : fileArrListFiles) {
            file2.delete();
        }
    }
}
