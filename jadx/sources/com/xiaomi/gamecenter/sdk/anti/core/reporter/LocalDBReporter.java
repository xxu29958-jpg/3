package com.xiaomi.gamecenter.sdk.anti.core.reporter;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import com.xiaomi.gamecenter.sdk.anti.MiAntiSDK;
import com.xiaomi.gamecenter.sdk.anti.bean.DeviceInfo;
import com.xiaomi.gamecenter.sdk.anti.bean.UserInfo;
import com.xiaomi.gamecenter.sdk.anti.core.d;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import cz.msebera.android.httpclient.HttpStatus;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class LocalDBReporter {
    private static final String a = "antiInfo";
    private static final String b = "id";
    private static final String c = "fuid";
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static final String d = "openId";
    private static final String e = "openSession";
    private static final String f = "unionId";
    private static final String g = "packageName";
    private static final String h = "time";
    private static final String i = "nano_time";
    private static final String j = "uTime";
    private static final String k = "start_time";
    private static final String l = "id=?";
    private static final String m = "id=?";
    private static final LocalDBReporter o = new LocalDBReporter();
    private SimpleDateFormat n = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

    public class DBRecord extends ReportResult {
        long a;

        private DBRecord() {
        }
    }

    public class a extends SQLiteOpenHelper {
        static final String a = "mi_anti.db";
        static final int b = 1;
        public static ChangeQuickRedirect changeQuickRedirect;

        a(Context context) {
            super(context, a, (SQLiteDatabase.CursorFactory) null, 1);
        }

        Cursor a(SQLiteDatabase sQLiteDatabase, DeviceInfo deviceInfo, String str) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{sQLiteDatabase, deviceInfo, str}, this, changeQuickRedirect, false, 510, new Class[]{SQLiteDatabase.class, DeviceInfo.class, String.class}, Cursor.class);
            if (patchProxyResultProxy.isSupported) {
                return (Cursor) patchProxyResultProxy.result;
            }
            return sQLiteDatabase.query(LocalDBReporter.a, new String[]{LocalDBReporter.i, LocalDBReporter.h, LocalDBReporter.j}, "id=?", new String[]{str + "|" + deviceInfo.d()}, null, null, null);
        }

        Cursor a(SQLiteDatabase sQLiteDatabase, UserInfo userInfo, DeviceInfo deviceInfo, String str) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{sQLiteDatabase, userInfo, deviceInfo, str}, this, changeQuickRedirect, false, 508, new Class[]{SQLiteDatabase.class, UserInfo.class, DeviceInfo.class, String.class}, Cursor.class);
            if (patchProxyResultProxy.isSupported) {
                return (Cursor) patchProxyResultProxy.result;
            }
            if (userInfo != null) {
                return sQLiteDatabase.query(LocalDBReporter.a, new String[]{LocalDBReporter.i, LocalDBReporter.h, LocalDBReporter.j, LocalDBReporter.k}, "id=?", new String[]{str + "|" + userInfo.b()}, null, null, null);
            }
            if (deviceInfo == null) {
                return null;
            }
            return sQLiteDatabase.query(LocalDBReporter.a, new String[]{LocalDBReporter.i, LocalDBReporter.h, LocalDBReporter.j, LocalDBReporter.k}, "id=?", new String[]{str + "|" + deviceInfo.d()}, null, null, null);
        }

        Cursor a(SQLiteDatabase sQLiteDatabase, UserInfo userInfo, String str) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{sQLiteDatabase, userInfo, str}, this, changeQuickRedirect, false, 509, new Class[]{SQLiteDatabase.class, UserInfo.class, String.class}, Cursor.class);
            if (patchProxyResultProxy.isSupported) {
                return (Cursor) patchProxyResultProxy.result;
            }
            return sQLiteDatabase.query(LocalDBReporter.a, new String[]{LocalDBReporter.e, LocalDBReporter.i, LocalDBReporter.h, LocalDBReporter.j}, "id=?", new String[]{str + "|" + userInfo.b()}, null, null, null);
        }

        void a(SQLiteDatabase sQLiteDatabase, UserInfo userInfo, DeviceInfo deviceInfo, String str, long j, long j2, long j3, long j4) {
            String str2;
            String strD;
            Object[] objArr = {sQLiteDatabase, userInfo, deviceInfo, str, new Long(j), new Long(j2), new Long(j3), new Long(j4)};
            ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
            Class cls = Long.TYPE;
            if (PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 512, new Class[]{SQLiteDatabase.class, UserInfo.class, DeviceInfo.class, String.class, cls, cls, cls, cls}, Void.TYPE).isSupported) {
                return;
            }
            ContentValues contentValues = new ContentValues();
            contentValues.put(LocalDBReporter.i, Long.valueOf(j2));
            contentValues.put(LocalDBReporter.h, Long.valueOf(j));
            contentValues.put(LocalDBReporter.j, Long.valueOf(j3));
            contentValues.put(LocalDBReporter.k, Long.valueOf(j4));
            if (userInfo == null) {
                if (deviceInfo != null) {
                    contentValues.put(LocalDBReporter.b, str + "|" + deviceInfo.d());
                    str2 = LocalDBReporter.f;
                    strD = deviceInfo.d();
                }
                contentValues.put(LocalDBReporter.g, str);
                sQLiteDatabase.insertWithOnConflict(LocalDBReporter.a, null, contentValues, 5);
            }
            contentValues.put(LocalDBReporter.b, str + "|" + userInfo.b());
            contentValues.put("fuid", userInfo.a());
            contentValues.put(LocalDBReporter.d, userInfo.b());
            str2 = LocalDBReporter.e;
            strD = userInfo.c();
            contentValues.put(str2, strD);
            contentValues.put(LocalDBReporter.g, str);
            sQLiteDatabase.insertWithOnConflict(LocalDBReporter.a, null, contentValues, 5);
        }

        void b(SQLiteDatabase sQLiteDatabase, UserInfo userInfo, DeviceInfo deviceInfo, String str) {
            if (PatchProxy.proxy(new Object[]{sQLiteDatabase, userInfo, deviceInfo, str}, this, changeQuickRedirect, false, 511, new Class[]{SQLiteDatabase.class, UserInfo.class, DeviceInfo.class, String.class}, Void.TYPE).isSupported) {
                return;
            }
            if (userInfo != null) {
                sQLiteDatabase.delete(LocalDBReporter.a, "id=?", new String[]{str + "|" + userInfo.b()});
                return;
            }
            if (deviceInfo != null) {
                sQLiteDatabase.delete(LocalDBReporter.a, "id=?", new String[]{str + "|" + deviceInfo.d()});
            }
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
            if (PatchProxy.proxy(new Object[]{sQLiteDatabase}, this, changeQuickRedirect, false, HttpStatus.SC_INSUFFICIENT_STORAGE, new Class[]{SQLiteDatabase.class}, Void.TYPE).isSupported) {
                return;
            }
            String str = String.format(Locale.getDefault(), "CREATE TABLE IF NOT EXISTS %s (%s TEXT primary key, %s varchar(64),%s varchar(64), %s varchar(64), %s varchar(64), %s TEXT, %s LONG, %s LONG, %s LONG, %s LONG)", LocalDBReporter.a, LocalDBReporter.b, "fuid", LocalDBReporter.d, LocalDBReporter.e, LocalDBReporter.f, LocalDBReporter.g, LocalDBReporter.i, LocalDBReporter.h, LocalDBReporter.j, LocalDBReporter.k);
            Logger.d(MiAntiSDK.a, str);
            sQLiteDatabase.execSQL(str);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
        }
    }

    private LocalDBReporter() {
    }

    private long a(ReportResult reportResult, long j2, long j3) {
        Object[] objArr = {reportResult, new Long(j2), new Long(j3)};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Long.TYPE;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, HttpStatus.SC_GATEWAY_TIMEOUT, new Class[]{ReportResult.class, cls, cls}, Long.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Long) patchProxyResultProxy.result).longValue();
        }
        Logger.d(MiAntiSDK.a, "last record   : " + this.n.format(new Date(reportResult.d())));
        Logger.d(MiAntiSDK.a, "now time      : " + this.n.format(new Date(j2)));
        Logger.d(MiAntiSDK.a, "last nanoTime      : " + reportResult.e());
        Logger.d(MiAntiSDK.a, "now nanoTime      : " + j3);
        long jD = j2 - ((j2 - reportResult.d()) - (j3 - reportResult.e()));
        Logger.d(MiAntiSDK.a, "fixed now time: " + this.n.format(new Date(jD)));
        return jD;
    }

    /* JADX WARN: Removed duplicated region for block: B:34:0x0136  */
    /* JADX WARN: Removed duplicated region for block: B:36:0x013a  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x00aa A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private com.xiaomi.gamecenter.sdk.anti.core.reporter.LocalDBReporter.DBRecord a(android.database.sqlite.SQLiteDatabase r20, com.xiaomi.gamecenter.sdk.anti.bean.UserInfo r21, com.xiaomi.gamecenter.sdk.anti.bean.DeviceInfo r22, java.lang.String r23) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 318
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.anti.core.reporter.LocalDBReporter.a(android.database.sqlite.SQLiteDatabase, com.xiaomi.gamecenter.sdk.anti.bean.UserInfo, com.xiaomi.gamecenter.sdk.anti.bean.DeviceInfo, java.lang.String):com.xiaomi.gamecenter.sdk.anti.core.reporter.LocalDBReporter$DBRecord");
    }

    public static LocalDBReporter a() {
        return o;
    }

    /* JADX WARN: Removed duplicated region for block: B:67:0x0223 A[Catch: all -> 0x029a, TryCatch #2 {all -> 0x029a, blocks: (B:24:0x00a7, B:30:0x00bb, B:33:0x00c9, B:35:0x00cf, B:36:0x00dd, B:37:0x00de, B:38:0x0156, B:65:0x01f5, B:67:0x0223, B:68:0x0227, B:76:0x0240, B:69:0x022b, B:74:0x0236, B:75:0x023b, B:52:0x01a1, B:54:0x01a8, B:56:0x01b2, B:63:0x01d8, B:64:0x01de), top: B:109:0x00a7 }] */
    /* JADX WARN: Removed duplicated region for block: B:69:0x022b A[Catch: all -> 0x029a, TryCatch #2 {all -> 0x029a, blocks: (B:24:0x00a7, B:30:0x00bb, B:33:0x00c9, B:35:0x00cf, B:36:0x00dd, B:37:0x00de, B:38:0x0156, B:65:0x01f5, B:67:0x0223, B:68:0x0227, B:76:0x0240, B:69:0x022b, B:74:0x0236, B:75:0x023b, B:52:0x01a1, B:54:0x01a8, B:56:0x01b2, B:63:0x01d8, B:64:0x01de), top: B:109:0x00a7 }] */
    /* JADX WARN: Removed duplicated region for block: B:74:0x0236 A[Catch: all -> 0x029a, TryCatch #2 {all -> 0x029a, blocks: (B:24:0x00a7, B:30:0x00bb, B:33:0x00c9, B:35:0x00cf, B:36:0x00dd, B:37:0x00de, B:38:0x0156, B:65:0x01f5, B:67:0x0223, B:68:0x0227, B:76:0x0240, B:69:0x022b, B:74:0x0236, B:75:0x023b, B:52:0x01a1, B:54:0x01a8, B:56:0x01b2, B:63:0x01d8, B:64:0x01de), top: B:109:0x00a7 }] */
    /* JADX WARN: Removed duplicated region for block: B:75:0x023b A[Catch: all -> 0x029a, TryCatch #2 {all -> 0x029a, blocks: (B:24:0x00a7, B:30:0x00bb, B:33:0x00c9, B:35:0x00cf, B:36:0x00dd, B:37:0x00de, B:38:0x0156, B:65:0x01f5, B:67:0x0223, B:68:0x0227, B:76:0x0240, B:69:0x022b, B:74:0x0236, B:75:0x023b, B:52:0x01a1, B:54:0x01a8, B:56:0x01b2, B:63:0x01d8, B:64:0x01de), top: B:109:0x00a7 }] */
    /* JADX WARN: Removed duplicated region for block: B:79:0x0248  */
    /* JADX WARN: Removed duplicated region for block: B:81:0x0257  */
    /* JADX WARN: Removed duplicated region for block: B:84:0x026c A[Catch: all -> 0x0298, TryCatch #1 {all -> 0x0298, blocks: (B:80:0x0251, B:82:0x025c, B:84:0x026c, B:85:0x0271), top: B:107:0x0251 }] */
    /* JADX WARN: Removed duplicated region for block: B:87:0x0277 A[Catch: all -> 0x02ab, TRY_ENTER, TryCatch #4 {all -> 0x02ab, blocks: (B:7:0x004d, B:9:0x0055, B:12:0x005b, B:16:0x007a, B:18:0x007f, B:20:0x0098, B:87:0x0277, B:88:0x027a, B:96:0x029f, B:97:0x02a2, B:98:0x02a5, B:17:0x007d, B:101:0x02a9), top: B:111:0x0012 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public synchronized com.xiaomi.gamecenter.sdk.anti.core.reporter.ReportResult a(android.content.Context r33, com.xiaomi.gamecenter.sdk.anti.core.reporter.ReportResult r34, com.xiaomi.gamecenter.sdk.anti.bean.UserInfo r35, com.xiaomi.gamecenter.sdk.anti.bean.DeviceInfo r36, java.lang.String r37) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 685
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.anti.core.reporter.LocalDBReporter.a(android.content.Context, com.xiaomi.gamecenter.sdk.anti.core.reporter.ReportResult, com.xiaomi.gamecenter.sdk.anti.bean.UserInfo, com.xiaomi.gamecenter.sdk.anti.bean.DeviceInfo, java.lang.String):com.xiaomi.gamecenter.sdk.anti.core.reporter.ReportResult");
    }

    void a(Context context, UserInfo userInfo, DeviceInfo deviceInfo, String str) {
        if (PatchProxy.proxy(new Object[]{context, userInfo, deviceInfo, str}, this, changeQuickRedirect, false, HttpStatus.SC_HTTP_VERSION_NOT_SUPPORTED, new Class[]{Context.class, UserInfo.class, DeviceInfo.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        a aVar = new a(context);
        SQLiteDatabase readableDatabase = aVar.getReadableDatabase();
        try {
            aVar.b(readableDatabase, userInfo, deviceInfo, str);
            if (readableDatabase != null) {
                readableDatabase.close();
            }
            aVar.close();
        } catch (Throwable th) {
            if (readableDatabase != null) {
                readableDatabase.close();
            }
            aVar.close();
            throw th;
        }
    }

    boolean a(long j2, long j3) {
        Object[] objArr = {new Long(j2), new Long(j3)};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Long.TYPE;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, HttpStatus.SC_SERVICE_UNAVAILABLE, new Class[]{cls, cls}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(j2);
        Calendar calendar2 = Calendar.getInstance();
        calendar2.setTimeInMillis(j3);
        return a(calendar, calendar2);
    }

    boolean a(Calendar calendar, Calendar calendar2) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{calendar, calendar2}, this, changeQuickRedirect, false, HttpStatus.SC_BAD_GATEWAY, new Class[]{Calendar.class, Calendar.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : calendar.get(1) == calendar2.get(1) && calendar.get(2) == calendar2.get(2) && calendar.get(5) == calendar2.get(5);
    }

    /* JADX WARN: Finally extract failed */
    long[] a(Context context, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context, str}, this, changeQuickRedirect, false, 506, new Class[]{Context.class, String.class}, long[].class);
        if (patchProxyResultProxy.isSupported) {
            return (long[]) patchProxyResultProxy.result;
        }
        a aVar = new a(context);
        SQLiteDatabase readableDatabase = aVar.getReadableDatabase();
        Cursor cursorA = null;
        try {
            cursorA = aVar.a(readableDatabase, d.a().k(), d.a().i(), str);
            long j2 = 0;
            long j3 = 0;
            while (cursorA.moveToNext()) {
                j2 = cursorA.getLong(cursorA.getColumnIndex(h)) - cursorA.getLong(cursorA.getColumnIndex(k));
                j3 = cursorA.getLong(cursorA.getColumnIndex(j));
            }
            if (cursorA != null) {
                cursorA.close();
            }
            if (readableDatabase != null) {
                readableDatabase.close();
            }
            aVar.close();
            return new long[]{j2, j3};
        } catch (Throwable th) {
            if (cursorA != null) {
                cursorA.close();
            }
            if (readableDatabase != null) {
                readableDatabase.close();
            }
            aVar.close();
            throw th;
        }
    }
}
