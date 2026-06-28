package com.xiaomi.greendao.async;

import com.xiaomi.greendao.DaoException;

/* JADX INFO: loaded from: classes3.dex */
public class AsyncDaoException extends DaoException {
    public static final long b = 5872157552005102382L;
    public final AsyncOperation c;

    public AsyncDaoException(AsyncOperation asyncOperation, Throwable th) {
        super(th);
        this.c = asyncOperation;
    }

    public AsyncOperation a() {
        return this.c;
    }
}
