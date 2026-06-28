package com.xiaomi.greendao.internal;

import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteStatement;

/* JADX INFO: loaded from: classes3.dex */
public class TableStatements {
    public final SQLiteDatabase a;
    public final String b;
    public final String[] c;
    public final String[] d;
    public volatile SQLiteStatement e;
    public volatile SQLiteStatement f;
    public volatile SQLiteStatement g;
    public volatile SQLiteStatement h;
    public volatile String i;
    public volatile String j;
    public volatile String k;
    public volatile String l;

    public TableStatements(SQLiteDatabase sQLiteDatabase, String str, String[] strArr, String[] strArr2) {
        this.a = sQLiteDatabase;
        this.b = str;
        this.c = strArr;
        this.d = strArr2;
    }

    public SQLiteStatement a() {
        if (this.e == null) {
            synchronized (this) {
                if (this.e == null) {
                    this.e = this.a.compileStatement(SqlUtils.a("INSERT INTO ", this.b, this.c));
                }
            }
        }
        return this.e;
    }

    public SQLiteStatement b() {
        if (this.f == null) {
            synchronized (this) {
                if (this.f == null) {
                    this.f = this.a.compileStatement(SqlUtils.a("INSERT OR REPLACE INTO ", this.b, this.c));
                }
            }
        }
        return this.f;
    }

    public SQLiteStatement c() {
        if (this.h == null) {
            synchronized (this) {
                if (this.h == null) {
                    this.h = this.a.compileStatement(SqlUtils.a(this.b, this.d));
                }
            }
        }
        return this.h;
    }

    public SQLiteStatement d() {
        if (this.g == null) {
            synchronized (this) {
                if (this.g == null) {
                    this.g = this.a.compileStatement(SqlUtils.a(this.b, this.c, this.d));
                }
            }
        }
        return this.g;
    }

    public String e() {
        if (this.i == null) {
            this.i = SqlUtils.a(this.b, "T", this.c, false);
        }
        return this.i;
    }

    public String f() {
        if (this.l == null) {
            this.l = SqlUtils.a(this.b, "T", this.d, false);
        }
        return this.l;
    }

    public String g() {
        if (this.j == null) {
            StringBuilder sb = new StringBuilder(e());
            sb.append("WHERE ");
            SqlUtils.b(sb, "T", this.d);
            this.j = sb.toString();
        }
        return this.j;
    }

    public String h() {
        if (this.k == null) {
            this.k = e() + "WHERE ROWID=?";
        }
        return this.k;
    }
}
