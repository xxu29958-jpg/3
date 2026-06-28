package com.xiaomi.onetrack.util;

import com.xiaomi.onetrack.util.s;

/* JADX INFO: loaded from: classes3.dex */
final class t implements s.a {
    final /* synthetic */ boolean a;

    t(boolean z) {
        this.a = z;
    }

    @Override // com.xiaomi.onetrack.util.s.a
    public boolean a(Object obj) {
        if (this.a) {
            return s.a(obj);
        }
        return s.b(obj);
    }
}
