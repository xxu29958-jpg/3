package com.bantuxiaomi.apiadapter.channel.check;

import android.app.Activity;
import android.os.Build;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import android.widget.AdapterView;
import android.widget.Button;
import android.widget.LinearLayout;
import com.bantuxiaomi.Platform;
import com.bantuxiaomi.apiadapter.channel.check.g;
import com.bantuxiaomi.apiadapter.undefined.SdkAdapter;
import com.bantuxiaomi.apiadapter.undefined.UserAdapter;

/* JADX INFO: compiled from: ToolBar.java */
/* JADX INFO: loaded from: classes.dex */
public final class z {
    private static z c = null;
    float a;
    float b;
    private Activity e;
    private LinearLayout f;
    private WindowManager.LayoutParams g;
    private WindowManager h;
    private a j;
    private final String d = "quicksdk ToolBar";
    private boolean i = false;

    private z(Activity activity) {
        this.e = activity;
    }

    public static void a(Activity activity) {
        if (c == null) {
            z zVar = new z(activity);
            c = zVar;
            zVar.d();
        }
    }

    public static void a() {
        if (c != null) {
            z zVar = c;
            if (zVar.i) {
                if (zVar.f != null) {
                    try {
                        zVar.h.removeView(zVar.f);
                    } catch (Exception e) {
                    }
                    zVar.i = false;
                } else {
                    Log.d("quicksdk ToolBar", "mFloatLayout is null,maybe should restart application");
                }
            }
        }
    }

    public static void b() {
        if (c != null) {
            z zVar = c;
            if (zVar.i) {
                return;
            }
            if (zVar.h != null) {
                zVar.d();
            }
            if (zVar.f != null) {
                try {
                    zVar.h.addView(zVar.f, zVar.g);
                } catch (Exception e) {
                }
                zVar.i = true;
            } else {
                Log.d("quicksdk ToolBar", "mFloatLayout is null,maybe should restart application");
            }
        }
    }

    public static void c() {
        a();
        c = null;
    }

    private void d() {
        this.g = new WindowManager.LayoutParams();
        this.h = (WindowManager) this.e.getApplication().getSystemService("window");
        if (Build.VERSION.SDK_INT >= 26) {
            this.g.type = 2038;
        } else {
            this.g.type = 2003;
        }
        this.g.format = 1;
        this.g.flags = 8;
        this.g.gravity = 51;
        this.g.x = 0;
        this.g.y = 0;
        this.g.width = -2;
        this.g.height = -2;
        this.f = new LinearLayout(this.e);
        this.f.setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
        this.f.setOrientation(0);
        Button mFloatView = new aa(this.e);
        this.f.addView(mFloatView);
        mFloatView.setOnTouchListener(new View.OnTouchListener() { // from class: com.bantuxiaomi.apiadapter.channel.check.z.1
            float a;
            float b;

            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View v, MotionEvent event) {
                z.this.a = event.getRawX();
                z.this.b = event.getRawY() - 25.0f;
                switch (event.getAction()) {
                    case 0:
                        this.a = event.getX();
                        this.b = event.getY();
                        break;
                    case 1:
                        this.b = 0.0f;
                        this.a = 0.0f;
                        break;
                    case 2:
                        z.this.g.x = (int) (z.this.a - this.a);
                        z.this.g.y = (int) (z.this.b - this.b);
                        z.this.h.updateViewLayout(z.this.f, z.this.g);
                        break;
                }
                return false;
            }
        });
        mFloatView.setOnClickListener(new View.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.channel.check.z.2
            @Override // android.view.View.OnClickListener
            public final void onClick(View arg0) {
                z.d(z.this);
            }
        });
    }

    static /* synthetic */ void d(z zVar) {
        if (zVar.j == null) {
            zVar.j = new a(zVar.e);
            zVar.j.a(zVar.new AnonymousClass3());
            zVar.j.show();
        }
        if (zVar.j.isShowing()) {
            return;
        }
        zVar.j.show();
    }

    private void e() {
        if (this.j == null) {
            this.j = new a(this.e);
            this.j.a(new AnonymousClass3());
            this.j.show();
        }
        if (!this.j.isShowing()) {
            this.j.show();
        }
    }

    /* JADX INFO: renamed from: com.bantuxiaomi.apiadapter.channel.check.z$3, reason: invalid class name */
    /* JADX INFO: compiled from: ToolBar.java */
    final class AnonymousClass3 implements AdapterView.OnItemClickListener {
        AnonymousClass3() {
        }

        @Override // android.widget.AdapterView.OnItemClickListener
        public final void onItemClick(AdapterView<?> arg0, View arg1, int which, long arg3) {
            switch (which) {
                case 0:
                    Log.d("quicksdk ToolBar", "显示测试记录");
                    g.a.a.a(z.this.e);
                    break;
                case 1:
                    Log.d("quicksdk ToolBar", "发送了注销账号的通知");
                    UserAdapter.getInstance().logout(z.this.e);
                    break;
                case 2:
                    Log.d("quicksdk ToolBar", "重新调用了登录");
                    UserAdapter.getInstance().switchAccount(z.this.e);
                    break;
                case 3:
                    Log.d("quicksdk ToolBar", "退出对话框切换");
                    if (Platform.getInstance().isShowExitDialog()) {
                        z.a(z.this, "设置为渠道没有退出框");
                        SdkAdapter.setChannelHasExitDialog(false);
                    } else {
                        z.a(z.this, "设置为渠道有退出框");
                        SdkAdapter.setChannelHasExitDialog(true);
                    }
                    break;
            }
        }
    }

    private void f() {
        if (this.i) {
            if (this.f == null) {
                Log.d("quicksdk ToolBar", "mFloatLayout is null,maybe should restart application");
            } else {
                try {
                    this.h.removeView(this.f);
                } catch (Exception e) {
                }
                this.i = false;
            }
        }
    }

    private void g() {
        if (!this.i) {
            if (this.h != null) {
                d();
            }
            if (this.f == null) {
                Log.d("quicksdk ToolBar", "mFloatLayout is null,maybe should restart application");
            } else {
                try {
                    this.h.addView(this.f, this.g);
                } catch (Exception e) {
                }
                this.i = true;
            }
        }
    }

    static /* synthetic */ void a(z zVar, String str) {
        zVar.e.runOnUiThread(zVar.new AnonymousClass4(str));
    }

    private void a(String str) {
        this.e.runOnUiThread(new AnonymousClass4(str));
    }

    /* JADX INFO: renamed from: com.bantuxiaomi.apiadapter.channel.check.z$4, reason: invalid class name */
    /* JADX INFO: compiled from: ToolBar.java */
    final class AnonymousClass4 implements Runnable {
        private final /* synthetic */ String b;

        AnonymousClass4(String str) {
            this.b = str;
        }

        @Override // java.lang.Runnable
        public final void run() {
            x.a(z.this.e, this.b).show();
        }
    }
}
