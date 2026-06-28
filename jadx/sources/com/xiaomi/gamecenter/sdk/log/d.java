package com.xiaomi.gamecenter.sdk.log;

import android.content.Context;
import android.text.TextUtils;
import com.google.zxing.pdf417.PDF417Common;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.utils.MD5;
import java.io.File;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes3.dex */
public class d {
    public static final String a = "RuntimeLogger";
    public static final int b = 10;
    public static final int c = 100;
    public static ChangeQuickRedirect changeQuickRedirect;
    private static final d d = new d();
    private String g;
    private final ExecutorService e = Executors.newCachedThreadPool();
    private final ExecutorService f = Executors.newFixedThreadPool(1);
    private Map<String, RuntimeLogWriter> h = Collections.synchronizedMap(new LinkedHashMap<String, RuntimeLogWriter>() { // from class: com.xiaomi.gamecenter.sdk.log.d.1
        public static ChangeQuickRedirect changeQuickRedirect;

        @Override // java.util.LinkedHashMap
        public boolean removeEldestEntry(Map.Entry<String, RuntimeLogWriter> entry) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{entry}, this, changeQuickRedirect, false, 930, new Class[]{Map.Entry.class}, Boolean.TYPE);
            if (patchProxyResultProxy.isSupported) {
                return ((Boolean) patchProxyResultProxy.result).booleanValue();
            }
            if (size() <= 10) {
                return false;
            }
            entry.getValue().b();
            return true;
        }
    });
    private boolean i = true;

    private d() {
    }

    public static d a() {
        return d;
    }

    static /* synthetic */ List a(d dVar, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{dVar, str}, null, changeQuickRedirect, true, PDF417Common.NUMBER_OF_CODEWORDS, new Class[]{d.class, String.class}, List.class);
        return patchProxyResultProxy.isSupported ? (List) patchProxyResultProxy.result : dVar.a(str);
    }

    private List<File> a(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 926, new Class[]{String.class}, List.class);
        if (patchProxyResultProxy.isSupported) {
            return (List) patchProxyResultProxy.result;
        }
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        File file = new File(str);
        if (!file.isDirectory()) {
            return null;
        }
        File[] fileArrListFiles = file.listFiles();
        ArrayList arrayList = new ArrayList();
        if (fileArrListFiles != null && fileArrListFiles.length > 0) {
            for (File file2 : fileArrListFiles) {
                if (file2.isDirectory()) {
                    List<File> listA = a(file2.getAbsolutePath());
                    if (listA != null && listA.size() > 0) {
                        arrayList.addAll(listA);
                    }
                } else {
                    arrayList.add(file2);
                }
            }
            Collections.sort(arrayList, new Comparator<File>() { // from class: com.xiaomi.gamecenter.sdk.log.d.3
                public static ChangeQuickRedirect changeQuickRedirect;

                public int a(File file3, File file4) {
                    PatchProxyResult patchProxyResultProxy2 = PatchProxy.proxy(new Object[]{file3, file4}, this, changeQuickRedirect, false, 932, new Class[]{File.class, File.class}, Integer.TYPE);
                    if (patchProxyResultProxy2.isSupported) {
                        return ((Integer) patchProxyResultProxy2.result).intValue();
                    }
                    long jLastModified = file3.lastModified() - file4.lastModified();
                    if (jLastModified > 0) {
                        return -1;
                    }
                    return jLastModified == 0 ? 0 : 1;
                }

                @Override // java.util.Comparator
                public /* synthetic */ int compare(File file3, File file4) {
                    PatchProxyResult patchProxyResultProxy2 = PatchProxy.proxy(new Object[]{file3, file4}, this, changeQuickRedirect, false, 933, new Class[]{Object.class, Object.class}, Integer.TYPE);
                    return patchProxyResultProxy2.isSupported ? ((Integer) patchProxyResultProxy2.result).intValue() : a(file3, file4);
                }
            });
        }
        return arrayList;
    }

    private RuntimeLogWriter b(String str, String str2) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2}, this, changeQuickRedirect, false, 922, new Class[]{String.class, String.class}, RuntimeLogWriter.class);
        return (RuntimeLogWriter) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : this.h.get(c(str, str2)));
    }

    private String c(String str, String str2) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2}, this, changeQuickRedirect, false, 923, new Class[]{String.class, String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        return str + File.separator + str2;
    }

    private String d(String str, String str2) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2}, this, changeQuickRedirect, false, 924, new Class[]{String.class, String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        String str3 = this.g + File.separator + str + File.separator + str2;
        File file = new File(str3);
        if (!file.exists()) {
            file.mkdirs();
        }
        return str3;
    }

    private static String e() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 927, new Class[0], String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : MD5.a(UUID.randomUUID().toString().getBytes());
    }

    private String e(String str, String str2) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2}, this, changeQuickRedirect, false, 925, new Class[]{String.class, String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        return d(str, str2) + File.separator + e() + ".log";
    }

    public void a(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 917, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        this.g = context.getCacheDir() + File.separator + "runtime";
    }

    public void a(String str, String str2) {
        RuntimeLogWriter runtimeLogWriterB;
        if (PatchProxy.proxy(new Object[]{str, str2}, this, changeQuickRedirect, false, 921, new Class[]{String.class, String.class}, Void.TYPE).isSupported || (runtimeLogWriterB = b(str, str2)) == null) {
            return;
        }
        runtimeLogWriterB.b();
        this.h.remove(c(str, str2));
    }

    public void a(String str, String str2, String str3) {
        if (!PatchProxy.proxy(new Object[]{str, str2, str3}, this, changeQuickRedirect, false, 919, new Class[]{String.class, String.class, String.class}, Void.TYPE).isSupported && this.i) {
            RuntimeLogWriter runtimeLogWriter = new RuntimeLogWriter(e(str, str2), str3, str2);
            this.h.put(c(str, str2), runtimeLogWriter);
            this.e.execute(runtimeLogWriter);
        }
    }

    public void a(boolean z) {
        if (PatchProxy.proxy(new Object[]{new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 918, new Class[]{Boolean.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        this.i = z;
        this.f.execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.log.d.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                d dVar;
                List<File> listA;
                int i = 0;
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 931, new Class[0], Void.TYPE).isSupported || (listA = d.a((dVar = d.this), dVar.g)) == null) {
                    return;
                }
                for (File file : listA) {
                    if (d.this.i) {
                        Iterator it = d.this.h.values().iterator();
                        while (true) {
                            if (it.hasNext()) {
                                if (TextUtils.equals(((RuntimeLogWriter) it.next()).a(), file.getAbsolutePath())) {
                                    break;
                                }
                            } else if (i < 100) {
                                i++;
                                d.this.f.execute(new RuntimeLoggerUploader(file.getAbsolutePath(), true));
                            }
                        }
                    }
                    file.delete();
                }
            }
        });
    }

    public ExecutorService b() {
        return this.f;
    }

    public void b(String str, String str2, String str3) {
        if (!PatchProxy.proxy(new Object[]{str, str2, str3}, this, changeQuickRedirect, false, 920, new Class[]{String.class, String.class, String.class}, Void.TYPE).isSupported && this.i) {
            if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
                try {
                    Iterator<RuntimeLogWriter> it = this.h.values().iterator();
                    while (it.hasNext()) {
                        it.next().a(str3);
                    }
                    return;
                } catch (Exception unused) {
                    return;
                }
            }
            RuntimeLogWriter runtimeLogWriterB = b(str, str2);
            if (runtimeLogWriterB != null) {
                runtimeLogWriterB.a(str3);
            }
        }
    }

    public boolean c() {
        return this.i;
    }

    public void d() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, PDF417Common.MAX_CODEWORDS_IN_BARCODE, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        try {
            File file = new File(this.g);
            if (file.exists()) {
                file.delete();
            }
        } catch (Throwable unused) {
        }
    }
}
