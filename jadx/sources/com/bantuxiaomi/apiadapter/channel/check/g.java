package com.bantuxiaomi.apiadapter.channel.check;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.bantuxiaomi.entity.GameRoleInfo;
import com.bantuxiaomi.entity.OrderInfo;
import com.bantuxiaomi.utility.AppConfig;
import java.util.List;

/* JADX INFO: compiled from: CheckManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class g implements h {
    private k a;
    private f b;

    public final void a(Context context) {
        if (this.a == null) {
            this.b = new f();
            this.a = new k(context, this.b);
        }
    }

    @Override // com.bantuxiaomi.apiadapter.channel.check.h
    public final void g() {
        try {
            this.b.g();
            this.a.c();
        } catch (Exception e) {
            Log.e("quicksdk", "发现接入问题：未继承QuickSdkApplication");
        }
    }

    @Override // com.bantuxiaomi.apiadapter.channel.check.h
    public final void a() {
        this.b.a();
    }

    @Override // com.bantuxiaomi.apiadapter.channel.check.h
    public final void b() {
        this.b.b();
        this.a.b();
    }

    @Override // com.bantuxiaomi.apiadapter.channel.check.h
    public final void e() {
        this.b.e();
    }

    @Override // com.bantuxiaomi.apiadapter.channel.check.h
    public final void c() {
        this.b.c();
    }

    @Override // com.bantuxiaomi.apiadapter.channel.check.h
    public final void f() {
        this.b.f();
    }

    @Override // com.bantuxiaomi.apiadapter.channel.check.h
    public final void h() {
        this.b.h();
        this.a.a();
    }

    @Override // com.bantuxiaomi.apiadapter.channel.check.h
    public final void k() {
        this.b.k();
    }

    public final void a(String orderID, OrderInfo orderInfo, GameRoleInfo roleInfo) {
        this.b.k();
        this.a.a(orderID, orderInfo, roleInfo);
    }

    @Override // com.bantuxiaomi.apiadapter.channel.check.h
    public final void j() {
        this.b.j();
        this.a.d();
    }

    @Override // com.bantuxiaomi.apiadapter.channel.check.h
    public final void i() {
        this.b.i();
    }

    public final void a(GameRoleInfo roleInfo, boolean createRole) {
        this.b.i();
        this.a.a(roleInfo, createRole);
    }

    @Override // com.bantuxiaomi.apiadapter.channel.check.h
    public final void l() {
        this.b.l();
    }

    @Override // com.bantuxiaomi.apiadapter.channel.check.h
    public final void d() {
        this.b.d();
    }

    public final List<String> m() {
        return this.a.e();
    }

    public final List<String> n() {
        return this.a.f();
    }

    private List<String> p() {
        return this.a.g();
    }

    private List<String> q() {
        return this.a.h();
    }

    public final void a(Activity activity) {
        android.app.AlertDialog logDialog = new AlertDialog.Builder(activity).setMessage(r()).setPositiveButton("确定", new DialogInterface.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.channel.check.g.1
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface arg0, int arg1) {
                arg0.dismiss();
            }
        }).show();
        View view = logDialog.getWindow().getDecorView();
        a(view, 12);
        logDialog.setMessage(r());
        logDialog.show();
    }

    private void a(View view, int size) {
        if (view instanceof ViewGroup) {
            ViewGroup parent = (ViewGroup) view;
            int count = parent.getChildCount();
            for (int i = 0; i < count; i++) {
                a(parent.getChildAt(i), size);
            }
            return;
        }
        if (view instanceof TextView) {
            ((TextView) view).setTextSize(size);
        }
    }

    private String r() {
        StringBuilder sb = new StringBuilder();
        List<String> list1 = this.a.e();
        String productCode = AppConfig.getInstance().getProductCode();
        String productKey = AppConfig.getInstance().getProductKey();
        sb.append("----\r\nproductCode: ").append(productCode).append("\r\n");
        sb.append("----\r\nproductKey: ").append(productKey).append("\r\n");
        for (int i = 0; i < list1.size(); i++) {
            sb.append("----\r\n").append(list1.get(i)).append("\r\n");
        }
        List<String> list2 = this.a.f();
        for (int i2 = 0; i2 < list2.size(); i2++) {
            sb.append("----\r\n").append(list2.get(i2)).append("\r\n");
        }
        List<String> list3 = this.a.g();
        for (int i3 = 0; i3 < list3.size(); i3++) {
            sb.append("----\r\n").append(list3.get(i3)).append("\r\n");
        }
        List<String> list4 = this.a.h();
        for (int i4 = 0; i4 < list4.size(); i4++) {
            sb.append("----\r\n").append(list4.get(i4)).append("\r\n");
        }
        return sb.toString();
    }

    public static g o() {
        return a.a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: CheckManager.java */
    static class a {
        private static g a = new g();

        private a() {
        }
    }
}
