package com.xiaomi.onetrack.c;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.DatabaseUtils;
import android.database.sqlite.SQLiteBlobTooBigException;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.os.Handler;
import android.os.HandlerThread;
import android.text.TextUtils;
import com.xiaomi.onetrack.c.b;
import com.xiaomi.onetrack.util.aa;
import java.io.Closeable;
import java.io.File;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes3.dex */
public class m {
    public static final int a = 104857600;
    private static final String b = "SystemImpCacheManager";
    private static final String c = "systemimp_cache";
    private static String d = "systemimp_cache_%s";
    private static volatile m e = null;
    private static String f = "system_imp_cache_manager";
    private static final int h = 307200;
    private static final String j = "_id ASC";
    private static final int k = 100;
    private static final int l = 7;
    private Handler g;
    private a i;

    public static m a() {
        if (e == null) {
            b();
        }
        return e;
    }

    public static void b() {
        if (e == null) {
            synchronized (m.class) {
                if (e == null) {
                    e = new m();
                }
            }
        }
    }

    private m() {
        try {
            this.i = new a(com.xiaomi.onetrack.f.a.a());
            HandlerThread handlerThread = new HandlerThread(f);
            handlerThread.start();
            this.g = new Handler(handlerThread.getLooper());
            c();
        } catch (Throwable th) {
            com.xiaomi.onetrack.util.q.b(b, "SystemImpCacheManager init Throwable: " + th.getMessage());
        }
    }

    private static String e() {
        return com.xiaomi.onetrack.f.a.a().getFilesDir().getAbsolutePath() + File.separator + c;
    }

    public void a(String str, String str2, String str3) {
        if (this.g == null || TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            return;
        }
        this.g.post(new n(this, str, str2, str3));
    }

    public void a(String str, String str2, String str3, String str4) {
        if (this.g == null || TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            return;
        }
        this.g.post(new o(this, str, str2, str3, str4));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c(String str, String str2, String str3, String str4) {
        try {
            synchronized (this.i) {
                com.xiaomi.onetrack.util.q.a(b, "addEvent->appId: " + str + ", eventName: " + str2);
                File databasePath = com.xiaomi.onetrack.f.a.a().getDatabasePath(this.i.getDatabaseName());
                if (databasePath != null && databasePath.length() > 104857600) {
                    com.xiaomi.onetrack.util.q.c(b, "DB size is " + databasePath.length() + " bytes, exceed max size!");
                    return;
                }
                SQLiteDatabase writableDatabase = this.i.getWritableDatabase();
                ContentValues contentValues = new ContentValues();
                contentValues.put("appid", str);
                contentValues.put("event_name", str2);
                contentValues.put(a.g, str4);
                contentValues.put("timestamp", Long.valueOf(System.currentTimeMillis()));
                byte[] bArrB = com.xiaomi.onetrack.d.a.b(str3);
                if (bArrB == null) {
                    com.xiaomi.onetrack.util.q.c(b, "encryptedBytes is null");
                    return;
                }
                contentValues.put("data", com.xiaomi.onetrack.d.c.a(bArrB));
                long jInsert = writableDatabase.insert("events", null, contentValues);
                com.xiaomi.onetrack.util.q.a(b, "doSaveCacheData , row=" + jInsert);
                if (jInsert != -1) {
                    if (com.xiaomi.onetrack.util.q.a) {
                        com.xiaomi.onetrack.util.q.a(b, "添加后，DB 中事件个数为 " + d());
                    }
                } else {
                    com.xiaomi.onetrack.util.q.c(b, "doSaveCacheData failed");
                }
            }
        } catch (Exception e2) {
            com.xiaomi.onetrack.util.q.b(b, "doSaveData exception: ", e2);
        }
    }

    /* JADX WARN: Not initialized variable reg: 4, insn: 0x0121: MOVE (r3 I:??[OBJECT, ARRAY]) = (r4 I:??[OBJECT, ARRAY]), block:B:61:0x0121 */
    public b a(String str) {
        Closeable closeable;
        b bVar;
        Cursor cursorQuery;
        Closeable closeable2;
        int columnIndex;
        int columnIndex2;
        int columnIndex3;
        int columnIndex4;
        ArrayList arrayList;
        int length;
        boolean z;
        long j2;
        String string;
        String string2;
        synchronized (this.i) {
            try {
                try {
                    com.xiaomi.onetrack.util.q.a(b, "getCacheEventsDataSync start");
                    cursorQuery = this.i.getReadableDatabase().query("events", new String[]{"_id", "event_name", "data", a.g}, "appid = ? ", new String[]{str}, null, null, j, String.valueOf(100));
                    try {
                        columnIndex = cursorQuery.getColumnIndex("_id");
                        columnIndex2 = cursorQuery.getColumnIndex("event_name");
                        columnIndex3 = cursorQuery.getColumnIndex("data");
                        columnIndex4 = cursorQuery.getColumnIndex(a.g);
                        arrayList = new ArrayList();
                        length = 0;
                    } catch (SQLiteBlobTooBigException e2) {
                        e = e2;
                        bVar = null;
                    } catch (Exception e3) {
                        e = e3;
                        bVar = null;
                    }
                } catch (Throwable th) {
                    th = th;
                    closeable = closeable2;
                    com.xiaomi.onetrack.util.n.a(closeable);
                    throw th;
                }
            } catch (SQLiteBlobTooBigException e4) {
                e = e4;
                bVar = null;
                cursorQuery = null;
            } catch (Exception e5) {
                e = e5;
                bVar = null;
                cursorQuery = null;
            } catch (Throwable th2) {
                th = th2;
                closeable = null;
                com.xiaomi.onetrack.util.n.a(closeable);
                throw th;
            }
            while (true) {
                if (!cursorQuery.moveToNext()) {
                    bVar = null;
                    break;
                }
                try {
                    j2 = cursorQuery.getLong(columnIndex);
                    string = cursorQuery.getString(columnIndex2);
                    string2 = cursorQuery.getString(columnIndex3);
                    bVar = null;
                } catch (Throwable th3) {
                    th = th3;
                    bVar = null;
                }
                try {
                    String string3 = cursorQuery.getString(columnIndex4);
                    String strA = string2 != null ? com.xiaomi.onetrack.d.a.a(com.xiaomi.onetrack.d.c.a(string2)) : null;
                    if (!TextUtils.isEmpty(strA)) {
                        b.a aVar = new b.a();
                        aVar.a = j2;
                        aVar.b = string;
                        aVar.c = strA;
                        aVar.d = string3;
                        arrayList.add(aVar);
                        length += strA.length();
                        if (length >= h) {
                            com.xiaomi.onetrack.util.q.a(b, "reached max len: " + length);
                            break;
                        }
                        continue;
                        e = e;
                        com.xiaomi.onetrack.util.q.b(b, "blob too big ***", e);
                        f();
                        com.xiaomi.onetrack.util.n.a(cursorQuery);
                        return bVar;
                    }
                    continue;
                } catch (Throwable th4) {
                    th = th4;
                    try {
                        com.xiaomi.onetrack.util.q.b(b, "Finally *** error ***", th);
                    } catch (SQLiteBlobTooBigException e6) {
                        e = e6;
                    } catch (Exception e7) {
                        e = e7;
                        com.xiaomi.onetrack.util.q.b(b, "getEventsDataSync error", e);
                        com.xiaomi.onetrack.util.n.a(cursorQuery);
                        return bVar;
                    }
                }
            }
            if (arrayList.size() > 0) {
                if (!cursorQuery.isAfterLast()) {
                    z = false;
                } else if (arrayList.size() == 100) {
                    com.xiaomi.onetrack.util.q.a(b, "reach max number per one query ");
                    z = false;
                } else {
                    com.xiaomi.onetrack.util.q.a(b, "cursor isAfterLast");
                    z = true;
                }
                b bVar2 = new b(arrayList, z);
                com.xiaomi.onetrack.util.n.a(cursorQuery);
                return bVar2;
            }
            com.xiaomi.onetrack.util.n.a(cursorQuery);
            return bVar;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:16:0x0070, code lost:
    
        r0[r4].delete();
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public synchronized void b(java.lang.String r6) {
        /*
            r5 = this;
            java.lang.String r0 = "removeObsoleteFile->dirFile: "
            java.lang.String r1 = "removeObsoleteFile->appId: "
            monitor-enter(r5)
            java.lang.String r2 = "SystemImpCacheManager"
            java.lang.StringBuilder r3 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            r3.<init>(r1)     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            r3.append(r6)     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            java.lang.String r1 = r3.toString()     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            com.xiaomi.onetrack.util.q.a(r2, r1)     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            java.io.File r1 = new java.io.File     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            java.lang.String r2 = e()     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            r1.<init>(r2)     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            boolean r2 = r1.exists()     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            if (r2 == 0) goto L79
            boolean r2 = r1.isDirectory()     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            if (r2 != 0) goto L2c
            goto L79
        L2c:
            java.lang.String r2 = com.xiaomi.onetrack.c.m.d     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            r3 = 1
            java.lang.Object[] r3 = new java.lang.Object[r3]     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            r4 = 0
            r3[r4] = r6     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            java.lang.String r6 = java.lang.String.format(r2, r3)     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            java.lang.String r2 = "SystemImpCacheManager"
            java.lang.StringBuilder r3 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            r3.<init>(r0)     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            java.lang.String r0 = r1.getAbsolutePath()     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            r3.append(r0)     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            java.lang.String r0 = ", fileName: "
            r3.append(r0)     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            r3.append(r6)     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            java.lang.String r0 = r3.toString()     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            com.xiaomi.onetrack.util.q.a(r2, r0)     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            java.io.File[] r0 = r1.listFiles()     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
        L59:
            int r1 = r0.length     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            if (r4 >= r1) goto L98
            r1 = r0[r4]     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            boolean r1 = r1.isFile()     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            if (r1 == 0) goto L76
            r1 = r0[r4]     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            java.lang.String r1 = r1.getName()     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            boolean r1 = r1.equalsIgnoreCase(r6)     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            if (r1 == 0) goto L76
            r6 = r0[r4]     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            r6.delete()     // Catch: java.lang.Throwable -> L7b java.lang.Exception -> L7d
            goto L98
        L76:
            int r4 = r4 + 1
            goto L59
        L79:
            monitor-exit(r5)
            return
        L7b:
            r6 = move-exception
            goto L9a
        L7d:
            r6 = move-exception
            java.lang.String r0 = "SystemImpCacheManager"
            java.lang.StringBuilder r1 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L7b
            r1.<init>()     // Catch: java.lang.Throwable -> L7b
            java.lang.String r2 = "systemimp removeObsoleteEvent error: "
            r1.append(r2)     // Catch: java.lang.Throwable -> L7b
            java.lang.String r6 = r6.toString()     // Catch: java.lang.Throwable -> L7b
            r1.append(r6)     // Catch: java.lang.Throwable -> L7b
            java.lang.String r6 = r1.toString()     // Catch: java.lang.Throwable -> L7b
            com.xiaomi.onetrack.util.q.b(r0, r6)     // Catch: java.lang.Throwable -> L7b
        L98:
            monitor-exit(r5)
            return
        L9a:
            monitor-exit(r5)     // Catch: java.lang.Throwable -> L7b
            throw r6
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.onetrack.c.m.b(java.lang.String):void");
    }

    public void c(String str) {
        if (this.g == null || TextUtils.isEmpty(str)) {
            com.xiaomi.onetrack.util.q.a(b, "trackPubSubSystemImpCache has id is null");
        } else {
            this.g.post(new p(this, str));
        }
    }

    public void b(String str, String str2, String str3, String str4) {
        if (this.g == null || TextUtils.isEmpty(str) || TextUtils.isEmpty(str2) || TextUtils.isEmpty(str3) || TextUtils.isEmpty(str4)) {
            com.xiaomi.onetrack.util.q.a(b, "trackPubSubSystemImpCache has id is null");
        } else {
            this.g.post(new q(this, str, str2, str3, str4));
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:38:0x00e9, code lost:
    
        com.xiaomi.onetrack.util.q.a(com.xiaomi.onetrack.c.m.b, "满足条件的记录为空，即将返回, appId=" + r18);
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public synchronized void a(java.lang.String r15, java.lang.String r16, java.lang.String r17, java.lang.String r18, boolean r19) {
        /*
            Method dump skipped, instruction units count: 291
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.onetrack.c.m.a(java.lang.String, java.lang.String, java.lang.String, java.lang.String, boolean):void");
    }

    public int a(ArrayList<Long> arrayList) {
        synchronized (this.i) {
            if (arrayList != null) {
                if (arrayList.size() != 0) {
                    try {
                        SQLiteDatabase writableDatabase = this.i.getWritableDatabase();
                        StringBuilder sb = new StringBuilder(((Long.toString(arrayList.get(0).longValue()).length() + 1) * arrayList.size()) + 16);
                        sb.append("_id");
                        sb.append(" in (");
                        sb.append(arrayList.get(0));
                        int size = arrayList.size();
                        for (int i = 1; i < size; i++) {
                            sb.append(aa.b);
                            sb.append(arrayList.get(i));
                        }
                        sb.append(")");
                        int iDelete = writableDatabase.delete("events", sb.toString(), null);
                        com.xiaomi.onetrack.util.q.a(b, "*** *** deleted events count " + iDelete);
                        com.xiaomi.onetrack.util.q.a(b, "after delete DB record remains=" + d());
                        return iDelete;
                    } catch (Exception e2) {
                        com.xiaomi.onetrack.util.q.b(b, "deleteEventsSync error, e: ", e2);
                        return 0;
                    }
                }
            }
            return 0;
        }
    }

    public void c() {
        this.g.post(new r(this));
    }

    public long d() {
        try {
            return DatabaseUtils.queryNumEntries(this.i.getReadableDatabase(), "events");
        } catch (Exception e2) {
            com.xiaomi.onetrack.util.q.b(b, "getTotalCacheEventsNumberSync failed with " + e2.getMessage());
            return 0L;
        }
    }

    private void f() {
        try {
            this.i.getWritableDatabase().delete("events", null, null);
            com.xiaomi.onetrack.util.q.a(b, "delete table events");
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class a extends SQLiteOpenHelper {
        public static final String a = "onetrack_cache";
        public static final String b = "events";
        public static final String c = "_id";
        public static final String d = "appid";
        public static final String e = "event_name";
        public static final String f = "data";
        public static final String g = "attribute";
        public static final String h = "timestamp";
        private static final int i = 1;
        private static final String j = "CREATE TABLE events (_id INTEGER PRIMARY KEY AUTOINCREMENT,appid TEXT,event_name TEXT,data TEXT,attribute TEXT,timestamp INTEGER)";

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i2, int i3) {
        }

        public a(Context context) {
            super(context, a, (SQLiteDatabase.CursorFactory) null, 1);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
            sQLiteDatabase.execSQL(j);
        }
    }
}
