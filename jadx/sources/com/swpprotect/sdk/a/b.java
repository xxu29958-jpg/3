package com.swpprotect.sdk.a;

import android.app.Activity;
import android.os.Process;
import android.util.Base64;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import com.alipay.sdk.app.OpenAuthTask;
import com.xiaomi.onetrack.b.l;
import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Timer;
import java.util.TimerTask;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class b {
    private static String a = "MoveEvent";
    private static ArrayList<a> b = new ArrayList<>(OpenAuthTask.SYS_ERR);
    private static Timer c = new Timer();
    private static long d = 0;
    private static Lock e = new ReentrantLock();
    private static AtomicBoolean f = new AtomicBoolean(false);
    private static boolean g = false;
    private static int h = 0;
    private static int i = 0;
    private static int j = 0;
    private static String k = "";
    private static String l = "";
    private static String m = "582845";
    private static String n = "";
    private static int o = 10485760;
    private static int p = 0;
    private static int q = 300000;
    private static Lock r = new ReentrantLock();
    private static TimerTask s = new TimerTask() { // from class: com.swpprotect.sdk.a.b.1
        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            b.j();
        }
    };

    public static void a(long j2, int i2, int i3, int i4, float f2, float f3) {
        if (f2 < 0.0f) {
            f2 = 0.0f;
        } else {
            int i5 = h;
            if (f2 > i5) {
                f2 = i5;
            }
        }
        if (f3 < 0.0f) {
            f3 = 0.0f;
        } else {
            int i6 = i;
            if (f3 > i6) {
                f3 = i6;
            }
        }
        a aVar = new a(j2, i2, i3, i4, f2, f3);
        e.lock();
        b.add(aVar);
        e.unlock();
        c.a("time: " + j2 + " action: " + i2 + " orientation: " + i3 + " tooltype: " + i4 + " rawX: " + f2 + " rawY: " + f3);
    }

    public static void a(Activity activity) {
        n = activity.getPackageName();
        DisplayMetrics displayMetrics = activity.getResources().getDisplayMetrics();
        h = displayMetrics.widthPixels;
        i = displayMetrics.heightPixels;
    }

    public static void a(String str) {
        m = str;
    }

    public static void a(String str, String str2) {
        k = str;
        l = str2;
        c();
        r.lock();
        p = 0;
        r.unlock();
    }

    public static byte[] a(List<a> list, boolean z) {
        if (list.size() < 1) {
            return null;
        }
        long j2 = list.get(0).a;
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(4096);
        try {
            try {
                DataOutputStream dataOutputStream = new DataOutputStream(byteArrayOutputStream);
                dataOutputStream.writeInt(list.size());
                dataOutputStream.writeLong(j2);
                dataOutputStream.writeShort((short) i);
                dataOutputStream.writeShort((short) h);
                for (a aVar : list) {
                    dataOutputStream.write(c.a(aVar.a - j2));
                    dataOutputStream.writeByte((byte) ((((aVar.b & 7) << 5) | ((aVar.c & 3) << 3) | (aVar.d & 7)) & 255));
                    dataOutputStream.writeShort(aVar.e);
                    dataOutputStream.writeShort(aVar.f);
                }
                dataOutputStream.close();
                return byteArrayOutputStream.toByteArray();
            } catch (Exception e2) {
                Log.e(a, e2.toString());
                return byteArrayOutputStream.toByteArray();
            }
        } catch (Throwable unused) {
            return byteArrayOutputStream.toByteArray();
        }
    }

    private static String b(String str) {
        JSONObject jSONObject = new JSONObject();
        try {
            try {
                jSONObject.put("time", System.currentTimeMillis());
                jSONObject.put("cpu", j);
                jSONObject.put("pid", Process.myPid());
                jSONObject.put(l.m, 1);
                jSONObject.put("role_account", k);
                jSONObject.put("role_id", l);
                jSONObject.put("event", str);
                jSONObject.put("package", n);
                return jSONObject.toString();
            } catch (JSONException e2) {
                Log.e(a, e2.toString());
                return jSONObject.toString();
            }
        } catch (Throwable unused) {
            return jSONObject.toString();
        }
    }

    public static void b() {
        if (g) {
            return;
        }
        c.a("startMonitor begin");
        new Thread() { // from class: com.swpprotect.sdk.a.b.2
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                boolean z;
                c.a("thread begin");
                try {
                    com.swpprotect.sdk.Ladder.a aVar = new com.swpprotect.sdk.Ladder.a();
                    z = false;
                    int i2 = 0;
                    while (true) {
                        if (i2 >= 10) {
                            break;
                        }
                        if (aVar.a() == 1) {
                            z = true;
                            break;
                        } else {
                            c.a("getPostData return 0 ");
                            Thread.sleep(com.alipay.sdk.m.u.b.a);
                            i2++;
                        }
                    }
                } catch (Exception e2) {
                    Log.e(b.a, e2.toString());
                }
                if (!z) {
                    c.a("不开启记录");
                    return;
                }
                b.c();
                Thread.sleep(10000L);
                c.a("begin to startMonitor2");
                b.k();
                c.a("thread end");
            }
        }.start();
    }

    public static void b(Activity activity) {
        synchronized (b.class) {
            if (g) {
                return;
            }
            g = true;
            a(activity);
            c(activity);
        }
    }

    public static void c() {
        f.set(true);
    }

    private static void c(final Activity activity) {
        try {
            View decorView = activity.getWindow().getDecorView();
            List listA = c.a(decorView);
            listA.add(decorView);
            Iterator it = listA.iterator();
            while (it.hasNext()) {
                ((View) it.next()).setOnTouchListener(new View.OnTouchListener() { // from class: com.swpprotect.sdk.a.b.3
                    @Override // android.view.View.OnTouchListener
                    public boolean onTouch(View view, MotionEvent motionEvent) {
                        int actionMasked;
                        if (b.f.get() && ((!b.k.isEmpty() || !b.l.isEmpty()) && ((actionMasked = motionEvent.getActionMasked()) == 0 || actionMasked == 1 || actionMasked == 2))) {
                            b.a(System.currentTimeMillis(), motionEvent.getAction(), activity.getResources().getConfiguration().orientation, motionEvent.getToolType(0), motionEvent.getRawX(), motionEvent.getRawY());
                        }
                        return false;
                    }
                });
            }
            c.schedule(s, 10000L, 30000L);
            d = System.currentTimeMillis();
        } catch (Exception e2) {
            Log.e(a, e2.toString());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void j() {
        c.a("packDataAndSend begin ");
        long jCurrentTimeMillis = System.currentTimeMillis() - d;
        e.lock();
        if (b.size() < 4000 && jCurrentTimeMillis < q) {
            c.a("condition is not ok, event size: " + b.size() + " time interval:" + (q / 1000));
            e.unlock();
            return;
        }
        ArrayList<a> arrayList = b;
        b = new ArrayList<>(OpenAuthTask.SYS_ERR);
        e.unlock();
        if (arrayList.size() < 3) {
            return;
        }
        byte[] bArrA = a((List<a>) arrayList, true);
        arrayList.clear();
        byte[] bArrA2 = c.a(bArrA);
        if (bArrA2 == null) {
            return;
        }
        r.lock();
        int i2 = p;
        if (i2 > o) {
            c.a("uploaded data exceed " + p);
            r.unlock();
            f.set(false);
        } else {
            p = i2 + bArrA2.length;
            r.unlock();
            String strEncodeToString = Base64.encodeToString(bArrA2, 2);
            c.a(strEncodeToString);
            d = System.currentTimeMillis();
            c.a(b(strEncodeToString), m);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void k() {
        synchronized (b.class) {
            if (g) {
                return;
            }
            Activity activityA = c.a();
            if (activityA == null) {
                c.a("find activity error");
                return;
            }
            g = true;
            c.a("found activity: " + activityA.toString());
            a(activityA);
            c(activityA);
        }
    }

    public void a() {
    }
}
