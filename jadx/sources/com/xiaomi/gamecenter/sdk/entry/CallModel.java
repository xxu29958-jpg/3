package com.xiaomi.gamecenter.sdk.entry;

import com.xiaomi.gamecenter.sdk.pay.b;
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
    public static ChangeQuickRedirect changeQuickRedirect;
    private static AtomicLong value = new AtomicLong();
    private static Map map = Collections.synchronizedMap(new HashMap());

    public static long add(b bVar) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{bVar}, null, changeQuickRedirect, true, 547, new Class[]{b.class}, Long.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Long) patchProxyResultProxy.result).longValue();
        }
        if (bVar == null) {
            return 0L;
        }
        long jIncrementAndGet = value.incrementAndGet();
        map.put(Long.valueOf(jIncrementAndGet), bVar);
        return jIncrementAndGet;
    }

    public static b get(long j) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Long(j)}, null, changeQuickRedirect, true, 548, new Class[]{Long.TYPE}, b.class);
        return (b) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : map.get(Long.valueOf(j)));
    }

    public static boolean isExist(long j) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Long(j)}, null, changeQuickRedirect, true, 550, new Class[]{Long.TYPE}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : map.containsKey(Long.valueOf(j));
    }

    public static b remove(long j) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Long(j)}, null, changeQuickRedirect, true, 549, new Class[]{Long.TYPE}, b.class);
        return (b) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : map.remove(Long.valueOf(j)));
    }
}
