package cn.thinkingdata.analytics.utils.broadcast;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

/* JADX INFO: loaded from: classes.dex */
public class a extends BroadcastReceiver {
    private InterfaceC0014a a;

    /* JADX INFO: renamed from: cn.thinkingdata.analytics.utils.broadcast.a$a, reason: collision with other inner class name */
    public interface InterfaceC0014a {
        void a();
    }

    public a(InterfaceC0014a interfaceC0014a) {
        a(interfaceC0014a);
    }

    public void a(InterfaceC0014a interfaceC0014a) {
        this.a = interfaceC0014a;
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        InterfaceC0014a interfaceC0014a;
        if (!intent.getAction().equals("android.net.conn.CONNECTIVITY_CHANGE") || (interfaceC0014a = this.a) == null) {
            return;
        }
        interfaceC0014a.a();
    }
}
