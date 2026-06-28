package com.xiaomi.gamecenter.sdk.anti.core.reporter;

import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.anti.MiAntiConstants;
import com.xiaomi.gamecenter.sdk.anti.MiAntiSDK;
import com.xiaomi.gamecenter.sdk.anti.MiAntiState;
import com.xiaomi.gamecenter.sdk.anti.bean.DeviceInfo;
import com.xiaomi.gamecenter.sdk.anti.bean.GameInfo;
import com.xiaomi.gamecenter.sdk.anti.bean.UserInfo;
import com.xiaomi.gamecenter.sdk.anti.core.d;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.util.Calendar;
import java.util.Random;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes3.dex */
public class BaseAntiTimeReporter implements Handler.Callback, b {
    public static final int a = 600000;
    public static final int b = 300000;
    public static final int c = 60000;
    public static ChangeQuickRedirect changeQuickRedirect = null;
    public static final int d = 22;
    static final int e = 5000;
    static final int f = 60000;
    private static final int g = 1;
    private static final int h = 2;
    private static final int i = 3;
    private Context j;
    private HandlerThread l;
    private Handler m;
    private Handler n;
    private String o;
    private Random k = new Random();
    private ExecutorService p = Executors.newCachedThreadPool();
    private ConcurrentHashMap<String, ReportResult> q = new ConcurrentHashMap<>();
    private long r = 0;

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
            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 477, new Class[0], Void.TYPE).isSupported) {
                return;
            }
            ReportResult reportResult = (ReportResult) BaseAntiTimeReporter.this.q.get(this.b);
            BaseAntiTimeReporter.this.q.remove(this.b);
            BaseAntiTimeReporter.a(BaseAntiTimeReporter.this, reportResult, this.b, this.c);
        }
    }

    public class ReportTask implements Runnable {
        public static ChangeQuickRedirect changeQuickRedirect;
        private String b;

        public ReportTask(String str) {
            this.b = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            long jB;
            boolean z = false;
            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 478, new Class[0], Void.TYPE).isSupported) {
                return;
            }
            Logger.d(MiAntiSDK.a, this.b + " send report");
            BaseAntiTimeReporter baseAntiTimeReporter = BaseAntiTimeReporter.this;
            ReportResult reportResultA = BaseAntiTimeReporter.a(baseAntiTimeReporter, (ReportResult) baseAntiTimeReporter.q.get(this.b), this.b, false);
            UserInfo userInfoD = MiAntiSDK.d();
            boolean zD = userInfoD != null ? userInfoD.d() : false;
            if (reportResultA != null) {
                BaseAntiTimeReporter.this.q.put(this.b, reportResultA);
                int iA = BaseAntiTimeReporter.a(BaseAntiTimeReporter.this, reportResultA, this.b);
                if (iA == 2) {
                    return;
                }
                if (iA == 1) {
                    BaseAntiTimeReporter.a(BaseAntiTimeReporter.this, this.b);
                    return;
                }
                jB = reportResultA.b();
            } else {
                reportResultA = (ReportResult) BaseAntiTimeReporter.this.q.get(this.b);
                if (reportResultA == null || reportResultA.a() != 200) {
                    BaseAntiTimeReporter.a(BaseAntiTimeReporter.this, this.b);
                    return;
                }
                jB = reportResultA.b() - ((System.nanoTime() - reportResultA.e()) / 1000000);
            }
            Message messageObtainMessage = BaseAntiTimeReporter.this.n.obtainMessage(3);
            Calendar.getInstance().setTimeInMillis(reportResultA.d());
            Calendar calendar = Calendar.getInstance();
            calendar.setTimeInMillis(reportResultA.d());
            calendar.set(11, 0);
            calendar.set(12, 0);
            calendar.set(13, 0);
            calendar.set(14, 0);
            long jD = MiAntiConstants.d - (reportResultA.d() - calendar.getTimeInMillis());
            if (MiAntiConstants.d > 0 && MiAntiConstants.e > 0) {
                z = true;
            }
            Logger.i(MiAntiSDK.a, "isVisitor : " + zD);
            if (z && jD < jB && !zD) {
                Logger.i(MiAntiSDK.a, "dayLeftMills : " + jD);
                if (jD <= 0) {
                    BaseAntiTimeReporter.this.n.removeMessages(3);
                    messageObtainMessage.arg1 = MiAntiState.STATE_CAN_NOT_PLAY.toInt();
                    messageObtainMessage.obj = reportResultA;
                    BaseAntiTimeReporter.this.n.sendMessage(messageObtainMessage);
                    return;
                }
                if (jD >= 1200000 && jD <= 1500000) {
                    BaseAntiTimeReporter.this.n.removeMessages(3);
                    messageObtainMessage.arg1 = MiAntiState.STATE_20_MIN_TO_10_PM.toInt();
                    messageObtainMessage.obj = reportResultA;
                    Logger.i(MiAntiSDK.a, "STATE_20_MIN_TO_10_PM after " + (jD - 1200000));
                    BaseAntiTimeReporter.this.n.sendMessageDelayed(messageObtainMessage, jD - 1195000);
                    BaseAntiTimeReporter.a(BaseAntiTimeReporter.this, this.b);
                    return;
                }
                if (jD >= 600000 && jD <= 900000) {
                    BaseAntiTimeReporter.this.n.removeMessages(3);
                    messageObtainMessage.arg1 = MiAntiState.STATE_10_MIN_TO_10_PM.toInt();
                    messageObtainMessage.obj = reportResultA;
                    Logger.i(MiAntiSDK.a, "STATE_10_MIN_TO_10_PM after " + (jD - 600000));
                    BaseAntiTimeReporter.this.n.sendMessageDelayed(messageObtainMessage, jD - 595000);
                    BaseAntiTimeReporter.a(BaseAntiTimeReporter.this, this.b);
                    return;
                }
                if (jD >= 600000 || jD < 300000) {
                    if (jD < 300000) {
                        BaseAntiTimeReporter.a(BaseAntiTimeReporter.this, this.b, jD + 5000);
                        return;
                    } else {
                        BaseAntiTimeReporter.a(BaseAntiTimeReporter.this, this.b);
                        return;
                    }
                }
                BaseAntiTimeReporter.this.n.removeMessages(3);
                messageObtainMessage.arg1 = MiAntiState.STATE_5_MIN_TO_10_PM.toInt();
                messageObtainMessage.obj = reportResultA;
                Logger.i(MiAntiSDK.a, "STATE_5_MIN_TO_10_PM after " + (jD - 300000));
                BaseAntiTimeReporter.this.n.sendMessageDelayed(messageObtainMessage, jD - 295000);
                BaseAntiTimeReporter.a(BaseAntiTimeReporter.this, this.b);
                return;
            }
            if (jB >= 1200000 && jB <= 1500000) {
                BaseAntiTimeReporter.a(BaseAntiTimeReporter.this, this.b);
                messageObtainMessage.arg1 = MiAntiState.STATE_20_MIN_LEFT.toInt();
                messageObtainMessage.obj = reportResultA;
                Logger.i(MiAntiSDK.a, "STATE_20_MIN_LEFT after " + (jB - 1200000));
                BaseAntiTimeReporter.this.n.sendMessageDelayed(messageObtainMessage, jB - 1195000);
                return;
            }
            if (jB >= 600000 && jB <= 900000) {
                BaseAntiTimeReporter.a(BaseAntiTimeReporter.this, this.b);
                BaseAntiTimeReporter.this.n.removeMessages(3);
                messageObtainMessage.arg1 = MiAntiState.STATE_10_MIN_LEFT.toInt();
                messageObtainMessage.obj = reportResultA;
                Logger.i(MiAntiSDK.a, "STATE_10_MIN_LEFT after " + (jB - 600000));
                BaseAntiTimeReporter.this.n.sendMessageDelayed(messageObtainMessage, jB - 595000);
                return;
            }
            if (jB >= 600000) {
                BaseAntiTimeReporter.a(BaseAntiTimeReporter.this, this.b);
                return;
            }
            if (jB >= 300000) {
                BaseAntiTimeReporter.this.n.removeMessages(3);
                messageObtainMessage.arg1 = MiAntiState.STATE_5_MIN_LEFT.toInt();
                messageObtainMessage.obj = reportResultA;
                BaseAntiTimeReporter.this.n.sendMessageDelayed(messageObtainMessage, jB - 295000);
                Logger.d(MiAntiSDK.a, this.b + " less than 10 min  : " + jB);
                BaseAntiTimeReporter.a(BaseAntiTimeReporter.this, this.b);
                return;
            }
            if (jB == 0 && reportResultA.a() == 200) {
                Logger.d(MiAntiSDK.a, "continue report as normal");
                BaseAntiTimeReporter.a(BaseAntiTimeReporter.this, this.b);
                return;
            }
            BaseAntiTimeReporter baseAntiTimeReporter2 = BaseAntiTimeReporter.this;
            String str = this.b;
            if (jB <= 0) {
                jB = 0;
            }
            BaseAntiTimeReporter.a(baseAntiTimeReporter2, str, jB);
            Logger.d(MiAntiSDK.a, this.b + " less than 5 min");
        }
    }

    public BaseAntiTimeReporter(Context context) {
        this.j = context.getApplicationContext();
        HandlerThread handlerThread = new HandlerThread(getClass().getSimpleName());
        this.l = handlerThread;
        handlerThread.start();
        this.m = new Handler(this.l.getLooper(), this);
        this.n = new Handler(Looper.getMainLooper(), this);
    }

    static /* synthetic */ int a(BaseAntiTimeReporter baseAntiTimeReporter, ReportResult reportResult, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{baseAntiTimeReporter, reportResult, str}, null, changeQuickRedirect, true, 474, new Class[]{BaseAntiTimeReporter.class, ReportResult.class, String.class}, Integer.TYPE);
        return patchProxyResultProxy.isSupported ? ((Integer) patchProxyResultProxy.result).intValue() : baseAntiTimeReporter.a(reportResult, str);
    }

    private int a(ReportResult reportResult, String str) {
        MiAntiState miAntiState;
        int i2 = 0;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{reportResult, str}, this, changeQuickRedirect, false, 469, new Class[]{ReportResult.class, String.class}, Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        Message messageObtainMessage = this.n.obtainMessage(3);
        if (reportResult.a() == 200) {
            return 0;
        }
        if (reportResult.a() == 6001) {
            Logger.i(MiAntiSDK.a, "limitType : " + reportResult.g());
            int iG = reportResult.g();
            if (iG == 0) {
                a(false);
                return 2;
            }
            if (iG == 1) {
                miAntiState = MiAntiState.STATE_VISITOR_NO_TIME_LEFT;
            } else if (iG == 2 || iG == 3) {
                miAntiState = MiAntiState.STATE_NO_TIME_LEFT;
            } else if (iG == 4) {
                miAntiState = MiAntiState.STATE_CAN_NOT_PLAY;
            }
            i2 = miAntiState.toInt();
        }
        messageObtainMessage.obj = reportResult;
        messageObtainMessage.arg1 = i2;
        this.n.removeMessages(messageObtainMessage.what);
        messageObtainMessage.sendToTarget();
        d.a().a(new ReportLimitCache(i2, reportResult));
        return 1;
    }

    static /* synthetic */ ReportResult a(BaseAntiTimeReporter baseAntiTimeReporter, ReportResult reportResult, String str, boolean z) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{baseAntiTimeReporter, reportResult, str, new Byte(z ? (byte) 1 : (byte) 0)}, null, changeQuickRedirect, true, 473, new Class[]{BaseAntiTimeReporter.class, ReportResult.class, String.class, Boolean.TYPE}, ReportResult.class);
        return patchProxyResultProxy.isSupported ? (ReportResult) patchProxyResultProxy.result : baseAntiTimeReporter.a(reportResult, str, z);
    }

    private ReportResult a(ReportResult reportResult, String str, boolean z) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{reportResult, str, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 472, new Class[]{ReportResult.class, String.class, Boolean.TYPE}, ReportResult.class);
        if (patchProxyResultProxy.isSupported) {
            return (ReportResult) patchProxyResultProxy.result;
        }
        UserInfo userInfoK = d.a().k();
        DeviceInfo deviceInfoI = d.a().i();
        GameInfo gameInfoH = d.a().h();
        if (z) {
            d.a().a((UserInfo) null);
        }
        ReportResult reportResultA = InternetReporter.a(this.j, reportResult, userInfoK, deviceInfoI, gameInfoH, str, 0L);
        if (reportResultA != null) {
            LocalDBReporter.a().a(this.j, userInfoK, deviceInfoI, str);
            this.q.remove(str);
        }
        return reportResultA;
    }

    static /* synthetic */ void a(BaseAntiTimeReporter baseAntiTimeReporter, String str) {
        if (PatchProxy.proxy(new Object[]{baseAntiTimeReporter, str}, null, changeQuickRedirect, true, 475, new Class[]{BaseAntiTimeReporter.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        baseAntiTimeReporter.b(str);
    }

    static /* synthetic */ void a(BaseAntiTimeReporter baseAntiTimeReporter, String str, long j) {
        if (PatchProxy.proxy(new Object[]{baseAntiTimeReporter, str, new Long(j)}, null, changeQuickRedirect, true, 476, new Class[]{BaseAntiTimeReporter.class, String.class, Long.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        baseAntiTimeReporter.a(str, j);
    }

    private void a(String str, long j) {
        if (PatchProxy.proxy(new Object[]{str, new Long(j)}, this, changeQuickRedirect, false, 471, new Class[]{String.class, Long.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        this.m.removeMessages(1);
        Message messageObtainMessage = this.m.obtainMessage(1);
        messageObtainMessage.obj = str;
        this.m.sendMessageDelayed(messageObtainMessage, j);
        Logger.d(MiAntiSDK.a, str + " report after " + j);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void a(boolean z, boolean z2) {
        String str;
        Object[] objArr = {new Byte(z ? (byte) 1 : (byte) 0), new Byte(z2 ? (byte) 1 : (byte) 0)};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Boolean.TYPE;
        if (PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 466, new Class[]{cls, cls}, Void.TYPE).isSupported) {
            return;
        }
        if (z2 && !TextUtils.isEmpty(this.o) && this.m.hasMessages(1)) {
            ReportResult reportResult = this.q.get(this.o);
            if (reportResult != null) {
                Object[] objArr2 = SystemClock.elapsedRealtime() - this.r < 60000;
                boolean z3 = reportResult.b() - 300000 <= 60000 || reportResult.b() - 600000 <= 60000 || reportResult.b() - 1200000 <= 60000;
                if (!objArr2 == true || z3) {
                    Message messageObtainMessage = this.m.obtainMessage(2);
                    messageObtainMessage.arg1 = z ? 1 : 0;
                    messageObtainMessage.obj = this.o;
                    messageObtainMessage.sendToTarget();
                    str = " send MESSAGE_LAST_REPORT";
                } else {
                    this.q.remove(this.o);
                    str = "foreground time too short, do not send last";
                }
            } else {
                this.q.remove(this.o);
                str = "no success report, do not send last";
            }
            Logger.i(MiAntiSDK.a, str);
        }
        this.m.removeMessages(1);
        this.n.removeMessages(3);
        this.o = null;
    }

    private void b(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 470, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        a(str, this.k.nextInt(60000) + 300000);
    }

    @Override // com.xiaomi.gamecenter.sdk.anti.core.reporter.b
    public void a() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 467, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        this.m.removeCallbacksAndMessages(null);
        this.l.quit();
        this.n.removeCallbacksAndMessages(null);
        this.p.shutdown();
    }

    @Override // com.xiaomi.gamecenter.sdk.anti.core.reporter.b
    public void a(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 463, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        a(str, false);
    }

    public void a(String str, boolean z) {
        if (PatchProxy.proxy(new Object[]{str, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 464, new Class[]{String.class, Boolean.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        long j = this.r;
        if (j == 0 || jElapsedRealtime - j >= 200) {
            this.r = jElapsedRealtime;
            UserInfo userInfoK = d.a().k();
            if (userInfoK == null || userInfoK.e()) {
                return;
            }
            this.o = str;
            Logger.i(MiAntiSDK.a, str + " startReport");
            a(str, z ? 0L : 5000L);
        }
    }

    @Override // com.xiaomi.gamecenter.sdk.anti.core.reporter.b
    public void a(boolean z) {
        if (PatchProxy.proxy(new Object[]{new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 465, new Class[]{Boolean.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        Logger.i(MiAntiSDK.a, this.o + " stopReport");
        if (MiAntiConstants.b) {
            a(z, true);
        }
    }

    @Override // android.os.Handler.Callback
    public boolean handleMessage(Message message) {
        ExecutorService executorService;
        Runnable reportTask;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{message}, this, changeQuickRedirect, false, 468, new Class[]{Message.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        int i2 = message.what;
        if (i2 != 1) {
            if (i2 != 2) {
                if (i2 != 3 || TextUtils.isEmpty(this.o)) {
                    return true;
                }
                if (d.a().g() == null) {
                    throw new IllegalStateException("should call MiAntiSDK.init first");
                }
                ReportResult reportResult = (ReportResult) message.obj;
                if (TextUtils.equals(this.o, reportResult.i())) {
                    d.a().g().a(reportResult.i(), MiAntiState.fromInt(message.arg1), reportResult);
                }
                return true;
            }
            Logger.i(MiAntiSDK.a, ((String) message.obj) + " send last report");
            executorService = this.p;
            reportTask = new LastReportTask((String) message.obj, message.arg1 == 1);
        } else {
            if (TextUtils.isEmpty(this.o)) {
                return true;
            }
            executorService = this.p;
            reportTask = new ReportTask((String) message.obj);
        }
        executorService.execute(reportTask);
        return true;
    }
}
