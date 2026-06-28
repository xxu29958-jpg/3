package com.bantuxiaomi.apiadapter.channel.check;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.view.View;

/* JADX INFO: compiled from: PrivaceDialog.java */
/* JADX INFO: loaded from: classes.dex */
public final class v extends Dialog {
    public v(Context context) {
        super(context, context.getResources().getIdentifier("qk_game_style_loading", "style", context.getPackageName()));
        setCanceledOnTouchOutside(false);
    }

    /* JADX INFO: compiled from: PrivaceDialog.java */
    public static class a {
        private Context a;
        private String b;
        private String c;
        private String d;
        private w e;
        private v f;
        private DialogInterface.OnClickListener g;
        private DialogInterface.OnClickListener h;

        public a(Context context) {
            this.a = context;
            this.f = new v(context);
            this.e = new w(context);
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

        private a a(DialogInterface.OnCancelListener listener) {
            this.f.setOnCancelListener(listener);
            return this;
        }

        public final v a() {
            w wVar = this.e;
            wVar.g.setText(this.b);
            w wVar2 = this.e;
            wVar2.j.setText(this.c);
            this.e.j.setOnClickListener(new View.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.channel.check.v.a.1
                @Override // android.view.View.OnClickListener
                public final void onClick(View arg0) {
                    if (a.this.e.j.getText().equals("返回")) {
                        w wVar3 = a.this.e;
                        wVar3.g.setText("用户协议和隐私政策");
                        wVar3.i.setVisibility(0);
                        wVar3.e.setVisibility(0);
                        wVar3.c.setVisibility(0);
                        wVar3.k.loadUrl("");
                        wVar3.k.setVisibility(8);
                        wVar3.j.setText("同意");
                        return;
                    }
                    a.this.g.onClick(a.this.f, -1);
                }
            });
            this.e.i.setOnClickListener(new View.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.channel.check.v.a.2
                @Override // android.view.View.OnClickListener
                public final void onClick(View arg0) {
                    a.this.h.onClick(a.this.f, -1);
                    a.this.f.dismiss();
                }
            });
            w wVar3 = this.e;
            wVar3.i.setText(this.d);
            this.f.setContentView(this.e, this.e.a());
            return this.f;
        }
    }
}
