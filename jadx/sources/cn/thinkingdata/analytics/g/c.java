package cn.thinkingdata.analytics.g;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public class c extends cn.thinkingdata.analytics.g.a {
    private o d;
    private m e;
    private j f;
    private p g;
    private q h;
    private u i;
    private t j;

    static /* synthetic */ class a {
        static final /* synthetic */ int[] a;

        static {
            int[] iArr = new int[g.values().length];
            a = iArr;
            try {
                iArr[g.LOGIN_ID.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                a[g.IDENTIFY.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                a[g.SUPER_PROPERTIES.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                a[g.OPT_OUT.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                a[g.ENABLE.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                a[g.PAUSE_POST.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                a[g.SESSION_ID.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
        }
    }

    public c(Context context, String str) {
        super(context, "com.thinkingdata.analyse_" + str);
    }

    @Override // cn.thinkingdata.analytics.g.a
    protected void a() {
        this.d = new o(this.b);
        this.e = new m(this.b);
        this.i = new u(this.b);
        this.g = new p(this.b);
        this.f = new j(this.b);
        this.h = new q(this.b);
        this.j = new t(this.b);
    }

    @Override // cn.thinkingdata.analytics.g.a
    protected <T> i<T> b(g gVar) {
        switch (a.a[gVar.ordinal()]) {
            case 1:
                return this.d;
            case 2:
                return this.e;
            case 3:
                return this.i;
            case 4:
                return this.g;
            case 5:
                return this.f;
            case 6:
                return this.h;
            case 7:
                return this.j;
            default:
                return null;
        }
    }
}
