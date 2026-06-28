package cn.thinkingdata.analytics.f;

import android.content.ContentValues;
import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import android.database.sqlite.SQLiteOpenHelper;
import cn.thinkingdata.core.utils.TDLog;
import java.io.File;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class c {
    private static final String b = "CREATE TABLE " + EnumC0012c.EVENTS.a() + " (_id INTEGER PRIMARY KEY AUTOINCREMENT, clickdata TEXT NOT NULL, creattime INTEGER NOT NULL, token TEXT NOT NULL DEFAULT '')";
    private static final String c = "CREATE INDEX IF NOT EXISTS time_idx ON " + EnumC0012c.EVENTS.a() + " (creattime);";
    private static final Map<Context, c> d = new HashMap();
    private final a a;

    private static class a extends SQLiteOpenHelper {
        private final File a;
        private final int b;

        public a(Context context, String str) {
            super(context, str, (SQLiteDatabase.CursorFactory) null, 1);
            this.a = context.getDatabasePath(str);
            this.b = f.a(context).c();
        }

        boolean a() {
            return !this.a.exists() || b() < this.b;
        }

        /* JADX WARN: Removed duplicated region for block: B:14:0x003b A[PHI: r1 r2
  0x003b: PHI (r1v1 int) = (r1v0 int), (r1v3 int) binds: [B:13:0x0039, B:7:0x0030] A[DONT_GENERATE, DONT_INLINE]
  0x003b: PHI (r2v3 android.database.Cursor) = (r2v1 android.database.Cursor), (r2v4 android.database.Cursor) binds: [B:13:0x0039, B:7:0x0030] A[DONT_GENERATE, DONT_INLINE]] */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        int b() {
            /*
                r5 = this;
                java.lang.String r0 = "SELECT count(*) FROM "
                r1 = 0
                r2 = 0
                android.database.sqlite.SQLiteDatabase r3 = r5.getReadableDatabase()     // Catch: java.lang.Throwable -> L33 java.lang.Exception -> L35
                java.lang.StringBuilder r4 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L33 java.lang.Exception -> L35
                r4.<init>(r0)     // Catch: java.lang.Throwable -> L33 java.lang.Exception -> L35
                cn.thinkingdata.analytics.f.c$c r0 = cn.thinkingdata.analytics.f.c.EnumC0012c.EVENTS     // Catch: java.lang.Throwable -> L33 java.lang.Exception -> L35
                java.lang.String r0 = r0.a()     // Catch: java.lang.Throwable -> L33 java.lang.Exception -> L35
                java.lang.StringBuilder r0 = r4.append(r0)     // Catch: java.lang.Throwable -> L33 java.lang.Exception -> L35
                java.lang.String r0 = r0.toString()     // Catch: java.lang.Throwable -> L33 java.lang.Exception -> L35
                android.database.Cursor r2 = r3.rawQuery(r0, r2)     // Catch: java.lang.Throwable -> L33 java.lang.Exception -> L35
                boolean r0 = r2.moveToNext()     // Catch: java.lang.Throwable -> L33 java.lang.Exception -> L35
                if (r0 == 0) goto L30
                java.lang.String r0 = "count(*)"
                int r0 = r2.getColumnIndex(r0)     // Catch: java.lang.Throwable -> L33 java.lang.Exception -> L35
                int r0 = r2.getInt(r0)     // Catch: java.lang.Throwable -> L33 java.lang.Exception -> L35
                r1 = r0
            L30:
                if (r2 == 0) goto L3e
                goto L3b
            L33:
                r0 = move-exception
                goto L3f
            L35:
                r0 = move-exception
                r0.printStackTrace()     // Catch: java.lang.Throwable -> L33
                if (r2 == 0) goto L3e
            L3b:
                r2.close()
            L3e:
                return r1
            L3f:
                if (r2 == 0) goto L44
                r2.close()
            L44:
                throw r0
            */
            throw new UnsupportedOperationException("Method not decompiled: cn.thinkingdata.analytics.f.c.a.b():int");
        }

        void c() {
            close();
            this.a.delete();
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
            TDLog.d("ThinkingAnalytics.DatabaseAdapter", "Creating a new ThinkingData events database");
            sQLiteDatabase.execSQL(c.b);
            sQLiteDatabase.execSQL(c.c);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
            TDLog.d("ThinkingAnalytics.DatabaseAdapter", "Upgrading ThinkingData events database");
            sQLiteDatabase.execSQL("DROP TABLE IF EXISTS " + EnumC0012c.EVENTS.a());
            sQLiteDatabase.execSQL(c.b);
            sQLiteDatabase.execSQL(c.c);
        }
    }

    private class b extends SQLiteOpenHelper {
        b(c cVar, Context context, String str) {
            super(context, str, (SQLiteDatabase.CursorFactory) null, 1);
        }

        /* JADX WARN: Removed duplicated region for block: B:17:0x0065 A[PHI: r4
  0x0065: PHI (r4v3 android.database.Cursor) = (r4v2 android.database.Cursor), (r4v4 android.database.Cursor) binds: [B:16:0x0063, B:9:0x0057] A[DONT_GENERATE, DONT_INLINE]] */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        org.json.JSONArray a() {
            /*
                r8 = this;
                java.lang.String r0 = "clickdata"
                java.lang.String r1 = "creattime"
                java.lang.String r2 = "SELECT * FROM "
                org.json.JSONArray r3 = new org.json.JSONArray
                r3.<init>()
                r4 = 0
                android.database.sqlite.SQLiteDatabase r5 = r8.getReadableDatabase()     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
                java.lang.StringBuilder r6 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
                r6.<init>(r2)     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
                cn.thinkingdata.analytics.f.c$c r2 = cn.thinkingdata.analytics.f.c.EnumC0012c.EVENTS     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
                java.lang.StringBuilder r2 = r6.append(r2)     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
                java.lang.String r6 = " ORDER BY ?"
                java.lang.StringBuilder r2 = r2.append(r6)     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
                java.lang.String r2 = r2.toString()     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
                r6 = 1
                java.lang.String[] r6 = new java.lang.String[r6]     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
                r7 = 0
                r6[r7] = r1     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
                android.database.Cursor r4 = r5.rawQuery(r2, r6)     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
            L2f:
                boolean r2 = r4.moveToNext()     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
                if (r2 == 0) goto L54
                org.json.JSONObject r2 = new org.json.JSONObject     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
                r2.<init>()     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
                int r5 = r4.getColumnIndex(r1)     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
                java.lang.String r5 = r4.getString(r5)     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
                r2.put(r1, r5)     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
                int r5 = r4.getColumnIndex(r0)     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
                java.lang.String r5 = r4.getString(r5)     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
                r2.put(r0, r5)     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
                r3.put(r2)     // Catch: java.lang.Throwable -> L5a java.lang.Exception -> L5c
                goto L2f
            L54:
                r8.close()
                if (r4 == 0) goto L68
                goto L65
            L5a:
                r0 = move-exception
                goto L69
            L5c:
                r0 = move-exception
                r0.printStackTrace()     // Catch: java.lang.Throwable -> L5a
                r8.close()
                if (r4 == 0) goto L68
            L65:
                r4.close()
            L68:
                return r3
            L69:
                r8.close()
                if (r4 == 0) goto L71
                r4.close()
            L71:
                throw r0
            */
            throw new UnsupportedOperationException("Method not decompiled: cn.thinkingdata.analytics.f.c.b.a():org.json.JSONArray");
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
        }
    }

    /* JADX INFO: renamed from: cn.thinkingdata.analytics.f.c$c, reason: collision with other inner class name */
    public enum EnumC0012c {
        EVENTS("events");

        private final String a;

        EnumC0012c(String str) {
            this.a = str;
        }

        public String a() {
            return this.a;
        }
    }

    c(Context context) {
        this(context, "thinkingdata");
    }

    c(Context context, String str) {
        this.a = new a(context, str);
        try {
            File databasePath = context.getDatabasePath(context.getPackageName());
            if (databasePath.exists()) {
                JSONArray jSONArrayA = new b(this, context, context.getPackageName()).a();
                for (int i = 0; i < jSONArrayA.length(); i++) {
                    try {
                        JSONObject jSONObject = jSONArrayA.getJSONObject(i);
                        ContentValues contentValues = new ContentValues();
                        contentValues.put("clickdata", jSONObject.getString("clickdata"));
                        contentValues.put("creattime", jSONObject.getString("creattime"));
                        TDLog.d("ThinkingAnalytics.DatabaseAdapter", contentValues.toString());
                        this.a.getWritableDatabase().insert(EnumC0012c.EVENTS.a(), null, contentValues);
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
                databasePath.delete();
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    static c a(Context context) {
        c cVar;
        Map<Context, c> map = d;
        synchronized (map) {
            Context applicationContext = context.getApplicationContext();
            if (map.containsKey(applicationContext)) {
                cVar = map.get(applicationContext);
            } else {
                cVar = new c(applicationContext);
                map.put(applicationContext, cVar);
            }
        }
        return cVar;
    }

    private boolean c() {
        return this.a.a();
    }

    /* JADX WARN: Removed duplicated region for block: B:22:0x007a A[PHI: r3 r8
  0x007a: PHI (r3v3 android.database.Cursor) = (r3v2 android.database.Cursor), (r3v4 android.database.Cursor) binds: [B:21:0x0078, B:10:0x0055] A[DONT_GENERATE, DONT_INLINE]
  0x007a: PHI (r8v5 int) = (r8v4 int), (r8v11 int) binds: [B:21:0x0078, B:10:0x0055] A[DONT_GENERATE, DONT_INLINE]] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public int a(java.lang.String r8, cn.thinkingdata.analytics.f.c.EnumC0012c r9, java.lang.String r10) {
        /*
            r7 = this;
            java.lang.String r0 = "SELECT COUNT(*) FROM "
            java.lang.String r1 = " AND token = ?"
            java.lang.String r2 = "could not clean data from "
            java.lang.String r9 = r9.a()
            r3 = 0
            cn.thinkingdata.analytics.f.c$a r4 = r7.a     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
            android.database.sqlite.SQLiteDatabase r4 = r4.getWritableDatabase()     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
            java.lang.StringBuilder r5 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
            java.lang.String r6 = "_id <= ?"
            r5.<init>(r6)     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
            if (r10 == 0) goto L1d
            r5.append(r1)     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
        L1d:
            java.lang.String r1 = r5.toString()     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
            java.lang.String[] r8 = new java.lang.String[]{r8, r10}     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
            r4.delete(r9, r1, r8)     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
            java.lang.StringBuilder r8 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
            java.lang.StringBuilder r1 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
            r1.<init>(r0)     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
            java.lang.StringBuilder r0 = r1.append(r9)     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
            java.lang.String r0 = r0.toString()     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
            r8.<init>(r0)     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
            if (r10 == 0) goto L41
            java.lang.String r0 = " WHERE token= ?"
            r8.append(r0)     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
        L41:
            java.lang.String r8 = r8.toString()     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
            java.lang.String[] r10 = new java.lang.String[]{r10}     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
            android.database.Cursor r3 = r4.rawQuery(r8, r10)     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
            r3.moveToFirst()     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
            r8 = 0
            int r8 = r3.getInt(r8)     // Catch: java.lang.Throwable -> L58 android.database.sqlite.SQLiteException -> L5a
            if (r3 == 0) goto L7d
            goto L7a
        L58:
            r8 = move-exception
            goto L7e
        L5a:
            r8 = move-exception
            java.lang.String r10 = "ThinkingAnalytics.DatabaseAdapter"
            java.lang.StringBuilder r0 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L58
            r0.<init>(r2)     // Catch: java.lang.Throwable -> L58
            java.lang.StringBuilder r9 = r0.append(r9)     // Catch: java.lang.Throwable -> L58
            java.lang.String r9 = r9.toString()     // Catch: java.lang.Throwable -> L58
            cn.thinkingdata.core.utils.TDLog.e(r10, r9, r8)     // Catch: java.lang.Throwable -> L58
            if (r3 == 0) goto L72
            r3.close()     // Catch: java.lang.Throwable -> L58
        L72:
            cn.thinkingdata.analytics.f.c$a r8 = r7.a     // Catch: java.lang.Throwable -> L58
            r8.c()     // Catch: java.lang.Throwable -> L58
            r8 = -1
            if (r3 == 0) goto L7d
        L7a:
            r3.close()
        L7d:
            return r8
        L7e:
            if (r3 == 0) goto L83
            r3.close()
        L83:
            throw r8
        */
        throw new UnsupportedOperationException("Method not decompiled: cn.thinkingdata.analytics.f.c.a(java.lang.String, cn.thinkingdata.analytics.f.c$c, java.lang.String):int");
    }

    /* JADX WARN: Removed duplicated region for block: B:29:0x00cd A[PHI: r5 r11
  0x00cd: PHI (r5v3 android.database.Cursor) = (r5v2 android.database.Cursor), (r5v4 android.database.Cursor) binds: [B:28:0x00cb, B:18:0x00a4] A[DONT_GENERATE, DONT_INLINE]
  0x00cd: PHI (r11v5 int) = (r11v4 int), (r11v18 int) binds: [B:28:0x00cb, B:18:0x00a4] A[DONT_GENERATE, DONT_INLINE]] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public int a(org.json.JSONObject r11, cn.thinkingdata.analytics.f.c.EnumC0012c r12, java.lang.String r13) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 215
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: cn.thinkingdata.analytics.f.c.a(org.json.JSONObject, cn.thinkingdata.analytics.f.c$c, java.lang.String):int");
    }

    public void a(long j, EnumC0012c enumC0012c) {
        try {
            this.a.getWritableDatabase().delete(enumC0012c.a(), "creattime <= ?", new String[]{j + ""});
        } catch (SQLiteException e) {
            TDLog.e("ThinkingAnalytics.DatabaseAdapter", "Could not clean timed-out records. Re-initializing database.", e);
            this.a.c();
        }
    }

    public void a(EnumC0012c enumC0012c, String str) {
        try {
            this.a.getWritableDatabase().delete(enumC0012c.a(), "token = ?", new String[]{str});
        } catch (SQLiteException e) {
            TDLog.e("ThinkingAnalytics.DatabaseAdapter", "Could not clean records. Re-initializing database.", e);
            this.a.c();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:50:0x00f5 A[PHI: r3 r11 r13
  0x00f5: PHI (r3v2 java.lang.String) = (r3v1 java.lang.String), (r3v6 java.lang.String) binds: [B:49:0x00f3, B:40:0x00d2] A[DONT_GENERATE, DONT_INLINE]
  0x00f5: PHI (r11v9 java.lang.String) = (r11v8 java.lang.String), (r11v13 java.lang.String) binds: [B:49:0x00f3, B:40:0x00d2] A[DONT_GENERATE, DONT_INLINE]
  0x00f5: PHI (r13v3 android.database.Cursor) = (r13v2 android.database.Cursor), (r13v7 android.database.Cursor) binds: [B:49:0x00f3, B:40:0x00d2] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:59:0x0106  */
    /* JADX WARN: Type inference failed for: r13v0, types: [int] */
    /* JADX WARN: Type inference failed for: r4v0 */
    /* JADX WARN: Type inference failed for: r4v1, types: [android.database.Cursor] */
    /* JADX WARN: Type inference failed for: r4v2 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public java.lang.String[] a(cn.thinkingdata.analytics.f.c.EnumC0012c r11, java.lang.String r12, int r13) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 266
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: cn.thinkingdata.analytics.f.c.a(cn.thinkingdata.analytics.f.c$c, java.lang.String, int):java.lang.String[]");
    }
}
