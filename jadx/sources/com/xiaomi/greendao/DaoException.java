package com.xiaomi.greendao;

import android.database.SQLException;

/* JADX INFO: loaded from: classes3.dex */
public class DaoException extends SQLException {
    public static final long a = -5877937327907457779L;

    public DaoException() {
    }

    public DaoException(String str) {
        super(str);
    }

    public DaoException(String str, Throwable th) {
        super(str);
        a(th);
    }

    public DaoException(Throwable th) {
        a(th);
    }

    public void a(Throwable th) {
        try {
            initCause(th);
        } catch (Throwable th2) {
            DaoLog.e("Could not set initial cause", th2);
            DaoLog.e("Initial cause is:", th);
        }
    }
}
