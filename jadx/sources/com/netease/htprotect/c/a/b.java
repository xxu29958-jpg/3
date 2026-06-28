package com.netease.htprotect.c.a;

import cn.thinkingdata.core.router.TRouterMap;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class b extends RuntimeException {
    public b(String str, String[] strArr, String[] strArr2) {
        super("Could not find '" + str + "'. Looked for: " + Arrays.toString(strArr) + ", but only found: " + Arrays.toString(strArr2) + TRouterMap.DOT);
    }
}
