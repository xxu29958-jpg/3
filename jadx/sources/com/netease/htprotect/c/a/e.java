package com.netease.htprotect.c.a;

import android.os.Build;
import com.netease.htprotect.c.a.c;

/* JADX INFO: loaded from: classes.dex */
final class e implements c.b {
    e() {
    }

    @Override // com.netease.htprotect.c.a.c.b
    public final void a(String str) {
        System.loadLibrary(str);
    }

    @Override // com.netease.htprotect.c.a.c.b
    public final String[] a() {
        return Build.SUPPORTED_ABIS.length > 0 ? Build.SUPPORTED_ABIS : !f.a(Build.CPU_ABI2) ? new String[]{Build.CPU_ABI, Build.CPU_ABI2} : new String[]{Build.CPU_ABI};
    }

    @Override // com.netease.htprotect.c.a.c.b
    public final void b(String str) {
        System.load(str);
    }

    @Override // com.netease.htprotect.c.a.c.b
    public final String c(String str) {
        return (str.startsWith("lib") && str.endsWith(".so")) ? str : System.mapLibraryName(str);
    }

    @Override // com.netease.htprotect.c.a.c.b
    public final String d(String str) {
        return str.substring(3, str.length() - 3);
    }
}
