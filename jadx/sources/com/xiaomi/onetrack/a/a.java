package com.xiaomi.onetrack.a;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.DatabaseUtils;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import com.xiaomi.onetrack.b.m;
import com.xiaomi.onetrack.util.aa;
import com.xiaomi.onetrack.util.q;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes3.dex */
public class a {
    private static final String a = "AdMonitorManager";
    private static final int b = 204800;
    private static final int c = 100;
    private static final int d = 4;
    private static final int e = 300;
    private static final String f = "_id ASC";
    private static final int g = 7;
    private static a h;
    private final C0079a i = new C0079a(com.xiaomi.onetrack.f.a.a());

    public static a a() {
        if (h == null) {
            a(com.xiaomi.onetrack.f.a.a());
        }
        return h;
    }

    public static void a(Context context) {
        if (h == null) {
            synchronized (a.class) {
                if (h == null) {
                    h = new a();
                }
            }
        }
    }

    private a() {
        c();
    }

    public void a(com.xiaomi.onetrack.f.b bVar) {
        try {
            com.xiaomi.onetrack.a.a.a.a(new b(this, bVar));
        } catch (Throwable th) {
            q.a(a, "filterAdMonitor Throwable：" + th.getMessage());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public long a(com.xiaomi.onetrack.a.b.a aVar) {
        synchronized (this.i) {
            try {
                if (!aVar.h()) {
                    q.c(a, "addAdMonitorToDatabase event is inValid, event:" + aVar.a());
                    return -1L;
                }
                SQLiteDatabase writableDatabase = this.i.getWritableDatabase();
                ContentValues contentValues = new ContentValues();
                contentValues.put("appid", aVar.e());
                contentValues.put("package", aVar.f());
                contentValues.put("event_name", aVar.a());
                contentValues.put("timestamp", Long.valueOf(aVar.d()));
                contentValues.put(C0079a.g, aVar.c());
                long jInsert = writableDatabase.insert(C0079a.b, null, contentValues);
                q.a(a, "DB-Thread: AdMonitorManager.addAdMonitorToDatabase , row=" + jInsert);
                if (q.a) {
                    q.a(a, "添加后，ad monitor url 中事件个数为 " + e());
                }
                return jInsert;
            } catch (Throwable th) {
                q.a(a, "addAdMonitorToDatabase Throwable：" + th.getMessage());
                return -1L;
            }
        }
    }

    /* JADX WARN: Not initialized variable reg: 9, insn: 0x00fe: MOVE (r8 I:??[OBJECT, ARRAY]) = (r9 I:??[OBJECT, ARRAY]), block:B:53:0x00fe */
    /* JADX WARN: Removed duplicated region for block: B:43:0x00e5 A[Catch: all -> 0x0105, PHI: r9 r16
  0x00e5: PHI (r9v4 android.database.Cursor) = (r9v3 android.database.Cursor), (r9v5 android.database.Cursor) binds: [B:42:0x00e3, B:48:0x00f8] A[DONT_GENERATE, DONT_INLINE]
  0x00e5: PHI (r16v4 com.xiaomi.onetrack.a.c.a) = (r16v3 com.xiaomi.onetrack.a.c.a), (r16v6 com.xiaomi.onetrack.a.c.a) binds: [B:42:0x00e3, B:48:0x00f8] A[DONT_GENERATE, DONT_INLINE], TRY_ENTER, TRY_LEAVE, TryCatch #3 {, blocks: (B:26:0x00c0, B:27:0x00c3, B:43:0x00e5, B:50:0x00fb, B:55:0x0101, B:56:0x0104), top: B:60:0x0005 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public com.xiaomi.onetrack.a.c.a b() {
        /*
            Method dump skipped, instruction units count: 264
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.onetrack.a.a.b():com.xiaomi.onetrack.a.c.a");
    }

    public int a(ArrayList<Integer> arrayList) {
        synchronized (this.i) {
            if (arrayList != null) {
                if (arrayList.size() != 0) {
                    try {
                        SQLiteDatabase writableDatabase = this.i.getWritableDatabase();
                        StringBuilder sb = new StringBuilder(((Long.toString(arrayList.get(0).intValue()).length() + 1) * arrayList.size()) + 16);
                        sb.append("_id");
                        sb.append(" in (");
                        sb.append(arrayList.get(0));
                        int size = arrayList.size();
                        for (int i = 1; i < size; i++) {
                            sb.append(aa.b);
                            sb.append(arrayList.get(i));
                        }
                        sb.append(")");
                        int iDelete = writableDatabase.delete(C0079a.b, sb.toString(), null);
                        q.a(a, "*** *** deleted ad monitor count " + iDelete);
                        if (q.a) {
                            q.a(a, "after delete ad monitor record remains=" + e());
                        }
                        return iDelete;
                    } catch (Exception e2) {
                        q.b(a, "e=" + e2);
                        return 0;
                    }
                }
            }
            return 0;
        }
    }

    public void b(ArrayList<Integer> arrayList) {
        String str;
        StringBuilder sb;
        synchronized (this.i) {
            if (arrayList != null) {
                try {
                } catch (Throwable th) {
                    q.a(a, "addAdMonitorsRetryCount Throwable:" + th.getMessage());
                }
                if (arrayList.size() > 0) {
                    SQLiteDatabase writableDatabase = null;
                    try {
                        try {
                            writableDatabase = this.i.getWritableDatabase();
                            writableDatabase.beginTransaction();
                            for (Integer num : arrayList) {
                                num.intValue();
                                writableDatabase.execSQL(String.format("update %s set %s = %s + 1 where %s = %s", C0079a.b, C0079a.i, C0079a.i, "_id", num));
                            }
                            writableDatabase.setTransactionSuccessful();
                            if (writableDatabase != null) {
                                try {
                                    writableDatabase.endTransaction();
                                    writableDatabase.close();
                                } catch (Exception e2) {
                                    str = a;
                                    sb = new StringBuilder();
                                    sb.append("addAdMonitorsRetryCount endTransaction error: ");
                                    sb.append(e2.getMessage());
                                    q.b(str, sb.toString());
                                }
                            }
                        } catch (Exception e3) {
                            q.b(a, "addAdMonitorsRetryCount Exception: " + e3.getMessage());
                            if (writableDatabase != null) {
                                try {
                                    writableDatabase.endTransaction();
                                    writableDatabase.close();
                                } catch (Exception e4) {
                                    str = a;
                                    sb = new StringBuilder();
                                    sb.append("addAdMonitorsRetryCount endTransaction error: ");
                                    sb.append(e4.getMessage());
                                    q.b(str, sb.toString());
                                }
                            }
                        }
                    } finally {
                    }
                }
            }
        }
    }

    public void c() {
        com.xiaomi.onetrack.a.a.a.a(new c(this), 1000L);
    }

    public void d() {
        synchronized (this.i) {
            Cursor cursorQuery = null;
            try {
                try {
                    SQLiteDatabase writableDatabase = this.i.getWritableDatabase();
                    String[] strArr = {Long.toString(4L)};
                    cursorQuery = writableDatabase.query(C0079a.b, new String[]{"timestamp"}, "send_count >= ? ", strArr, null, null, f);
                    if (cursorQuery.getCount() != 0) {
                        q.a(a, "*** deleted obsolete ad monitor count=" + writableDatabase.delete(C0079a.b, "send_count >= ? ", strArr));
                    }
                    if (q.a) {
                        q.a(a, "after delete obsolete ad monitor record remains=" + e());
                    }
                } catch (Exception e2) {
                    q.d(a, "remove obsolete ad monitor failed with " + e2);
                    if (cursorQuery != null) {
                    }
                }
            } finally {
                if (cursorQuery != null) {
                    cursorQuery.close();
                }
            }
        }
    }

    public long e() {
        try {
            return DatabaseUtils.queryNumEntries(this.i.getReadableDatabase(), C0079a.b);
        } catch (Exception e2) {
            q.b(a, "getTotalEventsNumberSync failed with " + e2.getMessage());
            return 0L;
        }
    }

    private void f() {
        try {
            this.i.getWritableDatabase().delete(C0079a.b, null, null);
            q.a(a, "delete table monitor");
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    public boolean a(long j, long j2, int i) {
        if (i <= 0) {
            return true;
        }
        if (i < 4) {
            if (Math.abs(j - j2) >= m.a(i - 1)) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: com.xiaomi.onetrack.a.a$a, reason: collision with other inner class name */
    static class C0079a extends SQLiteOpenHelper {
        public static final String a = "onetrack_ad";
        public static final String b = "monitor";
        public static final String c = "_id";
        public static final String d = "appid";
        public static final String e = "package";
        public static final String f = "event_name";
        public static final String g = "url";
        public static final String h = "timestamp";
        public static final String i = "send_count";
        private static final int j = 1;
        private static final String k = "CREATE TABLE monitor (_id INTEGER PRIMARY KEY AUTOINCREMENT,appid TEXT,package TEXT,event_name TEXT,url TEXT,send_count INTEGER DEFAULT 0,timestamp INTEGER)";

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i2, int i3) {
        }

        public C0079a(Context context) {
            super(context, a, (SQLiteDatabase.CursorFactory) null, 1);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
            sQLiteDatabase.execSQL(k);
        }
    }
}
