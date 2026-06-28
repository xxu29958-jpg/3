package cn.thinkingdata.analytics.g;

import android.content.Context;
import android.content.SharedPreferences;
import java.util.concurrent.Future;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {
    protected h a;
    protected Future<SharedPreferences> b;
    protected String c;

    public a(Context context, String str) {
        h hVar = new h();
        this.a = hVar;
        this.c = "";
        this.b = hVar.a(context, str);
        this.c = cn.thinkingdata.analytics.utils.p.b(context);
        a();
    }

    public <T> T a(g gVar) {
        i<T> iVarB = b(gVar);
        if (iVarB != null) {
            return iVarB.b();
        }
        return null;
    }

    protected abstract void a();

    public <T> void a(g gVar, T t) {
        i<T> iVarB = b(gVar);
        if (iVarB != null) {
            iVarB.a(t);
        }
    }

    protected abstract <T> i<T> b(g gVar);
}
