package com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow;

import android.R;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.NativeActivity;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.graphics.drawable.AnimationDrawable;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;
import android.widget.Toast;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.SDKAccountUtil;
import com.xiaomi.gamecenter.sdk.anti.MiAntiSDK;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.entry.MiAppInfo;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackEventBean;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatView;
import com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuInfo;
import com.xiaomi.gamecenter.sdk.ui.mifloat.message.MiMsgManager;
import com.xiaomi.gamecenter.sdk.ui.mifloat.report.MiFloatDataReport;
import com.xiaomi.gamecenter.sdk.ui.mifloat.utils.MiFloatPosition;
import com.xiaomi.gamecenter.sdk.ui.mifloat.utils.d;
import com.xiaomi.gamecenter.sdk.ui.mifloat.utils.e;
import com.xiaomi.gamecenter.sdk.ui.notice.utils.ResourceUtil;
import com.xiaomi.gamecenter.sdk.utils.HyUtils;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;
import com.xiaomi.onetrack.util.aa;
import java.util.List;
import java.util.concurrent.ConcurrentLinkedQueue;

/* JADX INFO: loaded from: classes3.dex */
public class MiFloatManager {
    private static final int A = 1009;
    private static final int B = 1010;
    private static final int C = 1011;
    public static final int MSG_DISABLE_ICON = 1003;
    public static final int MSG_MOVE_TO_EDGE = 1000;
    public static final int MSG_MOVE_TO_EDGE_WITH_ANIM = 1012;
    private static final String b = Logger.DEF_TAG + ".MiFloatManager";
    private static final int c = 5000;
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static final int d = 1000;
    private static final int e = 1000;
    private static final int f = 3000;
    private static final int g = 100;
    private static final int h = 3000;
    public static MiFloatView mFloatView = null;
    private static MiFloatManager u = null;
    private static final int w = 1001;
    private static final int x = 1002;
    private static final int y = 1007;
    private static final int z = 1008;
    private View H;
    private long i;
    private float j;
    private float k;
    private float l;
    private ConcurrentLinkedQueue<Long> m;
    private View n;
    private Context o;
    private FrameLayout p;
    private SensorManager q;
    private MiFloatMaskView r;
    private View s;
    private View t;
    public final com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.a a = new com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.a();
    private MiFloatHandler v = new MiFloatHandler(Looper.getMainLooper());
    private SensorEventListener D = new SensorEventListener() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.1
        public static ChangeQuickRedirect changeQuickRedirect;

        @Override // android.hardware.SensorEventListener
        public void onAccuracyChanged(Sensor sensor, int i) {
        }

        @Override // android.hardware.SensorEventListener
        public void onSensorChanged(SensorEvent sensorEvent) {
            if (!PatchProxy.proxy(new Object[]{sensorEvent}, this, changeQuickRedirect, false, 1440, new Class[]{SensorEvent.class}, Void.TYPE).isSupported && sensorEvent.sensor.getType() == 1) {
                long jCurrentTimeMillis = System.currentTimeMillis();
                long j = jCurrentTimeMillis - MiFloatManager.this.i;
                if (j < 100) {
                    return;
                }
                if (MiFloatManager.this.m == null) {
                    MiFloatManager.this.m = new ConcurrentLinkedQueue();
                }
                MiFloatManager.this.i = jCurrentTimeMillis;
                float f2 = sensorEvent.values[0];
                float f3 = sensorEvent.values[1];
                float f4 = f2 - MiFloatManager.this.j;
                float f5 = f3 - MiFloatManager.this.k;
                MiFloatManager.this.j = f2;
                MiFloatManager.this.k = f3;
                if (Math.abs((int) (((f4 + f5) / j) * 10000.0f)) > 3000) {
                    MiFloatManager.this.m.add(Long.valueOf(jCurrentTimeMillis));
                    if (MiFloatManager.this.m.size() <= 4 || jCurrentTimeMillis - ((Long) MiFloatManager.this.m.poll()).longValue() >= 5000 || MiFloatManager.this.o == null) {
                        return;
                    }
                    MiFloatManager.this.v.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.1.1
                        public static ChangeQuickRedirect changeQuickRedirect;

                        @Override // java.lang.Runnable
                        public void run() {
                            MiAppInfo miAppInfo;
                            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1441, new Class[0], Void.TYPE).isSupported || !com.xiaomi.gamecenter.sdk.ui.mifloat.utils.c.e(MiFloatManager.this.o) || (miAppInfo = MiCommplatform.getInstance().getMiAppInfo()) == null) {
                                return;
                            }
                            MiFloatMenuInfo miFloatMenuInfoA = com.xiaomi.gamecenter.sdk.ui.mifloat.utils.c.a(miAppInfo.getAppId());
                            Logger.d(MiFloatManager.b, "menuinfo " + miFloatMenuInfoA);
                            if (miFloatMenuInfoA == null || miFloatMenuInfoA.a() == null || miFloatMenuInfoA.a().isEmpty()) {
                                return;
                            }
                            com.xiaomi.gamecenter.sdk.ui.mifloat.menu.a.a().a(miFloatMenuInfoA);
                            com.xiaomi.gamecenter.sdk.ui.mifloat.utils.c.d(MiFloatManager.this.o);
                            com.xiaomi.gamecenter.sdk.ui.mifloat.utils.c.b(MiFloatManager.this.o);
                            MiFloatManager.this.c();
                        }
                    });
                }
            }
        }
    };
    private b E = new b() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.12
        public static ChangeQuickRedirect changeQuickRedirect;

        @Override // com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.b
        public void a() {
            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1457, new Class[0], Void.TYPE).isSupported) {
                return;
            }
            if (MiFloatManager.this.s != null && MiFloatManager.this.s.isShown()) {
                MiFloatManager.this.j();
            }
            MiFloatManager.i(MiFloatManager.this);
            MiFloatManager.l(MiFloatManager.this);
            MiFloatManager.mFloatView.setVisibility(0);
            MiFloatManager.this.v.removeMessages(1003);
            MiFloatManager.this.v.removeMessages(1001);
            MiFloatManager.mFloatView.e();
        }

        @Override // com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.b
        public void a(int i, int i2) {
            Object[] objArr = {new Integer(i), new Integer(i2)};
            ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
            Class cls = Integer.TYPE;
            if (PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 1461, new Class[]{cls, cls}, Void.TYPE).isSupported) {
                return;
            }
            Logger.d(MiFloatManager.b, "savePosition " + i + aa.b + i2);
            MiFloatPosition miFloatPosition = new MiFloatPosition();
            miFloatPosition.a(i);
            miFloatPosition.b(i2);
            com.xiaomi.gamecenter.sdk.ui.mifloat.utils.c.a(MiFloatManager.this.o, miFloatPosition);
        }

        @Override // com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.b
        public void b() {
            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1458, new Class[0], Void.TYPE).isSupported) {
                return;
            }
            MiFloatManager.this.v.removeMessages(1001);
            if (MiFloatManager.mFloatView.b == MiFloatView.STATUS.LEFT_HIDE) {
                MiFloatManager.mFloatView.e();
                MiFloatManager.mFloatView.h();
            } else if (MiFloatManager.mFloatView.b == MiFloatView.STATUS.RIGHT_HIDE) {
                MiFloatManager.mFloatView.e();
                MiFloatManager.mFloatView.j();
            }
        }

        @Override // com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.b
        public void c() {
            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1459, new Class[0], Void.TYPE).isSupported) {
                return;
            }
            MiFloatManager.j(MiFloatManager.this);
            if (MiFloatManager.mFloatView.b != MiFloatView.STATUS.NORMAL && MiFloatManager.mFloatView.b != MiFloatView.STATUS.DISABLE) {
                MiFloatManager.this.v.removeMessages(1002);
                MiFloatManager.this.v.sendEmptyMessage(1011);
                return;
            }
            MiFloatManager.this.v.removeMessages(1003);
            MiFloatManager.this.v.removeMessages(1001);
            if (MiFloatManager.this.s == null || !MiFloatManager.this.s.isShown()) {
                MiFloatManager.k(MiFloatManager.this);
            } else {
                MiFloatManager.this.j();
            }
        }

        @Override // com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.b
        public void d() {
            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1460, new Class[0], Void.TYPE).isSupported) {
                return;
            }
            Logger.d(MiFloatManager.b, "onRelease");
            MiFloatManager.l(MiFloatManager.this);
            MiFloatManager.j(MiFloatManager.this);
            if (MiFloatManager.m(MiFloatManager.this)) {
                if (com.xiaomi.gamecenter.sdk.ui.mifloat.utils.c.g(MiFloatManager.this.o)) {
                    if (Client.d()) {
                        MiFloatManager.n(MiFloatManager.this);
                        return;
                    } else {
                        MiFloatManager.o(MiFloatManager.this);
                        return;
                    }
                }
                MiFloatManager.mFloatView.setClickable(false);
                MiFloatManager.mFloatView.setEnabled(false);
                MiFloatManager.mFloatView.b = MiFloatView.STATUS.NOTHING_CAN_DO;
                if (Client.d()) {
                    MiFloatManager.p(MiFloatManager.this);
                } else {
                    MiFloatManager.q(MiFloatManager.this);
                }
            }
        }

        @Override // com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.b
        public void e() {
            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1462, new Class[0], Void.TYPE).isSupported) {
                return;
            }
            if (MiFloatManager.this.s == null || !MiFloatManager.this.s.isShown()) {
                MiFloatManager.this.v.removeMessages(1003);
                MiFloatManager.this.v.sendEmptyMessageDelayed(1003, com.alipay.sdk.m.u.b.a);
            }
        }
    };
    private boolean F = false;
    private boolean G = false;
    private boolean I = false;

    /* JADX INFO: renamed from: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager$5, reason: invalid class name */
    public class AnonymousClass5 implements Runnable {
        public static ChangeQuickRedirect changeQuickRedirect;

        AnonymousClass5() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1445, new Class[0], Void.TYPE).isSupported) {
                return;
            }
            try {
                if (MiFloatManager.this.H == null) {
                    MiFloatManager miFloatManager = MiFloatManager.this;
                    miFloatManager.H = LayoutInflater.from(miFloatManager.o).inflate(ResourceUtils.f(MiFloatManager.this.o, "mio_float_window_close"), (ViewGroup) null);
                }
                e.a(MiFloatManager.this.H);
                final View view = new View(MiFloatManager.this.o);
                view.setLayoutParams(new ViewGroup.LayoutParams(-1, -1));
                view.setBackgroundResource(ResourceUtils.h(MiFloatManager.this.o, "text_color_black_40"));
                view.setOnTouchListener(new View.OnTouchListener() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.5.1
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // android.view.View.OnTouchListener
                    public boolean onTouch(View view2, MotionEvent motionEvent) {
                        return true;
                    }
                });
                MiFloatManager.this.p.addView(view);
                MiFloatManager.this.p.addView(MiFloatManager.this.H);
                final CheckBox checkBox = (CheckBox) MiFloatManager.this.H.findViewById(ResourceUtils.d(MiFloatManager.this.o, "cb_check"));
                checkBox.setChecked(false);
                checkBox.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.5.2
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                    }
                });
                MiFloatManager.this.H.findViewById(ResourceUtils.d(MiFloatManager.this.o, "btn_cancel")).setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.5.3
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                        if (PatchProxy.proxy(new Object[]{view2}, this, changeQuickRedirect, false, 1446, new Class[]{View.class}, Void.TYPE).isSupported) {
                            return;
                        }
                        MiFloatManager.mFloatView.setEnabled(true);
                        MiFloatManager.mFloatView.setClickable(true);
                        MiFloatManager.mFloatView.b = MiFloatView.STATUS.NORMAL;
                        MiFloatManager.l(MiFloatManager.this);
                        e.a(MiFloatManager.this.H);
                        e.a(view);
                    }
                });
                MiFloatManager.this.H.findViewById(ResourceUtils.d(MiFloatManager.this.o, "btn_hide")).setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.5.4
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                        if (PatchProxy.proxy(new Object[]{view2}, this, changeQuickRedirect, false, 1447, new Class[]{View.class}, Void.TYPE).isSupported) {
                            return;
                        }
                        MiFloatManager.a(MiFloatManager.this, MiAntiSDK.f(), new a() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.5.4.1
                            public static ChangeQuickRedirect changeQuickRedirect;

                            @Override // com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.a
                            public void a() {
                                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1448, new Class[0], Void.TYPE).isSupported) {
                                    return;
                                }
                                MiFloatManager.mFloatView.setEnabled(true);
                                MiFloatManager.mFloatView.setClickable(true);
                                MiFloatManager.mFloatView.b = MiFloatView.STATUS.NORMAL;
                                MiFloatManager.o(MiFloatManager.this);
                                e.a(MiFloatManager.this.H);
                                e.a(view);
                                if (checkBox.isChecked()) {
                                    com.xiaomi.gamecenter.sdk.ui.mifloat.utils.c.f(MiFloatManager.this.o);
                                }
                            }
                        });
                    }
                });
                ImageView imageView = (ImageView) MiFloatManager.this.H.findViewById(ResourceUtils.d(MiFloatManager.this.o, "animation_shake"));
                imageView.setImageResource(ResourceUtils.c(MiFloatManager.this.o, "animlist_shake"));
                ((AnimationDrawable) imageView.getDrawable()).start();
                MiFloatManager.this.v.removeMessages(1000);
                MiFloatManager.this.v.removeMessages(1012);
            } catch (Exception unused) {
            }
        }
    }

    public class MiFloatHandler extends Handler {
        public static ChangeQuickRedirect changeQuickRedirect;

        public MiFloatHandler(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            if (PatchProxy.proxy(new Object[]{message}, this, changeQuickRedirect, false, 1473, new Class[]{Message.class}, Void.TYPE).isSupported) {
                return;
            }
            switch (message.what) {
                case 1000:
                    if (MiFloatManager.mFloatView != null && !MiFloatManager.mFloatView.a()) {
                        MiFloatManager.mFloatView.d();
                        if (MiFloatManager.this.s == null || !MiFloatManager.this.s.isShown()) {
                            MiFloatManager.this.v.sendEmptyMessageDelayed(1003, com.alipay.sdk.m.u.b.a);
                        }
                        Logger.d(MiFloatManager.b, "MSG_MOVE_TO_EDGE");
                        break;
                    }
                    break;
                case 1001:
                    if (MiFloatManager.mFloatView != null && !MiFloatManager.mFloatView.a() && !MiFloatManager.this.I) {
                        if (MiFloatManager.mFloatView.l()) {
                            MiFloatManager.mFloatView.g();
                        } else if (MiFloatManager.mFloatView.m()) {
                            MiFloatManager.mFloatView.i();
                        }
                        Logger.d(MiFloatManager.b, "MSG_HIDE_TO_EDGE " + MiFloatManager.mFloatView.b);
                        break;
                    }
                    break;
                case 1002:
                    MiFloatManager.mFloatView.k();
                    if (MiFloatManager.this.s == null || !MiFloatManager.this.s.isShown()) {
                        MiFloatManager.this.v.sendEmptyMessageDelayed(1003, com.alipay.sdk.m.u.b.a);
                    }
                    Logger.d(MiFloatManager.b, "MSG_APPEAR_FROM_EDGE " + MiFloatManager.mFloatView.b);
                    break;
                case 1003:
                    MiFloatManager.mFloatView.f();
                    MiFloatManager.this.v.sendEmptyMessageDelayed(1001, 1000L);
                    break;
                case 1007:
                    MiFloatManager.i(MiFloatManager.this);
                    Logger.d(MiFloatManager.b, "MSG_SHOW_MASK");
                    break;
                case 1008:
                    if (MiFloatManager.mFloatView != null && !MiFloatManager.mFloatView.a()) {
                        MiFloatManager.j(MiFloatManager.this);
                        Logger.d(MiFloatManager.b, "MSG_HIDE_MASK");
                        break;
                    }
                    break;
                case 1009:
                    if (MiFloatManager.mFloatView != null && !MiFloatManager.mFloatView.a()) {
                        MiFloatManager.mFloatView.b();
                        Logger.d(MiFloatManager.b, "MSG_MOVE_TO_LEFT_EDGE");
                        break;
                    }
                    break;
                case 1010:
                    if (MiFloatManager.mFloatView != null && !MiFloatManager.mFloatView.a()) {
                        MiFloatManager.mFloatView.c();
                        Logger.d(MiFloatManager.b, "MSG_MOVE_TO_RIGHT_EDGE");
                        break;
                    }
                    break;
                case 1011:
                    MiFloatManager.mFloatView.k();
                    MiFloatManager.k(MiFloatManager.this);
                    break;
                case 1012:
                    if (MiFloatManager.mFloatView != null && !MiFloatManager.mFloatView.a()) {
                        MiFloatManager.mFloatView.a(MiFloatManager.mFloatView.getFloatX(), MiFloatManager.mFloatView.getFloatY());
                        Logger.d(MiFloatManager.b, "MSG_MOVE_TO_EDGE_WITH_ANIM");
                        break;
                    }
                    break;
            }
        }
    }

    public interface a {
        void a();
    }

    private MiFloatManager() {
    }

    private void a(Context context, final a aVar) {
        if (PatchProxy.proxy(new Object[]{context, aVar}, this, changeQuickRedirect, false, 1427, new Class[]{Context.class, a.class}, Void.TYPE).isSupported) {
            return;
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        View viewInflate = LayoutInflater.from(context).inflate(ResourceUtil.a(context, "mio_dialog_sensor_request"), (ViewGroup) null);
        TextView textView = (TextView) viewInflate.findViewById(ResourceUtil.e(context, "permission_cancel"));
        TextView textView2 = (TextView) viewInflate.findViewById(ResourceUtil.e(context, "permission_ok"));
        final AlertDialog alertDialogCreate = builder.create();
        alertDialogCreate.setCancelable(false);
        alertDialogCreate.show();
        alertDialogCreate.getWindow().setContentView(viewInflate);
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.11
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1456, new Class[]{View.class}, Void.TYPE).isSupported) {
                    return;
                }
                SharedPreferences.Editor editorEdit = MiFloatManager.this.o.getSharedPreferences("sensor_key", 0).edit();
                editorEdit.putBoolean("sensorOK", false);
                editorEdit.apply();
                if (MiFloatManager.this.q != null) {
                    MiFloatManager.this.q.unregisterListener(MiFloatManager.this.D);
                }
                alertDialogCreate.dismiss();
                a aVar2 = aVar;
                if (aVar2 != null) {
                    aVar2.a();
                }
            }
        });
        textView2.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.13
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                String str;
                if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1463, new Class[]{View.class}, Void.TYPE).isSupported) {
                    return;
                }
                alertDialogCreate.dismiss();
                MiFloatManager miFloatManager = MiFloatManager.this;
                miFloatManager.q = (SensorManager) miFloatManager.o.getSystemService("sensor");
                if (MiFloatManager.this.q != null) {
                    List<Sensor> sensorList = MiFloatManager.this.q.getSensorList(1);
                    if (sensorList == null) {
                        str = "sensors is null";
                    } else if (sensorList.size() != 0) {
                        str = "mSensorManager.registerListener " + MiFloatManager.this.q.registerListener(MiFloatManager.this.D, sensorList.get(0), 2);
                    } else {
                        str = "sensors list is empty";
                    }
                    Logger.e(str);
                }
                SharedPreferences.Editor editorEdit = MiFloatManager.this.o.getSharedPreferences("sensor_key", 0).edit();
                editorEdit.putBoolean("sensorOK", true);
                editorEdit.apply();
                a aVar2 = aVar;
                if (aVar2 != null) {
                    aVar2.a();
                }
            }
        });
    }

    static /* synthetic */ void a(MiFloatManager miFloatManager, Context context) {
        if (PatchProxy.proxy(new Object[]{miFloatManager, context}, null, changeQuickRedirect, true, 1437, new Class[]{MiFloatManager.class, Context.class}, Void.TYPE).isSupported) {
            return;
        }
        miFloatManager.c(context);
    }

    static /* synthetic */ void a(MiFloatManager miFloatManager, Context context, a aVar) {
        if (PatchProxy.proxy(new Object[]{miFloatManager, context, aVar}, null, changeQuickRedirect, true, 1439, new Class[]{MiFloatManager.class, Context.class, a.class}, Void.TYPE).isSupported) {
            return;
        }
        miFloatManager.a(context, aVar);
    }

    private void a(final MiFloatView miFloatView, final View view) {
        if (PatchProxy.proxy(new Object[]{miFloatView, view}, this, changeQuickRedirect, false, 1422, new Class[]{MiFloatView.class, View.class}, Void.TYPE).isSupported || miFloatView == null || view == null) {
            return;
        }
        this.v.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.7
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1452, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                try {
                    MiFloatManager.this.v.removeMessages(1000);
                    MiFloatManager.this.v.removeMessages(1012);
                    MiFloatManager.this.v.removeMessages(1001);
                    MiFloatManager.this.v.sendEmptyMessage(1000);
                    int iF = com.xiaomi.gamecenter.sdk.ui.mifloat.menu.a.a().f();
                    int iE = com.xiaomi.gamecenter.sdk.ui.mifloat.menu.a.a().e();
                    miFloatView.o();
                    miFloatView.e();
                    int floatX = miFloatView.getFloatX();
                    int floatY = miFloatView.getFloatY();
                    int floatWidth = miFloatView.getFloatWidth();
                    miFloatView.getFloatHeight();
                    int i = MiFloatManager.this.a.a;
                    int i2 = MiFloatManager.this.a.b;
                    if (floatX + (floatWidth / 2) >= i / 2 || miFloatView.m()) {
                        floatWidth = (i - floatWidth) - iF;
                    }
                    if (i2 <= floatY + iE) {
                        floatY = i2 - iE;
                    }
                    e.a(view);
                    FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(iF, iE);
                    layoutParams.leftMargin = floatWidth;
                    layoutParams.topMargin = floatY;
                    Logger.d(MiFloatManager.b, "show float menu x = " + floatWidth + ",y = " + floatY);
                    e.a(MiFloatManager.this.t);
                    e.a(view);
                    MiFloatManager.this.p.addView(MiFloatManager.this.t);
                    MiFloatManager.this.p.addView(view, layoutParams);
                    MiFloatManager.this.I = true;
                    MiFloatManager.mFloatView.o();
                    MiFloatDataReport.b();
                } catch (Exception unused) {
                }
            }
        });
    }

    private void c(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 1404, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        int iA = d.a(context);
        int iB = d.b(context);
        boolean zM = d.m(context);
        boolean zN = d.n(context);
        boolean zH = d.h(context);
        String str = b;
        Logger.d(str, "initScreenParams start-----------");
        Logger.d(str, " screenWidth " + iA + ",screenHeight " + iB);
        Logger.d(str, "isHideNav " + zM + ",isNotchScreen " + zN + ",hasStatusBar " + zH);
        StringBuilder sb = new StringBuilder("ScreenUtils.getStatusBarHeight(activity) ");
        sb.append(d.i(context));
        Logger.d(str, sb.toString());
        StringBuilder sb2 = new StringBuilder("ScreenUtils.getNavigationBarHeight(activity) ");
        sb2.append(d.d(context));
        Logger.d(str, sb2.toString());
        if (this.p != null) {
            Logger.d(str, "contentView.getMeasuredHeight() " + this.p.getMeasuredHeight());
            Logger.d(str, "contentView.getMeasuredWidth() " + this.p.getMeasuredWidth());
        }
        int i = (zN || zH) ? d.i(context) : 0;
        int iD = d.d(context);
        this.a.a = iA;
        this.a.b = iB;
        if (d.j(context)) {
            this.a.a -= i;
            if (!zM) {
                this.a.a -= iD;
            }
        } else {
            this.a.b -= i;
            this.a.b -= iD;
        }
        Logger.d(str, "miFloatLayoutParams " + this.a);
        int iG = ResourceUtils.g(context, "float_window_width");
        int iG2 = ResourceUtils.g(context, "float_window_height");
        this.a.c = context.getResources().getDimensionPixelSize(iG);
        this.a.d = context.getResources().getDimensionPixelSize(iG2);
        Logger.d(str, "initScreenParams end-----------");
    }

    public static MiFloatManager getInstance() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1399, new Class[0], MiFloatManager.class);
        if (patchProxyResultProxy.isSupported) {
            return (MiFloatManager) patchProxyResultProxy.result;
        }
        if (u == null) {
            synchronized (MiFloatManager.class) {
                if (u == null) {
                    u = new MiFloatManager();
                }
            }
        }
        return u;
    }

    static /* synthetic */ void i(MiFloatManager miFloatManager) {
        if (PatchProxy.proxy(new Object[]{miFloatManager}, null, changeQuickRedirect, true, 1428, new Class[]{MiFloatManager.class}, Void.TYPE).isSupported) {
            return;
        }
        miFloatManager.o();
    }

    static /* synthetic */ void j(MiFloatManager miFloatManager) {
        if (PatchProxy.proxy(new Object[]{miFloatManager}, null, changeQuickRedirect, true, 1429, new Class[]{MiFloatManager.class}, Void.TYPE).isSupported) {
            return;
        }
        miFloatManager.p();
    }

    static /* synthetic */ void k(MiFloatManager miFloatManager) {
        if (PatchProxy.proxy(new Object[]{miFloatManager}, null, changeQuickRedirect, true, 1430, new Class[]{MiFloatManager.class}, Void.TYPE).isSupported) {
            return;
        }
        miFloatManager.w();
    }

    static /* synthetic */ void l(MiFloatManager miFloatManager) {
        if (PatchProxy.proxy(new Object[]{miFloatManager}, null, changeQuickRedirect, true, 1431, new Class[]{MiFloatManager.class}, Void.TYPE).isSupported) {
            return;
        }
        miFloatManager.n();
    }

    static /* synthetic */ boolean m(MiFloatManager miFloatManager) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{miFloatManager}, null, changeQuickRedirect, true, 1432, new Class[]{MiFloatManager.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : miFloatManager.q();
    }

    private void n() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1406, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        this.v.removeMessages(1000);
        this.v.removeMessages(1012);
        this.v.sendEmptyMessageDelayed(1012, 100L);
    }

    static /* synthetic */ void n(MiFloatManager miFloatManager) {
        if (PatchProxy.proxy(new Object[]{miFloatManager}, null, changeQuickRedirect, true, 1433, new Class[]{MiFloatManager.class}, Void.TYPE).isSupported) {
            return;
        }
        miFloatManager.u();
    }

    private void o() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1413, new Class[0], Void.TYPE).isSupported || this.p == null || this.r == null) {
            return;
        }
        this.v.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.3
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1443, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                try {
                    MiFloatManager.this.p.removeView(MiFloatManager.this.r);
                    ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(MiFloatManager.this.a.a, MiFloatManager.this.a.b);
                    if (MiFloatManager.this.r.getParent() != null) {
                        Logger.e(MiFloatManager.b, "hahahahah");
                    }
                    MiFloatManager.this.p.addView(MiFloatManager.this.r, layoutParams);
                    MiFloatManager.this.r.setFloatTipViewStatus(MiFloatManager.m(MiFloatManager.this));
                    MiFloatManager.this.v.removeMessages(1008);
                    MiFloatManager.this.v.sendEmptyMessageDelayed(1008, 500L);
                } catch (Exception unused) {
                }
            }
        });
    }

    static /* synthetic */ void o(MiFloatManager miFloatManager) {
        if (PatchProxy.proxy(new Object[]{miFloatManager}, null, changeQuickRedirect, true, 1434, new Class[]{MiFloatManager.class}, Void.TYPE).isSupported) {
            return;
        }
        miFloatManager.t();
    }

    private void p() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1414, new Class[0], Void.TYPE).isSupported || this.p == null || this.r == null) {
            return;
        }
        this.v.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.4
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1444, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                e.a(MiFloatManager.this.r);
            }
        });
    }

    static /* synthetic */ void p(MiFloatManager miFloatManager) {
        if (PatchProxy.proxy(new Object[]{miFloatManager}, null, changeQuickRedirect, true, 1435, new Class[]{MiFloatManager.class}, Void.TYPE).isSupported) {
            return;
        }
        miFloatManager.s();
    }

    static /* synthetic */ void q(MiFloatManager miFloatManager) {
        if (PatchProxy.proxy(new Object[]{miFloatManager}, null, changeQuickRedirect, true, 1436, new Class[]{MiFloatManager.class}, Void.TYPE).isSupported) {
            return;
        }
        miFloatManager.r();
    }

    private boolean q() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1415, new Class[0], Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        MiFloatView miFloatView = mFloatView;
        if (miFloatView == null || this.p == null) {
            return false;
        }
        int floatX = miFloatView.getFloatX();
        int floatY = mFloatView.getFloatY();
        int floatHeight = mFloatView.getFloatHeight();
        int floatWidth = mFloatView.getFloatWidth();
        int iA = this.r.a();
        int iB = this.r.b();
        int iG = ResourceUtils.g(this.o, "view_dimen_126");
        ResourceUtils.g(this.o, "view_dimen_164");
        return floatY + floatHeight > (this.a.b - this.r.getMaskHeight()) + this.o.getResources().getDimensionPixelSize(iG) && floatWidth + floatX > iA && floatX < iB;
    }

    private void r() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1416, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        this.v.post(new AnonymousClass5());
    }

    private void s() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1417, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        this.v.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.6
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1449, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                try {
                    if (MiFloatManager.this.H == null) {
                        MiFloatManager miFloatManager = MiFloatManager.this;
                        miFloatManager.H = LayoutInflater.from(miFloatManager.o).inflate(ResourceUtils.f(MiFloatManager.this.o, "mio_float_window_close_no_sensor"), (ViewGroup) null);
                    }
                    e.a(MiFloatManager.this.H);
                    final View view = new View(MiFloatManager.this.o);
                    view.setLayoutParams(new ViewGroup.LayoutParams(-1, -1));
                    view.setBackgroundResource(ResourceUtils.h(MiFloatManager.this.o, "text_color_black_40"));
                    view.setOnTouchListener(new View.OnTouchListener() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.6.1
                        public static ChangeQuickRedirect changeQuickRedirect;

                        @Override // android.view.View.OnTouchListener
                        public boolean onTouch(View view2, MotionEvent motionEvent) {
                            return true;
                        }
                    });
                    MiFloatManager.this.p.addView(view);
                    MiFloatManager.this.p.addView(MiFloatManager.this.H);
                    final CheckBox checkBox = (CheckBox) MiFloatManager.this.H.findViewById(ResourceUtils.d(MiFloatManager.this.o, "cb_check"));
                    checkBox.setChecked(false);
                    checkBox.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.6.2
                        public static ChangeQuickRedirect changeQuickRedirect;

                        @Override // android.view.View.OnClickListener
                        public void onClick(View view2) {
                        }
                    });
                    MiFloatManager.this.H.findViewById(ResourceUtils.d(MiFloatManager.this.o, "btn_cancel")).setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.6.3
                        public static ChangeQuickRedirect changeQuickRedirect;

                        @Override // android.view.View.OnClickListener
                        public void onClick(View view2) {
                            if (PatchProxy.proxy(new Object[]{view2}, this, changeQuickRedirect, false, 1450, new Class[]{View.class}, Void.TYPE).isSupported) {
                                return;
                            }
                            MiFloatManager.mFloatView.setEnabled(true);
                            MiFloatManager.mFloatView.setClickable(true);
                            MiFloatManager.mFloatView.b = MiFloatView.STATUS.NORMAL;
                            MiFloatManager.l(MiFloatManager.this);
                            e.a(MiFloatManager.this.H);
                            e.a(view);
                        }
                    });
                    MiFloatManager.this.H.findViewById(ResourceUtils.d(MiFloatManager.this.o, "btn_hide")).setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.6.4
                        public static ChangeQuickRedirect changeQuickRedirect;

                        @Override // android.view.View.OnClickListener
                        public void onClick(View view2) {
                            if (PatchProxy.proxy(new Object[]{view2}, this, changeQuickRedirect, false, 1451, new Class[]{View.class}, Void.TYPE).isSupported) {
                                return;
                            }
                            MiFloatManager.mFloatView.b = MiFloatView.STATUS.NORMAL;
                            MiFloatManager.n(MiFloatManager.this);
                            e.a(MiFloatManager.this.H);
                            e.a(view);
                            if (checkBox.isChecked()) {
                                com.xiaomi.gamecenter.sdk.ui.mifloat.utils.c.f(MiFloatManager.this.o);
                            }
                            DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.gG).build());
                        }
                    });
                    MiFloatManager.this.v.removeMessages(1000);
                    MiFloatManager.this.v.removeMessages(1012);
                } catch (Exception unused) {
                }
            }
        });
    }

    static /* synthetic */ void s(MiFloatManager miFloatManager) {
        if (PatchProxy.proxy(new Object[]{miFloatManager}, null, changeQuickRedirect, true, 1438, new Class[]{MiFloatManager.class}, Void.TYPE).isSupported) {
            return;
        }
        miFloatManager.v();
    }

    private void t() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1418, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        com.xiaomi.gamecenter.sdk.ui.mifloat.utils.c.c(this.o);
        e();
        MiFloatDataReport.d();
    }

    private void u() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1419, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        e();
        MiFloatDataReport.d();
    }

    private void v() {
        FrameLayout frameLayout;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1420, new Class[0], Void.TYPE).isSupported || (frameLayout = this.p) == null || this.s == null || mFloatView == null) {
            return;
        }
        frameLayout.removeView(this.t);
        this.p.removeView(this.s);
        a(mFloatView, this.s);
    }

    private void w() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1421, new Class[0], Void.TYPE).isSupported || this.p == null) {
            return;
        }
        if (this.s == null) {
            this.s = com.xiaomi.gamecenter.sdk.ui.mifloat.menu.a.a().c();
        }
        a(mFloatView, this.s);
    }

    public void a() {
        SensorManager sensorManager;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1401, new Class[0], Void.TYPE).isSupported || (sensorManager = this.q) == null) {
            return;
        }
        sensorManager.unregisterListener(this.D);
    }

    public void a(Activity activity) {
        if (PatchProxy.proxy(new Object[]{activity}, this, changeQuickRedirect, false, 1403, new Class[]{Activity.class}, Void.TYPE).isSupported) {
            return;
        }
        if (this.p != null) {
            e.a(mFloatView);
        }
        if (com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.a()) {
            View decorView = activity.getWindow().getDecorView();
            this.n = decorView;
            FrameLayout frameLayout = (FrameLayout) decorView.findViewById(R.id.content);
            this.p = frameLayout;
            if (frameLayout == null || mFloatView == null || !MiCommplatform.isIsLoggedIn()) {
                return;
            }
            d();
        }
    }

    public void a(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 1400, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        this.o = context;
        b(context);
    }

    public void a(final boolean z2) {
        if (PatchProxy.proxy(new Object[]{new Byte(z2 ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 1423, new Class[]{Boolean.TYPE}, Void.TYPE).isSupported || this.o == null) {
            return;
        }
        this.v.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.8
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1453, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                try {
                    e.a(MiFloatManager.this.t);
                    e.a(MiFloatManager.this.s);
                    MiFloatManager.this.s = null;
                    MiFloatManager.this.I = false;
                    if (z2) {
                        MiFloatManager.l(MiFloatManager.this);
                    }
                    if (MiFloatManager.this.G) {
                        MiFloatManager.mFloatView.n();
                    }
                } catch (Exception e2) {
                    Logger.e(MiFloatManager.b, "dismissFloatMenu error" + Logger.getStackTraceString(e2));
                }
            }
        });
    }

    public void b() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1405, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        MiFloatPosition miFloatPosition = new MiFloatPosition();
        miFloatPosition.a(mFloatView.getFloatX());
        miFloatPosition.b(mFloatView.getFloatY());
        com.xiaomi.gamecenter.sdk.ui.mifloat.utils.c.a(this.o, miFloatPosition);
        Logger.d(b, "savePosition " + miFloatPosition);
    }

    public void b(final Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 1402, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        c(context);
        MiFloatView miFloatView = mFloatView;
        if (miFloatView != null) {
            e.a(miFloatView);
        }
        this.s = null;
        MiFloatPosition miFloatPositionA = com.xiaomi.gamecenter.sdk.ui.mifloat.utils.c.a(this.o);
        mFloatView = new MiFloatView(context, miFloatPositionA.a(), miFloatPositionA.b(), this.a, this.E);
        this.r = new MiFloatMaskView(context);
        mFloatView.a(MiAntiSDK.f());
        if (this.t == null) {
            this.t = new View(this.o);
            this.t.setLayoutParams(new ViewGroup.LayoutParams(-1, -1));
            this.t.setBackgroundResource(R.color.transparent);
        }
        this.t.setOnClickListener(new View.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.14
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1464, new Class[]{View.class}, Void.TYPE).isSupported) {
                    return;
                }
                MiFloatManager.this.j();
            }
        });
        mFloatView.setConfigChangedListener(new c() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.15
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.c
            public void a(int i) {
                if (PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 1466, new Class[]{Integer.TYPE}, Void.TYPE).isSupported) {
                    return;
                }
                Logger.d(MiFloatManager.b, "onHeightChanged start=============");
                Logger.d(MiFloatManager.b, "height " + i);
                int iA = d.a(context);
                int iB = d.b(context);
                Logger.d(MiFloatManager.b, " screenWidth " + iA + ",screenHeight " + iB);
                d.n(context);
                d.h(context);
                int i2 = d.i(context);
                if (d.j(context)) {
                    MiFloatManager.this.a.b = iB;
                } else {
                    MiFloatManager.this.a.b = iB - i2;
                }
                Logger.d(MiFloatManager.b, "miFloatLayoutParams " + MiFloatManager.this.a);
                Logger.d(MiFloatManager.b, "onHeightChanged end=============");
            }

            @Override // com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.c
            public void a(Configuration configuration) {
                MiFloatHandler miFloatHandler;
                int i;
                if (PatchProxy.proxy(new Object[]{configuration}, this, changeQuickRedirect, false, 1465, new Class[]{Configuration.class}, Void.TYPE).isSupported) {
                    return;
                }
                MiFloatManager.a(MiFloatManager.this, context);
                if (MiFloatManager.this.F) {
                    MiFloatManager.this.v.removeMessages(1000);
                    MiFloatManager.this.v.removeMessages(1012);
                    MiFloatManager.this.v.sendEmptyMessage(1002);
                    MiFloatManager.this.v.removeMessages(1003);
                    MiFloatManager.this.v.removeMessages(1001);
                    MiFloatManager.mFloatView.e();
                    if (MiFloatManager.mFloatView.l()) {
                        miFloatHandler = MiFloatManager.this.v;
                        i = 1009;
                    } else {
                        if (MiFloatManager.mFloatView.m()) {
                            miFloatHandler = MiFloatManager.this.v;
                            i = 1010;
                        }
                        MiFloatManager.l(MiFloatManager.this);
                    }
                    miFloatHandler.sendEmptyMessage(i);
                    MiFloatManager.l(MiFloatManager.this);
                }
                if (MiFloatManager.this.I) {
                    MiFloatManager.s(MiFloatManager.this);
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.c
            public void b(int i) {
                int measuredWidth = 0;
                if (PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 1467, new Class[]{Integer.TYPE}, Void.TYPE).isSupported) {
                    return;
                }
                Logger.d(MiFloatManager.b, "onWidthChanged start=============");
                Logger.d(MiFloatManager.b, "width " + i);
                int iA = d.a(context);
                int iB = d.b(context);
                Logger.d(MiFloatManager.b, " screenWidth " + iA + ",screenHeight " + iB);
                if (MiFloatManager.this.p != null) {
                    Logger.d(MiFloatManager.b, "contentView.getMeasuredHeight() " + MiFloatManager.this.p.getMeasuredHeight());
                    Logger.d(MiFloatManager.b, "contentView.getMeasuredWidth() " + MiFloatManager.this.p.getMeasuredWidth());
                    measuredWidth = MiFloatManager.this.p.getMeasuredWidth();
                }
                com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.a aVar = MiFloatManager.this.a;
                if (measuredWidth > 0) {
                    iA = measuredWidth;
                }
                aVar.a = iA;
                Logger.d(MiFloatManager.b, "miFloatLayoutParams " + MiFloatManager.this.a);
                Logger.d(MiFloatManager.b, "onWidthChanged end=============");
            }
        });
    }

    public void c() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1407, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        if (!com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.c(this.o)) {
            Logger.e(b, "This app do not display float.");
            DataCollectFactory.trackPV(new OneTrackEventBean.Builder().curpageName(SDefine.js).curpageEventName(SDefine.jA).curpageEventId(SDefine.ke).build());
        } else {
            if (!MiCommplatform.isIsLoggedIn() || this.p == null || mFloatView == null) {
                return;
            }
            final MiFloatPosition miFloatPositionA = com.xiaomi.gamecenter.sdk.ui.mifloat.utils.c.a(this.o);
            HyUtils.a().submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.16
                public static ChangeQuickRedirect changeQuickRedirect;

                @Override // java.lang.Runnable
                public void run() {
                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1468, new Class[0], Void.TYPE).isSupported) {
                        return;
                    }
                    SDKAccountUtil.b();
                }
            });
            this.v.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.17
                public static ChangeQuickRedirect changeQuickRedirect;

                @Override // java.lang.Runnable
                public void run() {
                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1469, new Class[0], Void.TYPE).isSupported) {
                        return;
                    }
                    try {
                        e.a(MiFloatManager.mFloatView);
                        MiFloatManager.this.v.removeMessages(1003);
                        MiFloatManager.this.v.removeMessages(1001);
                        MiFloatManager.this.v.removeMessages(1012);
                        MiFloatManager.mFloatView.e();
                        MiFloatManager.mFloatView.setVisibility(0);
                        MiFloatManager.mFloatView.clearAnimation();
                        DataCollectFactory.trackPV(new OneTrackEventBean.Builder().curpageName(SDefine.js).curpageEventName(SDefine.jA).curpageEventId(SDefine.kd).build());
                        if (MiFloatManager.this.p.getContext() instanceof NativeActivity) {
                            DataCollectFactory.trackPV(new OneTrackEventBean.Builder().curpageName(SDefine.js).curpageEventName(SDefine.jA).curpageEventId(SDefine.kh).build());
                        }
                        MiFloatManager.this.p.addView(MiFloatManager.mFloatView);
                        MiFloatManager.mFloatView.b(miFloatPositionA.a(), miFloatPositionA.b());
                        MiFloatManager.l(MiFloatManager.this);
                        Logger.d(MiFloatManager.b, "showFloat" + miFloatPositionA);
                        MiFloatManager.this.F = true;
                        MiFloatDataReport.a();
                    } catch (Exception unused) {
                    }
                }
            });
        }
    }

    public void d() {
        FrameLayout frameLayout;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1408, new Class[0], Void.TYPE).isSupported || (frameLayout = this.p) == null) {
            return;
        }
        frameLayout.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.18
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1470, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                try {
                    if (!com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.c(MiFloatManager.this.p.getContext())) {
                        DataCollectFactory.trackPV(new OneTrackEventBean.Builder().curpageName(SDefine.js).curpageEventName(SDefine.jA).curpageEventId(SDefine.ke).build());
                        return;
                    }
                    e.a(MiFloatManager.mFloatView);
                    if (MiFloatManager.this.p.getContext() instanceof NativeActivity) {
                        DataCollectFactory.trackPV(new OneTrackEventBean.Builder().curpageName(SDefine.js).curpageEventName(SDefine.jA).curpageEventId(SDefine.kh).build());
                    }
                    DataCollectFactory.trackPV(new OneTrackEventBean.Builder().curpageName(SDefine.js).curpageEventName(SDefine.jA).curpageEventId(SDefine.kd).build());
                    MiFloatManager.this.p.addView(MiFloatManager.mFloatView);
                } catch (Exception unused) {
                }
            }
        });
    }

    public void e() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1409, new Class[0], Void.TYPE).isSupported || this.o == null) {
            return;
        }
        this.v.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.19
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1471, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                e.a(MiFloatManager.mFloatView);
                Logger.d(MiFloatManager.b, "dismissFloat");
                MiFloatManager.this.F = false;
            }
        });
    }

    public void f() {
        if (!PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1410, new Class[0], Void.TYPE).isSupported && com.xiaomi.gamecenter.sdk.ui.mifloat.utils.c.e(this.o)) {
            com.xiaomi.gamecenter.sdk.ui.mifloat.utils.c.d(this.o);
        }
    }

    public boolean g() {
        return this.F;
    }

    public void h() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1411, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        this.v.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.20
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1472, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                MiFloatManager.this.G = true;
                if (MiFloatManager.this.I) {
                    return;
                }
                MiFloatManager.mFloatView.n();
            }
        });
    }

    public void i() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1412, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        this.v.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.2
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1442, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                MiFloatManager.this.G = false;
                MiFloatManager.mFloatView.o();
            }
        });
    }

    public void j() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1424, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        a(true);
    }

    public void k() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1425, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        try {
            getInstance().e();
            getInstance().j();
            MiMsgManager.a().c();
        } catch (Throwable th) {
            if (this.o == null) {
                Logger.e("请确保调用登录接口前调用MiCommplatform.onMainActivityCreate");
                return;
            }
            Logger.e(b, "dismissOverlay error" + Logger.getStackTraceString(th));
        }
    }

    public void l() {
        String str;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1426, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        try {
            String str2 = b;
            Logger.d(str2, "showMiFloat");
            if (com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.c(this.o)) {
                MiAppInfo miAppInfo = MiCommplatform.getInstance().getMiAppInfo();
                if (miAppInfo == null) {
                    return;
                }
                MiFloatMenuInfo miFloatMenuInfoA = com.xiaomi.gamecenter.sdk.ui.mifloat.utils.c.a(miAppInfo.getAppId());
                Logger.d(str2, "menuinfo " + miFloatMenuInfoA);
                if (miFloatMenuInfoA != null && miFloatMenuInfoA.a() != null && miFloatMenuInfoA.a().size() != 0) {
                    com.xiaomi.gamecenter.sdk.ui.mifloat.menu.a.a().a(miFloatMenuInfoA);
                    MiFloatDataReport.a(new MiAppEntry(miAppInfo));
                    getInstance().f();
                    this.v.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.9
                        public static ChangeQuickRedirect changeQuickRedirect;

                        @Override // java.lang.Runnable
                        public void run() {
                            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1454, new Class[0], Void.TYPE).isSupported) {
                                return;
                            }
                            try {
                                MiFloatManager.getInstance().b(MiFloatManager.this.o);
                                MiFloatManager.getInstance().c();
                            } catch (Throwable th) {
                                Logger.e(MiFloatManager.b, "show float in uithread error" + Logger.getStackTraceString(th));
                            }
                        }
                    });
                    if (DebugUtils.b()) {
                        this.v.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.floatwindow.MiFloatManager.10
                            public static ChangeQuickRedirect changeQuickRedirect;

                            @Override // java.lang.Runnable
                            public void run() {
                                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1455, new Class[0], Void.TYPE).isSupported) {
                                    return;
                                }
                                Toast.makeText(MiFloatManager.this.o, "show mifloat in jar", 1);
                            }
                        });
                        return;
                    }
                    return;
                }
                return;
            }
            k();
            Logger.d(str2, "Do not showMiFloat in sdk.");
            if (!this.o.getSharedPreferences("sensor_key", 0).getBoolean("sensorOK", false) || Client.d()) {
                return;
            }
            SensorManager sensorManager = (SensorManager) this.o.getSystemService("sensor");
            this.q = sensorManager;
            if (sensorManager != null) {
                List<Sensor> sensorList = sensorManager.getSensorList(1);
                if (sensorList == null) {
                    str = "sensors is null";
                } else if (sensorList.size() != 0) {
                    str = "mSensorManager.registerListener " + this.q.registerListener(this.D, sensorList.get(0), 2);
                } else {
                    str = "sensors list is empty";
                }
                Logger.e(str);
            }
        } catch (Throwable th) {
            if (this.o == null) {
                Logger.e("请确保调用登录接口前调用MiCommplatform.onMainActivityCreate");
                return;
            }
            Logger.e(b, "showMiFloat error" + Logger.getStackTraceString(th));
        }
    }
}
