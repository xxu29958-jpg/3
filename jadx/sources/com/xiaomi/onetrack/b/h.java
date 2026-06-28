package com.xiaomi.onetrack.b;

import android.content.ContentValues;
import android.database.DatabaseUtils;
import android.database.sqlite.SQLiteDatabase;
import android.text.TextUtils;
import android.util.Log;
import com.xiaomi.onetrack.util.q;
import java.util.ArrayList;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.FutureTask;
import java.util.concurrent.TimeUnit;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class h {
    private static final String a = "ConfigDbManager";
    private static final String b = "quality";
    private static final int f = 100;
    private g c;
    private ConcurrentHashMap<String, k> d;
    private ConcurrentHashMap<String, Boolean> e;

    /* synthetic */ h(i iVar) {
        this();
    }

    private h() {
        this.d = new ConcurrentHashMap<>();
        this.e = new ConcurrentHashMap<>();
        this.c = new g(com.xiaomi.onetrack.f.a.a());
    }

    private static class a {
        private static final h a = new h(null);

        private a() {
        }
    }

    public static h a() {
        return a.a;
    }

    public void a(ArrayList<k> arrayList) {
        com.xiaomi.onetrack.c.c.a(new i(this, arrayList));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(ArrayList<k> arrayList) throws Throwable {
        StringBuilder sb;
        SQLiteDatabase writableDatabase;
        SQLiteDatabase sQLiteDatabase = null;
        try {
            try {
                writableDatabase = this.c.getWritableDatabase();
            } catch (Exception e) {
                e = e;
            }
        } catch (Throwable th) {
            th = th;
        }
        try {
            writableDatabase.beginTransaction();
            for (k kVar : arrayList) {
                ContentValues contentValues = new ContentValues();
                contentValues.put("app_id", kVar.a);
                contentValues.put("timestamp", Long.valueOf(kVar.c));
                if (kVar.e != null) {
                    contentValues.put(g.e, kVar.e.toString());
                }
                if (kVar.d != null) {
                    contentValues.put(g.f, kVar.d);
                }
                if (DatabaseUtils.queryNumEntries(writableDatabase, g.b, "app_id=?", new String[]{kVar.a}) > 0) {
                    q.a(a, "database updated, row: " + writableDatabase.update(g.b, contentValues, "app_id=?", new String[]{kVar.a}));
                } else {
                    q.a(a, "database inserted, row: " + writableDatabase.insert(g.b, null, contentValues));
                }
                this.e.put(kVar.a, true);
            }
            writableDatabase.setTransactionSuccessful();
            if (writableDatabase != null) {
                try {
                    writableDatabase.endTransaction();
                } catch (Exception e2) {
                    e = e2;
                    sb = new StringBuilder("Exception while endTransaction:");
                    sb.append(e);
                    q.b(a, sb.toString());
                }
            }
        } catch (Exception e3) {
            e = e3;
            sQLiteDatabase = writableDatabase;
            q.b(a, "updateToDb error: ", e);
            if (sQLiteDatabase != null) {
                try {
                    sQLiteDatabase.endTransaction();
                } catch (Exception e4) {
                    e = e4;
                    sb = new StringBuilder("Exception while endTransaction:");
                    sb.append(e);
                    q.b(a, sb.toString());
                }
            }
        } catch (Throwable th2) {
            th = th2;
            sQLiteDatabase = writableDatabase;
            if (sQLiteDatabase != null) {
                try {
                    sQLiteDatabase.endTransaction();
                } catch (Exception e5) {
                    q.b(a, "Exception while endTransaction:" + e5);
                }
            }
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c(ArrayList<k> arrayList) {
        JSONObject jSONObjectOptJSONObject;
        for (k kVar : arrayList) {
            if (kVar.e != null && (jSONObjectOptJSONObject = kVar.e.optJSONObject(b)) != null) {
                com.xiaomi.onetrack.h.a.a.a().a(kVar.a, jSONObjectOptJSONObject);
            }
        }
    }

    public synchronized void a(String str) {
        if (!this.e.containsKey(str) || this.e.get(str).booleanValue() || this.d.get(str) == null) {
            FutureTask futureTask = new FutureTask(new j(this, str));
            com.xiaomi.onetrack.c.c.a(futureTask);
            try {
                k kVar = (k) futureTask.get(5L, TimeUnit.SECONDS);
                if (kVar != null) {
                    this.d.put(str, kVar);
                    this.e.put(str, false);
                }
            } catch (Exception e) {
                q.b(a, "getConfig error: " + e.toString());
            }
        }
    }

    public boolean a(String str, String str2, String str3, boolean z) {
        try {
            JSONObject jSONObjectA = a(str, str2);
            if (jSONObjectA == null) {
                q.a(a, "config not available, use default value");
                return z;
            }
            return jSONObjectA.getBoolean(str3);
        } catch (Exception e) {
            q.b(a, "getBoolean: " + e.toString());
            return z;
        }
    }

    public String a(String str, String str2, String str3, String str4) {
        try {
            JSONObject jSONObjectA = a(str, str2);
            if (jSONObjectA == null) {
                q.a(a, "config not available, use default value");
                return str4;
            }
            return jSONObjectA.getString(str3);
        } catch (Exception e) {
            q.b(a, "getString: " + e.toString());
            return str4;
        }
    }

    public int a(String str, String str2, String str3, int i) {
        try {
            JSONObject jSONObjectA = a(str, str2);
            if (jSONObjectA == null) {
                q.a(a, "config not available, use default value");
                return i;
            }
            return jSONObjectA.getInt(str3);
        } catch (Exception e) {
            q.b(a, "getInt: " + e.toString());
            return i;
        }
    }

    public long a(String str, String str2, String str3, long j) {
        try {
            JSONObject jSONObjectA = a(str, str2);
            if (jSONObjectA == null) {
                q.a(a, "config not available, use default value");
                return j;
            }
            return jSONObjectA.getLong(str3);
        } catch (Exception e) {
            q.b(a, "getLong: " + e.toString());
            return j;
        }
    }

    public double a(String str, String str2, String str3, double d) {
        try {
            JSONObject jSONObjectA = a(str, str2);
            if (jSONObjectA == null) {
                q.a(a, "config not available, use default value");
                return d;
            }
            return jSONObjectA.getDouble(str3);
        } catch (Exception e) {
            q.b(a, "getDouble: " + e.toString());
            return d;
        }
    }

    public JSONObject a(String str, String str2) {
        JSONArray jSONArrayOptJSONArray;
        if (!TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2)) {
            try {
                a(str);
                k kVar = this.d.get(str);
                if (kVar != null && kVar.e != null && (jSONArrayOptJSONArray = kVar.e.optJSONArray("events")) != null) {
                    for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                        JSONObject jSONObject = jSONArrayOptJSONArray.getJSONObject(i);
                        if (TextUtils.equals(str2, jSONObject.optString("event"))) {
                            if (q.a) {
                                StringBuilder sb = new StringBuilder();
                                sb.append("getEventConfig:");
                                sb.append(jSONObject != null ? jSONObject.toString() : "");
                                q.a(a, sb.toString());
                            }
                            return jSONObject;
                        }
                    }
                }
            } catch (Exception e) {
                Log.e(a, "getEventConfig error: " + e.toString());
            }
        }
        return null;
    }

    public String b(String str) {
        k kVarF = f(str);
        if (kVarF != null && kVarF.e != null) {
            return kVarF.e.optString(com.xiaomi.onetrack.b.a.g);
        }
        return "";
    }

    public String c(String str) {
        k kVarF = f(str);
        if (kVarF != null) {
            return kVarF.d;
        }
        return "";
    }

    public int d(String str) {
        k kVarF = f(str);
        if (kVarF == null || kVarF.e == null) {
            return 0;
        }
        return kVarF.e.optInt("version");
    }

    public int e(String str) {
        try {
            k kVarF = f(str);
            if (kVarF != null && kVarF.e != null && kVarF.e.has("nvc")) {
                return kVarF.e.optInt("nvc", 0);
            }
        } catch (Exception e) {
            q.b(a, "getNewVersionConfig error: " + e.getMessage());
        }
        return 0;
    }

    public boolean b(String str, String str2) {
        try {
            k kVarF = f(str);
            if (kVarF == null || kVarF.e == null || !kVarF.e.has(str2)) {
                return false;
            }
            return kVarF.e.optBoolean(str2);
        } catch (Exception e) {
            q.b(a, "getAppLevelBoolean" + e.toString());
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int b(JSONObject jSONObject) {
        try {
            int iOptInt = jSONObject.optInt(com.xiaomi.onetrack.b.a.e, 100);
            if (iOptInt < 0 || iOptInt > 100) {
                return 100;
            }
            return iOptInt;
        } catch (Exception e) {
            q.a(a, "getCommonSample Exception:" + e.getMessage());
            return 100;
        }
    }

    public long a(JSONObject jSONObject, String str, String str2) {
        int iOptInt;
        int iOptInt2;
        k kVar;
        if (TextUtils.isEmpty(str)) {
            return 100L;
        }
        try {
            a(str);
            if (this.d.get(str) != null) {
                if (jSONObject != null) {
                    iOptInt2 = jSONObject.has(com.xiaomi.onetrack.b.a.l) ? jSONObject.optInt(com.xiaomi.onetrack.b.a.l, -1) : -1;
                    iOptInt = jSONObject.has(com.xiaomi.onetrack.b.a.e) ? jSONObject.optInt(com.xiaomi.onetrack.b.a.e, -1) : -1;
                } else {
                    iOptInt = -1;
                    iOptInt2 = -1;
                }
                if (iOptInt2 != -1) {
                    iOptInt = iOptInt2;
                } else if (iOptInt == -1) {
                    iOptInt = -1;
                }
                if (iOptInt != -1 || (kVar = this.d.get(str)) == null) {
                    q.a(a, "will return event sample " + iOptInt);
                    return iOptInt;
                }
                q.a(a, "will return common sample " + kVar.b);
                return kVar.b;
            }
        } catch (Exception e) {
            q.b(a, "getAppEventSample" + e.toString());
        }
        q.a(a, "will return def sample");
        return 100L;
    }

    public k f(String str) {
        q.a(a, "getAppConfigData start, appId: " + str);
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        try {
            a(str);
        } catch (Exception e) {
            q.b(a, "getConfig error: " + e.getMessage());
        }
        return this.d.get(str);
    }

    public JSONObject g(String str) {
        JSONObject jSONObject = new JSONObject();
        k kVarF = f(str);
        return (kVarF == null || kVarF.e == null) ? jSONObject : kVarF.e.optJSONObject(b);
    }
}
