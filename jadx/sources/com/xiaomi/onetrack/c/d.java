package com.xiaomi.onetrack.c;

import android.content.BroadcastReceiver;
import android.content.ContentValues;
import android.content.Context;
import android.content.IntentFilter;
import android.database.DatabaseUtils;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import com.xiaomi.onetrack.api.am;
import com.xiaomi.onetrack.util.aa;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes3.dex */
public class d {
    private static final String a = "EventManager";
    private static final boolean b = false;
    private static final int c = 204800;
    private static final int d = 512000;
    private static final int e = 307200;
    private static final int f = 300;
    private static final int g = 300;
    private static final String h = "priority ASC, _id ASC";
    private static final int i = 7;
    private static d j = null;
    private static final int l = 5242880;
    private static BroadcastReceiver m = new e();
    private a k;

    public static d a() {
        if (j == null) {
            a(com.xiaomi.onetrack.f.a.b());
        }
        return j;
    }

    public static void a(Context context) {
        if (j == null) {
            synchronized (d.class) {
                if (j == null) {
                    j = new d();
                }
            }
        }
    }

    private d() {
        Context contextA = com.xiaomi.onetrack.f.a.a();
        this.k = new a(contextA);
        c();
        b(contextA);
    }

    private static void b(Context context) {
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.intent.action.SCREEN_ON");
        intentFilter.addAction("android.intent.action.SCREEN_OFF");
        context.registerReceiver(m, intentFilter);
    }

    public synchronized void a(com.xiaomi.onetrack.f.b bVar, boolean z) {
        c.a(new g(this, bVar, z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean b(com.xiaomi.onetrack.f.b bVar, boolean z) throws Throwable {
        boolean z2;
        boolean z3 = false;
        try {
        } catch (Exception e2) {
            com.xiaomi.onetrack.util.q.b(a, "EventManager.addEventToDatabase exception: ", e2);
            z2 = z3;
        }
        synchronized (this.k) {
            try {
                if (!bVar.i()) {
                    com.xiaomi.onetrack.util.q.c(a, "addEventToDatabase event is inValid, event:" + bVar.e());
                    return false;
                }
                SQLiteDatabase writableDatabase = this.k.getWritableDatabase();
                ContentValues contentValues = new ContentValues();
                contentValues.put("appid", bVar.c());
                contentValues.put("package", bVar.d());
                contentValues.put("event_name", bVar.e());
                contentValues.put(a.g, Integer.valueOf(bVar.f()));
                contentValues.put("timestamp", Long.valueOf(System.currentTimeMillis()));
                byte[] bArrB = com.xiaomi.onetrack.d.a.b(bVar.g().toString());
                if (z || "onetrack_bug_report".equals(bVar.e())) {
                    if (bArrB.length > d) {
                        com.xiaomi.onetrack.util.q.b(a, "ad or bug Too large data, discard ***");
                        com.xiaomi.onetrack.h.d.b.a(bVar.c(), bVar.e(), com.xiaomi.onetrack.h.d.a.i, com.xiaomi.onetrack.h.d.a.o, 1);
                        a(bVar, com.xiaomi.onetrack.h.d.a.i, com.xiaomi.onetrack.h.d.a.o);
                        return false;
                    }
                } else if (bArrB.length > c) {
                    com.xiaomi.onetrack.util.q.b(a, "Too large data, discard ***");
                    com.xiaomi.onetrack.h.d.b.a(bVar.c(), bVar.e(), com.xiaomi.onetrack.h.d.a.i, com.xiaomi.onetrack.h.d.a.o, 1);
                    a(bVar, com.xiaomi.onetrack.h.d.a.i, com.xiaomi.onetrack.h.d.a.o);
                    return false;
                }
                contentValues.put("data", bArrB);
                long jInsert = writableDatabase.insert("events", null, contentValues);
                com.xiaomi.onetrack.util.q.a(a, "DB-Thread: EventManager.addEventToDatabase , row=" + jInsert);
                z2 = jInsert != -1;
                if (z2) {
                    try {
                        if (com.xiaomi.onetrack.util.q.a) {
                            com.xiaomi.onetrack.util.q.a(a, "添加后，DB 中事件个数为 " + d());
                        }
                        com.xiaomi.onetrack.b.m.a(false);
                    } catch (Throwable th) {
                        z3 = z2;
                        th = th;
                        throw th;
                    }
                }
                if (z2) {
                    com.xiaomi.onetrack.h.d.b.a(bVar.c(), bVar.e(), com.xiaomi.onetrack.h.d.a.i, com.xiaomi.onetrack.h.d.a.l, 1);
                } else {
                    com.xiaomi.onetrack.h.d.b.a(bVar.c(), bVar.e(), com.xiaomi.onetrack.h.d.a.i, com.xiaomi.onetrack.h.d.a.p, 1);
                    a(bVar, com.xiaomi.onetrack.h.d.a.i, com.xiaomi.onetrack.h.d.a.p);
                }
                return z2;
            } catch (Throwable th2) {
                th = th2;
            }
        }
    }

    public boolean a(t tVar) {
        synchronized (this.k) {
            SQLiteDatabase sQLiteDatabase = null;
            try {
                if (tVar != null) {
                    try {
                        if (tVar.a != null && tVar.a.size() != 0) {
                            SQLiteDatabase writableDatabase = this.k.getWritableDatabase();
                            try {
                                writableDatabase.beginTransaction();
                                for (s sVar : tVar.a) {
                                    ContentValues contentValues = new ContentValues();
                                    contentValues.put("appid", sVar.b());
                                    contentValues.put("package", sVar.c());
                                    contentValues.put("event_name", sVar.j());
                                    contentValues.put(a.g, Integer.valueOf(sVar.g()));
                                    contentValues.put("timestamp", Long.valueOf(sVar.i()));
                                    contentValues.put("data", sVar.f());
                                    com.xiaomi.onetrack.util.q.a(a, "DB-Thread: EventManager.addTransformDataToDB , row=" + writableDatabase.insert("events", null, contentValues));
                                }
                                com.xiaomi.onetrack.b.m.a(false);
                                writableDatabase.setTransactionSuccessful();
                                if (writableDatabase != null) {
                                    try {
                                        writableDatabase.endTransaction();
                                    } catch (Exception e2) {
                                        com.xiaomi.onetrack.util.q.b(a, "addTransformDataToDB Exception while endTransaction:" + e2);
                                    }
                                }
                                return true;
                            } catch (Exception e3) {
                                e = e3;
                                sQLiteDatabase = writableDatabase;
                                com.xiaomi.onetrack.util.q.a(a, "DB-Thread: addTransformDataToDB , exception:" + e.getMessage());
                                if (sQLiteDatabase != null) {
                                    try {
                                        sQLiteDatabase.endTransaction();
                                    } catch (Exception e4) {
                                        com.xiaomi.onetrack.util.q.b(a, "addTransformDataToDB Exception while endTransaction:" + e4);
                                    }
                                }
                                return false;
                            } catch (Throwable th) {
                                th = th;
                                sQLiteDatabase = writableDatabase;
                                if (sQLiteDatabase != null) {
                                    try {
                                        sQLiteDatabase.endTransaction();
                                    } catch (Exception e5) {
                                        com.xiaomi.onetrack.util.q.b(a, "addTransformDataToDB Exception while endTransaction:" + e5);
                                    }
                                }
                                throw th;
                            }
                        }
                    } catch (Exception e6) {
                        e = e6;
                    }
                }
                com.xiaomi.onetrack.util.q.a(a, "TransformEvent记录为空，即将返回");
                return false;
            } catch (Throwable th2) {
                th = th2;
            }
        }
    }

    /* JADX WARN: Not initialized variable reg: 5, insn: 0x01c1: MOVE (r3 I:??[OBJECT, ARRAY]) = (r5 I:??[OBJECT, ARRAY]), block:B:87:0x01c1 */
    /* JADX WARN: Removed duplicated region for block: B:61:0x0186  */
    /* JADX WARN: Removed duplicated region for block: B:79:0x01ab A[PHI: r5 r22
  0x01ab: PHI (r5v5 android.database.Cursor) = (r5v3 android.database.Cursor), (r5v4 android.database.Cursor), (r5v7 android.database.Cursor) binds: [B:83:0x01bc, B:78:0x01a9, B:63:0x018a] A[DONT_GENERATE, DONT_INLINE]
  0x01ab: PHI (r22v5 com.xiaomi.onetrack.c.i) = (r22v3 com.xiaomi.onetrack.c.i), (r22v4 com.xiaomi.onetrack.c.i), (r22v10 com.xiaomi.onetrack.c.i) binds: [B:83:0x01bc, B:78:0x01a9, B:63:0x018a] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:89:0x01c4  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public com.xiaomi.onetrack.c.i a(int r26) {
        /*
            Method dump skipped, instruction units count: 456
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.onetrack.c.d.a(int):com.xiaomi.onetrack.c.i");
    }

    /* JADX WARN: Not initialized variable reg: 4, insn: 0x0122: MOVE (r2 I:??[OBJECT, ARRAY]) = (r4 I:??[OBJECT, ARRAY]), block:B:59:0x0122 */
    /* JADX WARN: Removed duplicated region for block: B:75:0x0125 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public com.xiaomi.onetrack.c.t b() throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 297
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.onetrack.c.d.b():com.xiaomi.onetrack.c.t");
    }

    public int a(ArrayList<Long> arrayList) {
        synchronized (this.k) {
            if (arrayList != null) {
                if (arrayList.size() != 0) {
                    try {
                        SQLiteDatabase writableDatabase = this.k.getWritableDatabase();
                        boolean z = true;
                        StringBuilder sb = new StringBuilder(((Long.toString(arrayList.get(0).longValue()).length() + 1) * arrayList.size()) + 16);
                        sb.append("_id");
                        sb.append(" in (");
                        sb.append(arrayList.get(0));
                        int size = arrayList.size();
                        for (int i2 = 1; i2 < size; i2++) {
                            sb.append(aa.b);
                            sb.append(arrayList.get(i2));
                        }
                        sb.append(")");
                        int iDelete = writableDatabase.delete("events", sb.toString(), null);
                        com.xiaomi.onetrack.util.q.a(a, "deleted events count " + iDelete);
                        long jD = a().d();
                        if (jD != 0) {
                            z = false;
                        }
                        com.xiaomi.onetrack.b.m.a(z);
                        com.xiaomi.onetrack.util.q.a(a, "after delete DB record remains=" + jD);
                        return iDelete;
                    } catch (Exception e2) {
                        com.xiaomi.onetrack.util.q.b(a, "e=" + e2);
                        return 0;
                    }
                }
            }
            return 0;
        }
    }

    public void c() {
        c.a(new h(this), 1000L);
    }

    public long d() {
        try {
            return DatabaseUtils.queryNumEntries(this.k.getReadableDatabase(), "events");
        } catch (Exception e2) {
            com.xiaomi.onetrack.util.q.b(a, "getTotalEventsNumberSync failed with " + e2.getMessage());
            return 0L;
        }
    }

    private void e() {
        try {
            this.k.getWritableDatabase().delete("events", null, null);
            com.xiaomi.onetrack.util.q.a(a, "delete table events");
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    private void a(com.xiaomi.onetrack.f.b bVar, String str, String str2) {
        if (!com.xiaomi.onetrack.h.a.a.a().b(bVar.c(), bVar.e())) {
            com.xiaomi.onetrack.util.q.a(a, "trackFailedEvent, should not record");
            return;
        }
        try {
            a(am.a(bVar, str, str2), false);
            com.xiaomi.onetrack.h.a.a.a().c(bVar.c(), bVar.e());
        } catch (Exception e2) {
            com.xiaomi.onetrack.util.q.b(a, "trackFailedEvent error", e2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class a extends SQLiteOpenHelper {
        public static final String a = "onetrack";
        public static final String b = "events";
        public static final String c = "_id";
        public static final String d = "appid";
        public static final String e = "package";
        public static final String f = "event_name";
        public static final String g = "priority";
        public static final String h = "data";
        public static final String i = "timestamp";
        private static final int j = 1;
        private static final String k = "CREATE TABLE events (_id INTEGER PRIMARY KEY AUTOINCREMENT,appid TEXT,package TEXT,event_name TEXT,priority INTEGER,data BLOB,timestamp INTEGER)";

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i2, int i3) {
        }

        public a(Context context) {
            super(context, a, (SQLiteDatabase.CursorFactory) null, 1);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
            sQLiteDatabase.execSQL(k);
        }
    }
}
