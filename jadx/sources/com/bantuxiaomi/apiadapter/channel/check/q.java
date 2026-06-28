package com.bantuxiaomi.apiadapter.channel.check;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.view.View;
import android.widget.EditText;

/* JADX INFO: compiled from: LoginDialog.java */
/* JADX INFO: loaded from: classes.dex */
public final class q extends Dialog {
    public q(Context context) {
        super(context, context.getResources().getIdentifier("qk_game_style_loading", "style", context.getPackageName()));
        setCanceledOnTouchOutside(false);
    }

    /* JADX INFO: compiled from: LoginDialog.java */
    public static class a {
        private Context a;
        private String b;
        private String c;
        private String d;
        private r e;
        private q f;
        private DialogInterface.OnClickListener g;
        private DialogInterface.OnClickListener h;

        public a(Context context) {
            this.a = context;
            this.f = new q(context);
            this.e = new r(context);
        }

        private a a(int title) {
            this.b = (String) this.a.getText(title);
            return this;
        }

        public final a a(String title) {
            this.b = title;
            return this;
        }

        private a a(int positiveButtonText, DialogInterface.OnClickListener listener) {
            this.c = (String) this.a.getText(positiveButtonText);
            this.g = listener;
            return this;
        }

        public final a a(String positiveButtonText, DialogInterface.OnClickListener listener) {
            this.c = positiveButtonText;
            this.g = listener;
            return this;
        }

        private a b(int negativeButtonText, DialogInterface.OnClickListener listener) {
            this.d = (String) this.a.getText(negativeButtonText);
            this.h = listener;
            return this;
        }

        public final a b(String negativeButtonText, DialogInterface.OnClickListener listener) {
            this.d = negativeButtonText;
            this.h = listener;
            return this;
        }

        public final a a(DialogInterface.OnCancelListener listener) {
            this.f.setOnCancelListener(listener);
            return this;
        }

        public final q a() {
            r rVar = this.e;
            rVar.a.setText(this.b);
            r rVar2 = this.e;
            rVar2.d.setText(this.c);
            this.e.d.setOnClickListener(new View.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.channel.check.q.a.1
                @Override // android.view.View.OnClickListener
                public final void onClick(View arg0) {
                    new j(a.this.a).a(a.this.e.e.getText().toString());
                    a.this.g.onClick(a.this.f, -1);
                }
            });
            this.e.c.setOnClickListener(new View.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.channel.check.q.a.2
                @Override // android.view.View.OnClickListener
                public final void onClick(View arg0) {
                    a.this.h.onClick(a.this.f, -1);
                    a.this.f.dismiss();
                }
            });
            this.e.a().setOnClickListener(new View.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.channel.check.q.a.3
                @Override // android.view.View.OnClickListener
                public final void onClick(View arg0) {
                    AlertDialog loginAlertDialog = new AlertDialog(new p(a.this.a)) { // from class: com.bantuxiaomi.apiadapter.channel.check.q.a.3.1
                        @Override // com.bantuxiaomi.apiadapter.channel.check.AlertDialog
                        public final void onDismiss() {
                            a.this.f.show();
                        }
                    };
                    a.this.f.dismiss();
                    loginAlertDialog.show();
                }
            });
            r rVar3 = this.e;
            rVar3.c.setText(this.d);
            this.f.setContentView(this.e, this.e.b());
            return this.f;
        }
    }

    public final String a() {
        return ((EditText) findViewById(10001)).getText().toString();
    }
}
