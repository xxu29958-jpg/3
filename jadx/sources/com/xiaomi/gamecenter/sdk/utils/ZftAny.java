package com.xiaomi.gamecenter.sdk.utils;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;

/* JADX INFO: loaded from: classes3.dex */
public class ZftAny<T> {
    public static ChangeQuickRedirect changeQuickRedirect;
    private T a;

    public ZftAny(T t) {
        this.a = t;
    }

    public T a() {
        return this.a;
    }

    public void a(T t) {
        this.a = t;
    }
}
