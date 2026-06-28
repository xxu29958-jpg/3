package com.bantuxiaomi.apiadapter.channel.check;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.view.View;

/* JADX INFO: compiled from: ExitDialog.java */
/* JADX INFO: loaded from: classes.dex */
public final class n extends Dialog {
    public n(Context context) {
        super(context, context.getResources().getIdentifier("qk_game_style_loading", "style", context.getPackageName()));
        setCanceledOnTouchOutside(false);
    }

    /* JADX INFO: compiled from: ExitDialog.java */
    public static class a {
        private Context a;
        private String b;
        private String c;
        private String d;
        private String e;
        private o f;
        private n g;
        private DialogInterface.OnClickListener h;
        private DialogInterface.OnClickListener i;

        public a(Context context) {
            this.a = context;
            this.g = new n(context);
            this.f = new o(context);
        }

        private a a(int title) {
            this.b = (String) this.a.getText(title);
            return this;
        }

        public final a a(String title) {
            this.b = title;
            return this;
        }

        public final a b(String info) {
            this.e = info;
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

        public final n a() {
            o oVar = this.f;
            oVar.a.setText(this.b);
            o oVar2 = this.f;
            oVar2.c.setText(this.c);
            this.f.a(this.e);
            this.f.c.setOnClickListener(new View.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.channel.check.n.a.1
                @Override // android.view.View.OnClickListener
                public final void onClick(View arg0) {
                    a.this.h.onClick(a.this.g, -1);
                    a.this.g.dismiss();
                }
            });
            this.f.b.setOnClickListener(new View.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.channel.check.n.a.2
                @Override // android.view.View.OnClickListener
                public final void onClick(View arg0) {
                    a.this.i.onClick(a.this.g, -1);
                    a.this.g.dismiss();
                }
            });
            o oVar3 = this.f;
            oVar3.b.setText(this.d);
            this.g.setContentView(this.f, this.f.a());
            return this.g;
        }
    }
}
