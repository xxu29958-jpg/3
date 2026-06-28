package com.xiaomi.gamecenter.sdk.web.webview;

import android.content.Context;
import android.os.Handler;
import android.os.Message;
import android.widget.Toast;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.ui.notice.utils.ResourceUtil;

/* JADX INFO: loaded from: classes3.dex */
public class MainHandler extends Handler {
    public static final int a = 18;
    public static final int b = 19;
    public static final int c = 20;
    public static ChangeQuickRedirect changeQuickRedirect = null;
    public static final int d = 21;
    private static MainHandler e;
    private Context f;

    private MainHandler(Context context) {
        this.f = context;
    }

    public static MainHandler a() {
        return e;
    }

    public static void a(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 2187, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        e = new MainHandler(context);
    }

    @Override // android.os.Handler
    public void handleMessage(Message message) {
        Toast toastMakeText;
        if (PatchProxy.proxy(new Object[]{message}, this, changeQuickRedirect, false, 2188, new Class[]{Message.class}, Void.TYPE).isSupported || this.f == null) {
            return;
        }
        switch (message.what) {
            case 18:
                if (message.obj == null) {
                    return;
                }
                Context context = (Context) message.obj;
                toastMakeText = Toast.makeText(context, ResourceUtil.b(context, "no_url"), 1);
                break;
            case 19:
                Object obj = message.obj;
                return;
            case 20:
                if (message.obj == null) {
                    return;
                }
                Context context2 = (Context) message.obj;
                toastMakeText = Toast.makeText(context2, context2.getString(ResourceUtil.b(context2, "download_fail")), 0);
                break;
            case 21:
                if (message.obj == null) {
                    return;
                } else {
                    toastMakeText = Toast.makeText(MiCommplatform.getApplicationContext(), (String) message.obj, 0);
                }
                break;
            default:
                return;
        }
        toastMakeText.show();
    }
}
