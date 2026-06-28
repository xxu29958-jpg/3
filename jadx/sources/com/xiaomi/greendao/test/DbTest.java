package com.xiaomi.greendao.test;

import android.app.Application;
import android.app.Instrumentation;
import android.database.sqlite.SQLiteDatabase;
import android.test.AndroidTestCase;
import com.xiaomi.greendao.DbUtils;
import java.util.Random;

/* JADX INFO: loaded from: classes3.dex */
public abstract class DbTest extends AndroidTestCase {
    public static final String h = "greendao-unittest-db.temp";
    public final Random i;
    public final boolean j;
    public SQLiteDatabase k;
    public Application l;

    public DbTest() {
        this(true);
    }

    public DbTest(boolean z) {
        this.j = z;
        this.i = new Random();
    }

    public <T extends Application> T A() {
        AndroidTestCase.assertNotNull("Application not yet created", this.l);
        return (T) this.l;
    }

    public SQLiteDatabase B() {
        if (this.j) {
            return SQLiteDatabase.create(null);
        }
        getContext().deleteDatabase(h);
        return getContext().openOrCreateDatabase(h, 0, null);
    }

    public <T extends Application> T a(Class<T> cls) {
        AndroidTestCase.assertNull("Application already created", this.l);
        try {
            T t = (T) Instrumentation.newApplication(cls, getContext());
            t.onCreate();
            this.l = t;
            return t;
        } catch (Exception e) {
            throw new RuntimeException("Could not create application " + cls, e);
        }
    }

    public void a(String str) {
        DbUtils.a(this.k, str);
    }

    public void setUp() {
        super.setUp();
        this.k = B();
    }

    public void tearDown() {
        if (this.l != null) {
            z();
        }
        this.k.close();
        if (!this.j) {
            getContext().deleteDatabase(h);
        }
        super.tearDown();
    }

    public void z() {
        AndroidTestCase.assertNotNull("Application not yet created", this.l);
        this.l.onTerminate();
        this.l = null;
    }
}
