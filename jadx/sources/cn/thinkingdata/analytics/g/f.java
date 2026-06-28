package cn.thinkingdata.analytics.g;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public class f extends cn.thinkingdata.analytics.g.a {
    private o d;
    private s e;
    private n f;
    private r g;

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
                a[g.RANDOM_ID.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                a[g.LAST_INSTALL.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                a[g.DEVICE_ID.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    public f(Context context) {
        super(context, "com.thinkingdata.analyse");
    }

    @Override // cn.thinkingdata.analytics.g.a
    protected void a() {
        this.e = new s(this.b);
        this.d = new o(this.b);
        this.f = new n(this.c, this.b);
        this.g = new r(this.b);
    }

    @Override // cn.thinkingdata.analytics.g.a
    protected <T> i<T> b(g gVar) {
        int i = a.a[gVar.ordinal()];
        if (i == 1) {
            return this.d;
        }
        if (i == 2) {
            return this.e;
        }
        if (i == 3) {
            return this.f;
        }
        if (i != 4) {
            return null;
        }
        return this.g;
    }
}
