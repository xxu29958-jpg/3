package com.netease.htprotect;

import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public class NetHeartBeat implements Runnable {
    public static final int INFO_TYPE_CHEATINFO = 3;
    public static final int INFO_TYPE_ENC_HEARTBEAT = 2;
    public static final int INFO_TYPE_HEARTBEAT = 1;
    private static volatile NetHeartBeat a;
    private static Thread c;
    private static com.netease.htprotect.factory.a e;
    private static ArrayList b = new ArrayList();
    private static volatile boolean d = false;

    public interface InfoReceiver {
        void onReceive(int i, String str);
    }

    private NetHeartBeat() {
    }

    public static NetHeartBeat a() {
        if (a == null) {
            synchronized (NetHeartBeat.class) {
                if (a == null) {
                    a = new NetHeartBeat();
                    e = new com.netease.htprotect.factory.a();
                }
            }
        }
        return a;
    }

    private static void a(int i, String str) {
        if (str == null) {
            return;
        }
        try {
            ArrayList arrayList = new ArrayList();
            synchronized (NetHeartBeat.class) {
                arrayList.addAll(b);
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                ((InfoReceiver) it.next()).onReceive(i, str);
            }
        } catch (Exception unused) {
        }
    }

    public static void a(InfoReceiver infoReceiver) {
        if (infoReceiver == null) {
            return;
        }
        synchronized (NetHeartBeat.class) {
            b.add(infoReceiver);
        }
        if (d) {
            return;
        }
        d = true;
        Thread thread = new Thread(a());
        c = thread;
        thread.start();
    }

    private static String b() {
        try {
            return e.b(1, "");
        } catch (UnsatisfiedLinkError unused) {
            return "-1";
        }
    }

    private static String c() {
        try {
            return e.b(2, "");
        } catch (UnsatisfiedLinkError unused) {
            return "-1";
        }
    }

    private static String d() {
        try {
            return e.b(3, "");
        } catch (UnsatisfiedLinkError unused) {
            return "-1";
        }
    }

    @Override // java.lang.Runnable
    public void run() {
        int iIndexOf;
        String strSubstring;
        int i = 0;
        do {
            i++;
            if (b().equals(com.xiaomi.onetrack.util.a.i)) {
                break;
            } else {
                try {
                    Thread.sleep(1000L);
                } catch (Exception unused) {
                }
            }
        } while (i <= 10);
        if (i > 10) {
            d = false;
            return;
        }
        while (true) {
            try {
                try {
                    Thread.sleep(1000L);
                } finally {
                    d();
                    d = false;
                }
            } catch (Exception unused2) {
            }
            try {
                String strC = c();
                if (strC == null || strC.equals("-1") || (iIndexOf = strC.indexOf(38)) == -1) {
                    break;
                }
                int i2 = Integer.parseInt(strC.substring(0, iIndexOf));
                if (i2 > 0 && (strSubstring = strC.substring(iIndexOf + 1)) != null) {
                    try {
                        ArrayList arrayList = new ArrayList();
                        synchronized (NetHeartBeat.class) {
                            arrayList.addAll(b);
                        }
                        Iterator it = arrayList.iterator();
                        while (it.hasNext()) {
                            ((InfoReceiver) it.next()).onReceive(i2, strSubstring);
                        }
                    } catch (Exception unused3) {
                        continue;
                    }
                }
            } catch (Exception unused4) {
            }
        }
    }
}
