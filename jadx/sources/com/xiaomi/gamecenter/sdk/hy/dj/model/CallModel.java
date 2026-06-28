package com.xiaomi.gamecenter.sdk.hy.dj.model;

import com.xiaomi.gamecenter.sdk.hy.dj.a;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.io.Serializable;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.atomic.AtomicLong;

/* JADX INFO: loaded from: classes3.dex */
public class CallModel implements Serializable {
    private static AtomicLong a = new AtomicLong();
    private static Map b = Collections.synchronizedMap(new HashMap());
    public static ChangeQuickRedirect changeQuickRedirect;

    public static long a(a aVar) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{aVar}, null, changeQuickRedirect, true, 774, new Class[]{a.class}, Long.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Long) patchProxyResultProxy.result).longValue();
        }
        if (aVar == null) {
            return 0L;
        }
        long jIncrementAndGet = a.incrementAndGet();
        b.put(Long.valueOf(jIncrementAndGet), aVar);
        return jIncrementAndGet;
    }

    public static a a(long j) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Long(j)}, null, changeQuickRedirect, true, 775, new Class[]{Long.TYPE}, a.class);
        return (a) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : b.remove(Long.valueOf(j)));
    }

    public static boolean b(long j) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Long(j)}, null, changeQuickRedirect, true, 776, new Class[]{Long.TYPE}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : b.containsKey(Long.valueOf(j));
    }
}
