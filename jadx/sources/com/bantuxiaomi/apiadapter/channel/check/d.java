package com.bantuxiaomi.apiadapter.channel.check;

import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.widget.Button;

/* JADX INFO: compiled from: ToolBarButton.java */
/* JADX INFO: loaded from: classes.dex */
class d extends Button {
    private GradientDrawable a;
    private String b;
    private int c;
    private String d;
    private int e;
    private int f;
    private int g;
    private String h;
    private int i;
    private String j;
    private int k;
    private float l;
    private int m;
    private Boolean n;

    private d(Context context) {
        super(context, null, 0);
        this.b = "";
        this.c = 0;
        this.d = "";
        this.e = 0;
        this.f = 0;
        this.g = 0;
        this.h = "";
        this.i = 0;
        this.j = "";
        this.k = 0;
        this.l = 8.0f;
        this.m = 0;
        this.n = false;
        if (this.n.booleanValue()) {
            if (this.a == null) {
                this.a = new GradientDrawable();
            }
            this.a.setColor(0);
        } else {
            setBackgroundColor(0);
        }
        setGravity(17);
        setOnTouchListener(new AnonymousClass1());
    }

    private d(Context context, byte b) {
        this(context);
    }

    public d(Context context, char c) {
        this(context, (byte) 0);
    }

    private void a() {
        if (this.n.booleanValue()) {
            if (this.a == null) {
                this.a = new GradientDrawable();
            }
            this.a.setColor(0);
        } else {
            setBackgroundColor(0);
        }
        setGravity(17);
        setOnTouchListener(new AnonymousClass1());
    }

    /* JADX INFO: renamed from: com.bantuxiaomi.apiadapter.channel.check.d$1, reason: invalid class name */
    /* JADX INFO: compiled from: ToolBarButton.java */
    final class AnonymousClass1 implements View.OnTouchListener {
        AnonymousClass1() {
        }

        @Override // android.view.View.OnTouchListener
        public final boolean onTouch(View arg0, MotionEvent event) {
            d.a(d.this, event.getAction());
            return true;
        }
    }

    static /* synthetic */ void a(d dVar, int i) {
        Log.d("quicksdk button", "state:" + i);
        if (i == 0) {
            if (dVar.e != 0) {
                if (dVar.n.booleanValue()) {
                    if (dVar.a == null) {
                        dVar.a = new GradientDrawable();
                    }
                    dVar.a.setColor(dVar.e);
                } else {
                    dVar.setBackgroundColor(dVar.e);
                }
            } else if (!dVar.d.equals("")) {
                if (dVar.n.booleanValue()) {
                    if (dVar.a == null) {
                        dVar.a = new GradientDrawable();
                    }
                    dVar.a.setColor(Color.parseColor(dVar.d));
                } else {
                    dVar.setBackgroundColor(Color.parseColor(dVar.d));
                }
            }
            if (dVar.k != 0) {
                dVar.setTextColor(dVar.k);
            } else if (!dVar.j.equals("")) {
                dVar.setTextColor(Color.parseColor(dVar.j));
            }
            if (dVar.g != 0) {
                dVar.setBackgroundResource(dVar.g);
            }
        }
        if (i == 1) {
            if (dVar.c == 0 && dVar.b.equals("")) {
                if (dVar.n.booleanValue()) {
                    if (dVar.a == null) {
                        dVar.a = new GradientDrawable();
                    }
                    dVar.a.setColor(0);
                } else {
                    dVar.setBackgroundColor(0);
                }
            } else if (dVar.c != 0) {
                if (dVar.n.booleanValue()) {
                    if (dVar.a == null) {
                        dVar.a = new GradientDrawable();
                    }
                    dVar.a.setColor(dVar.c);
                } else {
                    dVar.setBackgroundColor(dVar.c);
                }
            } else if (dVar.n.booleanValue()) {
                if (dVar.a == null) {
                    dVar.a = new GradientDrawable();
                }
                dVar.a.setColor(Color.parseColor(dVar.b));
            } else {
                dVar.setBackgroundColor(Color.parseColor(dVar.b));
            }
            if (dVar.i == 0 && dVar.h.equals("")) {
                dVar.setTextColor(-16777216);
            } else if (dVar.i != 0) {
                dVar.setTextColor(dVar.i);
            } else {
                dVar.setTextColor(Color.parseColor(dVar.h));
            }
            if (dVar.f != 0) {
                dVar.setBackgroundResource(dVar.f);
            }
        }
    }

    private void h(int state) {
        Log.d("quicksdk button", "state:" + state);
        if (state == 0) {
            if (this.e != 0) {
                if (this.n.booleanValue()) {
                    if (this.a == null) {
                        this.a = new GradientDrawable();
                    }
                    this.a.setColor(this.e);
                } else {
                    setBackgroundColor(this.e);
                }
            } else if (!this.d.equals("")) {
                if (this.n.booleanValue()) {
                    if (this.a == null) {
                        this.a = new GradientDrawable();
                    }
                    this.a.setColor(Color.parseColor(this.d));
                } else {
                    setBackgroundColor(Color.parseColor(this.d));
                }
            }
            if (this.k != 0) {
                setTextColor(this.k);
            } else if (!this.j.equals("")) {
                setTextColor(Color.parseColor(this.j));
            }
            if (this.g != 0) {
                setBackgroundResource(this.g);
            }
        }
        if (state == 1) {
            if (this.c == 0 && this.b.equals("")) {
                if (this.n.booleanValue()) {
                    if (this.a == null) {
                        this.a = new GradientDrawable();
                    }
                    this.a.setColor(0);
                } else {
                    setBackgroundColor(0);
                }
            } else if (this.c != 0) {
                if (this.n.booleanValue()) {
                    if (this.a == null) {
                        this.a = new GradientDrawable();
                    }
                    this.a.setColor(this.c);
                } else {
                    setBackgroundColor(this.c);
                }
            } else if (this.n.booleanValue()) {
                if (this.a == null) {
                    this.a = new GradientDrawable();
                }
                this.a.setColor(Color.parseColor(this.b));
            } else {
                setBackgroundColor(Color.parseColor(this.b));
            }
            if (this.i == 0 && this.h.equals("")) {
                setTextColor(-16777216);
            } else if (this.i != 0) {
                setTextColor(this.i);
            } else {
                setTextColor(Color.parseColor(this.h));
            }
            if (this.f != 0) {
                setBackgroundResource(this.f);
            }
        }
    }

    public void a(String backColor) {
        this.b = backColor;
        if (backColor.equals("")) {
            if (this.n.booleanValue()) {
                if (this.a == null) {
                    this.a = new GradientDrawable();
                }
                this.a.setColor(0);
                return;
            }
            setBackgroundColor(0);
            return;
        }
        if (this.n.booleanValue()) {
            if (this.a == null) {
                this.a = new GradientDrawable();
            }
            this.a.setColor(Color.parseColor(backColor));
            return;
        }
        setBackgroundColor(Color.parseColor(backColor));
    }

    public void a(int backColor) {
        this.c = backColor;
        if (this.c == 0) {
            if (this.n.booleanValue()) {
                if (this.a == null) {
                    this.a = new GradientDrawable();
                }
                this.a.setColor(0);
                return;
            }
            setBackgroundColor(0);
            return;
        }
        if (this.n.booleanValue()) {
            if (this.a == null) {
                this.a = new GradientDrawable();
            }
            this.a.setColor(backColor);
            return;
        }
        setBackgroundColor(backColor);
    }

    public void b(int backColorSelected) {
        this.e = backColorSelected;
    }

    public void b(String backColorSelected) {
        this.d = backColorSelected;
    }

    public void c(int backGroundImage) {
        this.f = backGroundImage;
        if (backGroundImage != 0) {
            setBackgroundResource(backGroundImage);
        }
    }

    public void d(int backGroundImageSeleted) {
        this.g = backGroundImageSeleted;
    }

    public void a(float radius) {
        if (this.a == null) {
            this.a = new GradientDrawable();
        }
        this.a.setCornerRadius(radius);
    }

    public void c(String textColor) {
        this.h = textColor;
        setTextColor(Color.parseColor(textColor));
    }

    public void e(int textColor) {
        this.i = textColor;
        setTextColor(textColor);
    }

    public void d(String textColor) {
        this.j = textColor;
    }

    public void f(int textColor) {
        this.k = textColor;
    }

    public void g(int shape) {
        this.m = shape;
    }

    public void a(Boolean fillet) {
        this.n = fillet;
        if (fillet.booleanValue()) {
            if (this.a == null) {
                this.a = new GradientDrawable();
            }
            this.a.setShape(this.m);
            this.a.setCornerRadius(this.l);
            setBackgroundDrawable(this.a);
        }
    }
}
