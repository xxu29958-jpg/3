package cn.thinkingdata.analytics.g;

import android.content.SharedPreferences;
import java.util.UUID;
import java.util.concurrent.Future;

/* JADX INFO: loaded from: classes.dex */
public class s extends i<String> {
    public s(Future<SharedPreferences> future) {
        super(future, "randomID");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // cn.thinkingdata.analytics.g.i
    public String a() {
        return UUID.randomUUID().toString();
    }
}
