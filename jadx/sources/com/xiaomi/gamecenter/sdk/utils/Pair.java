package com.xiaomi.gamecenter.sdk.utils;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class Pair<K, V> implements Map.Entry<K, V> {
    public static ChangeQuickRedirect changeQuickRedirect;
    private K a;
    private V b;

    public Pair(K k, V v) {
        this.a = k;
        this.b = v;
    }

    @Override // java.util.Map.Entry
    public K getKey() {
        return this.a;
    }

    @Override // java.util.Map.Entry
    public V getValue() {
        return this.b;
    }

    @Override // java.util.Map.Entry
    public V setValue(V v) {
        this.b = v;
        return v;
    }
}
