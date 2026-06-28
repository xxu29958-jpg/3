package com.xiaomi.gamecenter.channel.frs;

import java.nio.ByteBuffer;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public final class f implements g {
    private /* synthetic */ int a;

    f(int i) {
        this.a = i;
    }

    @Override // com.xiaomi.gamecenter.channel.frs.g
    public final a a(Map map) {
        a aVar = new a();
        for (Map.Entry entry : map.entrySet()) {
            if (((Integer) entry.getKey()).intValue() != this.a) {
                aVar.a(new b(((Integer) entry.getKey()).intValue(), (ByteBuffer) entry.getValue()));
            }
        }
        return aVar;
    }
}
