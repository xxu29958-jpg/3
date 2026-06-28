package com.bantuxiaomi.apiadapter.channel.check;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.view.View;
import com.bantuxiaomi.entity.GameRoleInfo;
import com.bantuxiaomi.entity.OrderInfo;

/* JADX INFO: compiled from: PayDialog.java */
/* JADX INFO: loaded from: classes.dex */
public final class t extends Dialog {
    public t(Context context) {
        super(context, context.getResources().getIdentifier("qk_game_style_loading", "style", context.getPackageName()));
        setCanceledOnTouchOutside(false);
    }

    /* JADX INFO: compiled from: PayDialog.java */
    public static class a {
        private Context a;
        private String b;
        private String c;
        private String d;
        private String e;
        private u f;
        private t g;
        private DialogInterface.OnClickListener h;
        private DialogInterface.OnClickListener i;

        public a(Context context) {
            this.a = context;
            this.g = new t(context);
            this.f = new u(context);
        }

        private a a(int title) {
            this.b = (String) this.a.getText(title);
            return this;
        }

        public final a a(String title) {
            this.b = title;
            return this;
        }

        public final a a(OrderInfo orderInfo, GameRoleInfo roleInfo) {
            StringBuilder sb = new StringBuilder();
            sb.append("goodsName=" + orderInfo.getGoodsName() + "\n").append("goodsID=" + orderInfo.getGoodsID() + "\n").append("count=" + orderInfo.getCount() + "\n").append("amount=" + orderInfo.getAmount() + "\n").append("gameRoleID=" + roleInfo.getGameRoleID() + "\n").append("gameRoleName=" + roleInfo.getGameRoleName() + "\n").append("gameRoleLevel=" + roleInfo.getGameRoleLevel() + "\n").append("serverID=" + roleInfo.getServerID() + "\n").append("serverName=" + roleInfo.getServerName());
            this.e = sb.toString();
            return this;
        }

        private a a(int positiveButtonText, DialogInterface.OnClickListener listener) {
            this.c = (String) this.a.getText(positiveButtonText);
            this.h = listener;
            return this;
        }

        public final a a(String positiveButtonText, DialogInterface.OnClickListener listener) {
            this.c = positiveButtonText;
            this.h = listener;
            return this;
        }

        private a b(int negativeButtonText, DialogInterface.OnClickListener listener) {
            this.d = (String) this.a.getText(negativeButtonText);
            this.i = listener;
            return this;
        }

        public final a b(String negativeButtonText, DialogInterface.OnClickListener listener) {
            this.d = negativeButtonText;
            this.i = listener;
            return this;
        }

        public final a a(DialogInterface.OnCancelListener listener) {
            this.g.setOnCancelListener(listener);
            return this;
        }

        public final t a() {
            u uVar = this.f;
            uVar.a.setText(this.b);
            u uVar2 = this.f;
            uVar2.c.setText(this.c);
            this.f.a(this.e);
            this.f.c.setOnClickListener(new View.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.channel.check.t.a.1
                @Override // android.view.View.OnClickListener
                public final void onClick(View arg0) {
                    a.this.h.onClick(a.this.g, -1);
                    a.this.g.dismiss();
                }
            });
            this.f.b.setOnClickListener(new View.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.channel.check.t.a.2
                @Override // android.view.View.OnClickListener
                public final void onClick(View arg0) {
                    a.this.i.onClick(a.this.g, -1);
                    a.this.g.dismiss();
                }
            });
            this.f.a().setOnClickListener(new View.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.channel.check.t.a.3
                @Override // android.view.View.OnClickListener
                public final void onClick(View arg0) {
                    AlertDialog loginAlertDialog = new AlertDialog(new s(a.this.a)) { // from class: com.bantuxiaomi.apiadapter.channel.check.t.a.3.1
                        @Override // com.bantuxiaomi.apiadapter.channel.check.AlertDialog
                        public final void onDismiss() {
                            a.this.g.show();
                        }
                    };
                    a.this.g.dismiss();
                    loginAlertDialog.show();
                }
            });
            u uVar3 = this.f;
            uVar3.b.setText(this.d);
            this.g.setContentView(this.f, this.f.b());
            return this.g;
        }
    }
}
