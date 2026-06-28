package com.bantuxiaomi.c;

import android.app.Activity;
import android.app.ProgressDialog;
import android.content.DialogInterface;
import android.util.Log;
import com.bantuxiaomi.Platform;
import com.bantuxiaomi.User;
import com.bantuxiaomi.net.Connect;
import com.bantuxiaomi.utility.AppConfig;
import java.io.File;

/* JADX INFO: compiled from: UpdateManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class e implements c {
    private int b;
    private Activity d;
    private ProgressDialog e;
    private a f;
    private String i;
    private int c = 1;
    private String g = "";
    public String a = "";
    private boolean h = false;
    private d j = new d(this);

    private e(Activity activity) {
        this.b = 1;
        this.i = "";
        this.d = activity;
        this.b = b.a(this.d);
        this.f = new a(this.d, this.j);
        Activity activity2 = this.d;
        AnonymousClass1 anonymousClass1 = new AnonymousClass1();
        ProgressDialog progressDialog = new ProgressDialog(activity2);
        progressDialog.setMessage("正在下载更新");
        progressDialog.setIndeterminate(false);
        progressDialog.setProgressStyle(1);
        progressDialog.setMax(100);
        progressDialog.setProgress(0);
        progressDialog.setProgressNumberFormat("%1d MB/%2d MB");
        progressDialog.setCancelable(false);
        progressDialog.setButton(-2, "取消", anonymousClass1);
        this.e = progressDialog;
        this.i = this.f.d();
    }

    private void g() {
        this.b = b.a(this.d);
        this.j = new d(this);
        this.f = new a(this.d, this.j);
        Activity activity = this.d;
        AnonymousClass1 anonymousClass1 = new AnonymousClass1();
        ProgressDialog progressDialog = new ProgressDialog(activity);
        progressDialog.setMessage("正在下载更新");
        progressDialog.setIndeterminate(false);
        progressDialog.setProgressStyle(1);
        progressDialog.setMax(100);
        progressDialog.setProgress(0);
        progressDialog.setProgressNumberFormat("%1d MB/%2d MB");
        progressDialog.setCancelable(false);
        progressDialog.setButton(-2, "取消", anonymousClass1);
        this.e = progressDialog;
        this.i = this.f.d();
    }

    /* JADX INFO: renamed from: com.bantuxiaomi.c.e$1, reason: invalid class name */
    /* JADX INFO: compiled from: UpdateManager.java */
    final class AnonymousClass1 implements DialogInterface.OnClickListener {
        AnonymousClass1() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public final void onClick(DialogInterface dialog, int which) {
            e.this.f.a();
        }
    }

    private void h() {
        Connect.getInstance().a(this.d, this.j);
    }

    @Override // com.bantuxiaomi.c.c
    public final void a(com.bantuxiaomi.entity.b updateInfo) {
        try {
            this.c = updateInfo.a();
            this.g = updateInfo.c();
            this.a = String.valueOf(updateInfo.d()) + ".apk";
            this.h = updateInfo.b();
            if (this.b >= this.c) {
                Log.d("base", "versionCode >= updateVersionCode");
                User.getInstance().doLogin(this.d);
            } else {
                Log.e("base", "判断本地是否有最新包，没有则下载，有就安装");
                File apkFile = new File(this.i, this.a);
                if (apkFile.exists()) {
                    b.a(this.d, apkFile);
                } else {
                    b.a(this.d, "更新", "发现新版本,是否立即更新？", "更新", new AnonymousClass6(), "取消", new AnonymousClass7()).show();
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // com.bantuxiaomi.c.c
    public final void f() {
        this.d.runOnUiThread(new Runnable() { // from class: com.bantuxiaomi.c.e.3
            @Override // java.lang.Runnable
            public final void run() {
                User.getInstance().doLogin(e.this.d);
            }
        });
    }

    @Override // com.bantuxiaomi.c.c
    public final void a() {
        if (this.e != null) {
            this.e.setMax(this.f.c());
            this.e.show();
        }
    }

    @Override // com.bantuxiaomi.c.c
    public final void b() {
        if (this.e != null && this.e.isShowing()) {
            this.e.setProgress(this.f.b());
        }
    }

    @Override // com.bantuxiaomi.c.c
    public final void c() {
        this.e.dismiss();
        b.a(this.d, "错误", "下载更新失败，是否重试？", "重新下载", new DialogInterface.OnClickListener() { // from class: com.bantuxiaomi.c.e.4
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialog, int which) {
                e.c(e.this);
            }
        }, "取消", new DialogInterface.OnClickListener() { // from class: com.bantuxiaomi.c.e.5
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialog, int which) {
                e.this.k();
            }
        }).show();
    }

    @Override // com.bantuxiaomi.c.c
    public final void d() {
        this.e.setProgress(0);
        k();
    }

    @Override // com.bantuxiaomi.c.c
    public final void e() {
        this.e.dismiss();
        b.a(this.d, new File(this.i, this.a));
    }

    private void i() {
        b.a(this.d, "更新", "发现新版本,是否立即更新？", "更新", new AnonymousClass6(), "取消", new AnonymousClass7()).show();
    }

    /* JADX INFO: renamed from: com.bantuxiaomi.c.e$6, reason: invalid class name */
    /* JADX INFO: compiled from: UpdateManager.java */
    final class AnonymousClass6 implements DialogInterface.OnClickListener {
        AnonymousClass6() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public final void onClick(DialogInterface dialog, int which) {
            e.c(e.this);
        }
    }

    /* JADX INFO: renamed from: com.bantuxiaomi.c.e$7, reason: invalid class name */
    /* JADX INFO: compiled from: UpdateManager.java */
    final class AnonymousClass7 implements DialogInterface.OnClickListener {
        AnonymousClass7() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public final void onClick(DialogInterface dialog, int which) {
            e.this.k();
        }
    }

    static /* synthetic */ void c(e eVar) {
        boolean z;
        switch (AppConfig.getInstance().getNetType()) {
            case 1:
                z = true;
                break;
            default:
                z = false;
                break;
        }
        if (z) {
            eVar.f.a(eVar.g, eVar.a);
        } else if (AppConfig.getInstance().getNetType() == -1) {
            b.a(eVar.d, "Erro", "网络异常,请检查当前网络状况!", "退出", eVar.new AnonymousClass8(), "取消", eVar.new AnonymousClass9()).show();
        } else {
            b.a(eVar.d, "更新", "当前为2G/3G/4G网络，是否继续更新？", "更新", eVar.new AnonymousClass10(), "取消", eVar.new AnonymousClass2()).show();
        }
    }

    private void j() {
        boolean z;
        switch (AppConfig.getInstance().getNetType()) {
            case 1:
                z = true;
                break;
            default:
                z = false;
                break;
        }
        if (z) {
            this.f.a(this.g, this.a);
        } else if (AppConfig.getInstance().getNetType() == -1) {
            b.a(this.d, "Erro", "网络异常,请检查当前网络状况!", "退出", new AnonymousClass8(), "取消", new AnonymousClass9()).show();
        } else {
            b.a(this.d, "更新", "当前为2G/3G/4G网络，是否继续更新？", "更新", new AnonymousClass10(), "取消", new AnonymousClass2()).show();
        }
    }

    /* JADX INFO: renamed from: com.bantuxiaomi.c.e$8, reason: invalid class name */
    /* JADX INFO: compiled from: UpdateManager.java */
    final class AnonymousClass8 implements DialogInterface.OnClickListener {
        AnonymousClass8() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public final void onClick(DialogInterface dialog, int which) {
            System.exit(0);
        }
    }

    /* JADX INFO: renamed from: com.bantuxiaomi.c.e$9, reason: invalid class name */
    /* JADX INFO: compiled from: UpdateManager.java */
    final class AnonymousClass9 implements DialogInterface.OnClickListener {
        AnonymousClass9() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public final void onClick(DialogInterface dialog, int which) {
            e.this.k();
        }
    }

    /* JADX INFO: renamed from: com.bantuxiaomi.c.e$10, reason: invalid class name */
    /* JADX INFO: compiled from: UpdateManager.java */
    final class AnonymousClass10 implements DialogInterface.OnClickListener {
        AnonymousClass10() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public final void onClick(DialogInterface dialog, int which) {
            e.this.f.a(e.this.g, e.this.a);
        }
    }

    /* JADX INFO: renamed from: com.bantuxiaomi.c.e$2, reason: invalid class name */
    /* JADX INFO: compiled from: UpdateManager.java */
    final class AnonymousClass2 implements DialogInterface.OnClickListener {
        AnonymousClass2() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public final void onClick(DialogInterface dialog, int which) {
            e.this.k();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void k() {
        if (this.h) {
            if (Platform.getInstance().getExitNotifier() != null) {
                Platform.getInstance().getExitNotifier().onSuccess();
                return;
            }
            return;
        }
        User.getInstance().doLogin(this.d);
    }

    private static boolean l() {
        switch (AppConfig.getInstance().getNetType()) {
            case 1:
                return true;
            default:
                return false;
        }
    }
}
