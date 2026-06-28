package com.xiaomi.onetrack.c;

import android.os.HandlerThread;
import android.text.TextUtils;
import android.util.ArrayMap;
import java.io.ByteArrayOutputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.zip.GZIPOutputStream;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class y {
    public static final String a = "config";
    public static final String b = "appId";
    public static final String c = "version";
    private static final String d = "UploaderEngine";
    private static final String e = "code";
    private static final String f = "UTF-8";
    private v g;

    private y() {
        c();
    }

    private static class a {
        private static final y a = new y();

        private a() {
        }
    }

    public static y a() {
        return a.a;
    }

    public synchronized void a(int i, boolean z) {
        v vVar = this.g;
        if (vVar != null) {
            vVar.a(i, z);
        } else {
            com.xiaomi.onetrack.util.q.b(d, "*** impossible, upload timer should not be null");
        }
    }

    public void a(boolean z) {
        v vVar = this.g;
        if (vVar != null) {
            vVar.a(z);
        } else {
            com.xiaomi.onetrack.util.q.b(d, "*** impossible, upload timer should not be null");
        }
    }

    public boolean a(int i) {
        if (!b()) {
            return true;
        }
        com.xiaomi.onetrack.util.q.a(d, "即将读取数据库并上传数据");
        while (true) {
            i iVarA = d.a().a(i);
            if (iVarA == null) {
                com.xiaomi.onetrack.util.q.a(d, "满足条件的记录为空，即将返回, priority=" + i);
                return true;
            }
            ArrayList<Long> arrayList = iVarA.c;
            boolean zA = a(iVarA.a);
            com.xiaomi.onetrack.util.q.a(d, "upload success:" + zA);
            if (!zA) {
                return false;
            }
            a(iVarA.e);
            if (d.a().a(arrayList) == 0) {
                com.xiaomi.onetrack.util.q.b(d, "delete DB failed!", new Throwable());
                break;
            }
            if (iVarA.d) {
                com.xiaomi.onetrack.util.q.a(d, "No more records for prio=" + i);
                break;
            }
        }
        return true;
    }

    private boolean b() {
        if (com.xiaomi.onetrack.b.m.a() && com.xiaomi.onetrack.g.c.a() && !com.xiaomi.onetrack.b.m.b()) {
            return true;
        }
        com.xiaomi.onetrack.util.q.a(d, "不用处理消息, available=" + com.xiaomi.onetrack.b.m.a() + ", 是否有网=" + com.xiaomi.onetrack.g.c.a() + ", 数据库是否为空=" + com.xiaomi.onetrack.b.m.b());
        return false;
    }

    private boolean a(JSONArray jSONArray) {
        try {
            String strB = com.xiaomi.onetrack.util.y.a().b();
            String string = jSONArray.toString();
            com.xiaomi.onetrack.util.q.a(d, " payload:" + string);
            byte[] bArrA = a(a(string));
            com.xiaomi.onetrack.util.q.a(d, "before zip and encrypt, len=" + string.length() + ", after=" + bArrA.length);
            String strA = com.xiaomi.onetrack.g.b.a(strB, bArrA);
            StringBuilder sb = new StringBuilder("sendDataToServer response: ");
            sb.append(strA);
            com.xiaomi.onetrack.util.q.a(d, sb.toString());
            if (TextUtils.isEmpty(strA)) {
                return false;
            }
            return b(strA);
        } catch (Exception e2) {
            com.xiaomi.onetrack.util.q.b(d, "Exception while uploading ", e2);
            return false;
        }
    }

    private void a(ArrayMap<String, Integer> arrayMap) {
        if (arrayMap != null) {
            try {
                if (arrayMap.size() > 0) {
                    for (String str : arrayMap.keySet()) {
                        com.xiaomi.onetrack.h.d.b.a(str, "", com.xiaomi.onetrack.h.d.a.j, "", arrayMap.get(str).intValue());
                    }
                }
            } catch (Exception e2) {
                com.xiaomi.onetrack.util.q.b(d, "recordUploadSuccessStatsToDb exception ", e2);
            }
        }
    }

    private void c() {
        HandlerThread handlerThread = new HandlerThread("onetrack_uploader_worker");
        handlerThread.start();
        this.g = new v(handlerThread.getLooper());
    }

    private static byte[] a(String str) throws Throwable {
        OutputStream outputStream;
        ByteArrayOutputStream byteArrayOutputStream;
        GZIPOutputStream gZIPOutputStream;
        ByteArrayOutputStream byteArrayOutputStream2 = null;
        try {
            try {
                byteArrayOutputStream = new ByteArrayOutputStream(str.getBytes("UTF-8").length);
            } catch (Throwable th) {
                th = th;
            }
        } catch (Exception e2) {
            e = e2;
            byteArrayOutputStream = null;
            gZIPOutputStream = null;
        } catch (Throwable th2) {
            th = th2;
            outputStream = null;
            com.xiaomi.onetrack.util.n.a((OutputStream) byteArrayOutputStream2);
            com.xiaomi.onetrack.util.n.a(outputStream);
            throw th;
        }
        try {
            gZIPOutputStream = new GZIPOutputStream(byteArrayOutputStream);
            try {
                gZIPOutputStream.write(str.getBytes("UTF-8"));
                gZIPOutputStream.finish();
                byte[] byteArray = byteArrayOutputStream.toByteArray();
                com.xiaomi.onetrack.util.n.a((OutputStream) byteArrayOutputStream);
                com.xiaomi.onetrack.util.n.a((OutputStream) gZIPOutputStream);
                return byteArray;
            } catch (Exception e3) {
                e = e3;
                com.xiaomi.onetrack.util.q.b(d, " zipData failed! " + e.toString());
                com.xiaomi.onetrack.util.n.a((OutputStream) byteArrayOutputStream);
                com.xiaomi.onetrack.util.n.a((OutputStream) gZIPOutputStream);
                return null;
            }
        } catch (Exception e4) {
            e = e4;
            gZIPOutputStream = null;
        } catch (Throwable th3) {
            th = th3;
            outputStream = null;
            byteArrayOutputStream2 = byteArrayOutputStream;
            com.xiaomi.onetrack.util.n.a((OutputStream) byteArrayOutputStream2);
            com.xiaomi.onetrack.util.n.a(outputStream);
            throw th;
        }
    }

    private byte[] a(byte[] bArr) {
        if (bArr == null) {
            com.xiaomi.onetrack.util.q.b(d, "content is null");
            return null;
        }
        return com.xiaomi.onetrack.d.a.a(bArr, com.xiaomi.onetrack.d.c.a(com.xiaomi.onetrack.d.f.a().b()[0]));
    }

    private boolean b(String str) {
        try {
            JSONObject jSONObject = new JSONObject(str);
            int iOptInt = jSONObject.optInt("code");
            if (iOptInt == 0) {
                com.xiaomi.onetrack.util.q.a(d, "成功发送数据到服务端");
                com.xiaomi.onetrack.b.a.a().a(jSONObject);
                return true;
            }
            if (iOptInt == -3) {
                com.xiaomi.onetrack.util.q.b(d, "signature expired, will update");
                com.xiaomi.onetrack.d.f.a().c();
                return false;
            }
            com.xiaomi.onetrack.util.q.b(d, "Error: status code=" + iOptInt);
            return false;
        } catch (Exception e2) {
            com.xiaomi.onetrack.util.q.b(d, "parseUploadingResult exception ", e2);
            return false;
        }
    }
}
