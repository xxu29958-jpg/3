package com.xiaomi.gamecenter.channel.frs;

import java.nio.ByteBuffer;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public final class e implements g {
    private /* synthetic */ Map a;

    e(Map map) {
        this.a = map;
    }

    @Override // com.xiaomi.gamecenter.channel.frs.g
    public final a a(Map map) {
        Map map2 = this.a;
        if (map2 != null && !map2.isEmpty()) {
            map.putAll(this.a);
        }
        a aVar = new a();
        for (Map.Entry entry : map.entrySet()) {
            aVar.a(new b(((Integer) entry.getKey()).intValue(), (ByteBuffer) entry.getValue()));
        }
        return aVar;
    }
}
