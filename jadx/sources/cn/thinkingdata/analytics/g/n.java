package cn.thinkingdata.analytics.g;

import android.content.SharedPreferences;
import java.util.concurrent.Future;

/* JADX INFO: loaded from: classes.dex */
public class n extends i<Long> {
    public n(String str, Future<SharedPreferences> future) {
        super(future, str + "_lastInstallTime");
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // cn.thinkingdata.analytics.g.i
    public Long a() {
        return 0L;
    }

    @Override // cn.thinkingdata.analytics.g.i
    public void a(SharedPreferences.Editor editor, Long l) {
        editor.putLong(this.b, l.longValue());
        editor.apply();
    }

    /* JADX WARN: Type inference failed for: r4v1, types: [T, java.lang.Long] */
    @Override // cn.thinkingdata.analytics.g.i
    public void a(SharedPreferences sharedPreferences) {
        this.a = Long.valueOf(sharedPreferences.getLong(this.b, 0L));
    }
}
