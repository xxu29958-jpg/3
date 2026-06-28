package com.xiaomi.gamecenter.sdk.anti.core.reporter;

import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.anti.MiAntiSDK;
import com.xiaomi.gamecenter.sdk.anti.bean.GameInfo;
import com.xiaomi.gamecenter.sdk.anti.core.d;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.util.Random;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes3.dex */
public class HeartBeatTimeReporter implements Handler.Callback, b {
    public static final String a = "HeartBeatReporter";
    public static final int b = 1;
    public static final int c = 2;
    public static ChangeQuickRedirect changeQuickRedirect = null;
    public static final int d = 0;
    public static final int e = 600000;
    public static final int f = 300000;
    public static final int g = 60000;
    public static boolean h = false;
    public static int i = 300000;
    private Context j;
    private HandlerThread l;
    private Handler m;
    private Handler n;
    private String o;
    private Random k = new Random();
    private final ExecutorService p = Executors.newCachedThreadPool();
    private final ConcurrentHashMap<String, ReportResult> q = new ConcurrentHashMap<>();

    public class HeartBeatTask implements Runnable {
        public static ChangeQuickRedirect changeQuickRedirect;
        private String b;
        private int c;

        public HeartBeatTask(String str, int i) {
            this.b = str;
            this.c = i;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 496, new Class[0], Void.TYPE).isSupported || MiAntiSDK.b() == null) {
                return;
            }
            Logger.d(HeartBeatTimeReporter.a, this.b + " send report");
            HeartBeatTimeReporter heartBeatTimeReporter = HeartBeatTimeReporter.this;
            ReportResult reportResultA = HeartBeatTimeReporter.a(heartBeatTimeReporter, this.c, (ReportResult) heartBeatTimeReporter.q.get(this.b), this.b, false);
            if (reportResultA != null) {
                HeartBeatTimeReporter.this.q.put(this.b, reportResultA);
                if (HeartBeatTimeReporter.a(HeartBeatTimeReporter.this, reportResultA) == 2) {
                    return;
                }
                HeartBeatTimeReporter.a(HeartBeatTimeReporter.this, this.b);
                return;
            }
            ReportResult reportResult = (ReportResult) HeartBeatTimeReporter.this.q.get(this.b);
            if (reportResult == null || reportResult.a() != 200) {
                HeartBeatTimeReporter.b(HeartBeatTimeReporter.this, this.b);
            } else {
                HeartBeatTimeReporter.a(HeartBeatTimeReporter.this, this.b);
            }
            HeartBeatTimeReporter.this.q.remove(this.b);
        }
    }

    public class LastReportTask implements Runnable {
        public static ChangeQuickRedirect changeQuickRedirect;
        private String b;
        private boolean c;

        public LastReportTask(String str, boolean z) {
            this.b = str;
            this.c = z;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 497, new Class[0], Void.TYPE).isSupported || MiAntiSDK.b() == null) {
                return;
            }
            ReportResult reportResult = (ReportResult) HeartBeatTimeReporter.this.q.get(this.b);
            HeartBeatTimeReporter.this.q.remove(this.b);
            HeartBeatTimeReporter.a(HeartBeatTimeReporter.this, 0, reportResult, this.b, this.c);
        }
    }

    public HeartBeatTimeReporter(Context context) {
        this.j = context.getApplicationContext();
        HandlerThread handlerThread = new HandlerThread(getClass().getSimpleName());
        this.l = handlerThread;
        handlerThread.start();
        this.m = new Handler(this.l.getLooper(), this);
        this.n = new Handler(Looper.getMainLooper(), this);
    }

    static /* synthetic */ int a(HeartBeatTimeReporter heartBeatTimeReporter, ReportResult reportResult) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{heartBeatTimeReporter, reportResult}, null, changeQuickRedirect, true, 493, new Class[]{HeartBeatTimeReporter.class, ReportResult.class}, Integer.TYPE);
        return patchProxyResultProxy.isSupported ? ((Integer) patchProxyResultProxy.result).intValue() : heartBeatTimeReporter.a(reportResult);
    }

    private int a(ReportResult reportResult) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{reportResult}, this, changeQuickRedirect, false, 486, new Class[]{ReportResult.class}, Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        if (reportResult.a() == 0) {
            return 0;
        }
        Logger.i(a, "heart beat got : " + reportResult.a());
        return 2;
    }

    private ReportResult a(int i2, ReportResult reportResult, String str, boolean z) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i2), reportResult, str, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 491, new Class[]{Integer.TYPE, ReportResult.class, String.class, Boolean.TYPE}, ReportResult.class);
        if (patchProxyResultProxy.isSupported) {
            return (ReportResult) patchProxyResultProxy.result;
        }
        Logger.e(a, "heartBeat: " + i2 + "  " + str);
        return HeartBeatReporter.a(this.j, i2, reportResult, MiAntiSDK.d(), d.a().i(), MiAntiSDK.b(), str);
    }

    static /* synthetic */ ReportResult a(HeartBeatTimeReporter heartBeatTimeReporter, int i2, ReportResult reportResult, String str, boolean z) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{heartBeatTimeReporter, new Integer(i2), reportResult, str, new Byte(z ? (byte) 1 : (byte) 0)}, null, changeQuickRedirect, true, 492, new Class[]{HeartBeatTimeReporter.class, Integer.TYPE, ReportResult.class, String.class, Boolean.TYPE}, ReportResult.class);
        return patchProxyResultProxy.isSupported ? (ReportResult) patchProxyResultProxy.result : heartBeatTimeReporter.a(i2, reportResult, str, z);
    }

    static /* synthetic */ void a(HeartBeatTimeReporter heartBeatTimeReporter, String str) {
        if (PatchProxy.proxy(new Object[]{heartBeatTimeReporter, str}, null, changeQuickRedirect, true, 494, new Class[]{HeartBeatTimeReporter.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        heartBeatTimeReporter.d(str);
    }

    private void a(String str, long j) {
        if (PatchProxy.proxy(new Object[]{str, new Long(j)}, this, changeQuickRedirect, false, 490, new Class[]{String.class, Long.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        this.m.removeMessages(2);
        Message messageObtainMessage = this.m.obtainMessage(2);
        messageObtainMessage.obj = str;
        this.m.sendMessageDelayed(messageObtainMessage, j);
        Logger.d(a, str + " heartBeat after " + j);
    }

    private void a(boolean z, boolean z2) {
        String str;
        Object[] objArr = {new Byte(z ? (byte) 1 : (byte) 0), new Byte(z2 ? (byte) 1 : (byte) 0)};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Boolean.TYPE;
        if (PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 483, new Class[]{cls, cls}, Void.TYPE).isSupported) {
            return;
        }
        if (z2 && !TextUtils.isEmpty(this.o) && this.m.hasMessages(2)) {
            if (this.q.get(this.o) != null) {
                Message messageObtainMessage = this.m.obtainMessage(0);
                messageObtainMessage.arg1 = z ? 1 : 0;
                messageObtainMessage.obj = this.o;
                messageObtainMessage.sendToTarget();
                str = " send HEART_BEAT_OFFLINE";
            } else {
                this.q.remove(this.o);
                str = "no success report, do not send last";
            }
            Logger.i(a, str);
        }
        this.m.removeMessages(2);
        this.m.removeMessages(1);
        this.o = null;
    }

    static /* synthetic */ void b(HeartBeatTimeReporter heartBeatTimeReporter, String str) {
        if (PatchProxy.proxy(new Object[]{heartBeatTimeReporter, str}, null, changeQuickRedirect, true, 495, new Class[]{HeartBeatTimeReporter.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        heartBeatTimeReporter.c(str);
    }

    private void b(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 487, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        this.m.removeMessages(1);
        Message messageObtainMessage = this.m.obtainMessage(1);
        messageObtainMessage.obj = str;
        this.m.sendMessage(messageObtainMessage);
        Logger.d(a, str + " report online ");
    }

    private void c(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 488, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        int iNextInt = i + this.k.nextInt(60000);
        this.m.removeMessages(1);
        Message messageObtainMessage = this.m.obtainMessage(1);
        messageObtainMessage.obj = str;
        this.m.sendMessageDelayed(messageObtainMessage, iNextInt);
        Logger.d(a, str + " report online delay " + iNextInt);
    }

    private void d(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 489, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        a(str, i + this.k.nextInt(60000));
    }

    @Override // com.xiaomi.gamecenter.sdk.anti.core.reporter.b
    public void a() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 484, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        this.m.removeCallbacksAndMessages(null);
        this.l.quit();
        this.n.removeCallbacksAndMessages(null);
        this.p.shutdown();
    }

    @Override // com.xiaomi.gamecenter.sdk.anti.core.reporter.b
    public void a(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 481, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        if (!h) {
            Logger.i(a, "stopReport: REPORT_SWITCH not opened " + h);
            return;
        }
        GameInfo gameInfoH = d.a().h();
        if (gameInfoH == null || gameInfoH.b() == null || d.a().k() == null) {
            return;
        }
        this.o = str;
        Logger.i(a, str + " startReport");
        b(str);
    }

    @Override // com.xiaomi.gamecenter.sdk.anti.core.reporter.b
    public void a(boolean z) {
        if (PatchProxy.proxy(new Object[]{new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 482, new Class[]{Boolean.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        if (!h) {
            Logger.i(a, "stopReport: REPORT_SWITCH not opened " + h);
        } else {
            if (d.a().k() == null) {
                return;
            }
            Logger.i(a, this.o + " stopReport");
            a(z, true);
        }
    }

    @Override // android.os.Handler.Callback
    public boolean handleMessage(Message message) {
        ExecutorService executorService;
        Runnable lastReportTask;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{message}, this, changeQuickRedirect, false, 485, new Class[]{Message.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        String str = (String) message.obj;
        int i2 = message.what;
        if (i2 == 0) {
            Logger.i(a, str + " send offline message!");
            executorService = this.p;
            lastReportTask = new LastReportTask((String) message.obj, message.arg1 == 1);
        } else if (i2 != 1) {
            if (i2 != 2 || TextUtils.isEmpty(this.o)) {
                return true;
            }
            Logger.i(a, str + " send tick message!");
            executorService = this.p;
            lastReportTask = new HeartBeatTask((String) message.obj, 2);
        } else {
            if (TextUtils.isEmpty(this.o)) {
                return true;
            }
            Logger.i(a, str + " send online message!");
            executorService = this.p;
            lastReportTask = new HeartBeatTask((String) message.obj, 1);
        }
        executorService.execute(lastReportTask);
        return true;
    }
}
