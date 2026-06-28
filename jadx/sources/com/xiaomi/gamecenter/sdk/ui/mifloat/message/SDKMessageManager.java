package com.xiaomi.gamecenter.sdk.ui.mifloat.message;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Build;
import android.text.TextUtils;
import android.util.Log;
import com.xiaomi.gamecenter.sdk.anti.AppAntiStateChangeListener;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class SDKMessageManager {
    private static final String a = Logger.DEF_TAG + ".SDKMessageManager";
    private static SDKMessageManager b;
    public static ChangeQuickRedirect changeQuickRedirect;
    private MessageBroadcastReceiver c = new MessageBroadcastReceiver();
    private b d;
    private Context e;

    public class MessageBroadcastReceiver extends BroadcastReceiver {
        public static ChangeQuickRedirect changeQuickRedirect;

        private MessageBroadcastReceiver() {
        }

        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            Throwable th;
            MiMsgEntity miMsgEntity;
            if (PatchProxy.proxy(new Object[]{context, intent}, this, changeQuickRedirect, false, 1576, new Class[]{Context.class, Intent.class}, Void.TYPE).isSupported || intent == null) {
                return;
            }
            String action = intent.getAction();
            if (TextUtils.isEmpty(action)) {
                return;
            }
            if (TextUtils.equals(action, context.getPackageName() + AppAntiStateChangeListener.b)) {
                String stringExtra = intent.getStringExtra(AppAntiStateChangeListener.c);
                if (TextUtils.isEmpty(stringExtra)) {
                    return;
                }
                String stringExtra2 = intent.getStringExtra(AppAntiStateChangeListener.d);
                MiMsgEntity miMsgEntity2 = null;
                String str = !TextUtils.isEmpty(stringExtra2) ? new String(com.xiaomi.gamecenter.sdk.utils.a.a(stringExtra2)) : null;
                Logger.d(SDKMessageManager.a, "type:" + stringExtra + "，message:" + str);
                switch (stringExtra.hashCode()) {
                    case -769765473:
                        if (!stringExtra.equals("redpoint")) {
                            return;
                        }
                        break;
                    case -539121290:
                        stringExtra.equals("account_error");
                        return;
                    case 624053482:
                        if (!stringExtra.equals(AppAntiStateChangeListener.a)) {
                            return;
                        }
                        break;
                    case 720689211:
                        if (!stringExtra.equals("point_marquee_message")) {
                            return;
                        }
                        break;
                    case 883736058:
                        if (!stringExtra.equals("page_open") || SDKMessageManager.this.d == null) {
                            return;
                        }
                        SDKMessageManager.this.d.c();
                        return;
                    case 1614822472:
                        if (!stringExtra.equals("page_close") || SDKMessageManager.this.d == null) {
                            return;
                        }
                        SDKMessageManager.this.d.b();
                        return;
                    default:
                        return;
                }
                if (str != null) {
                    try {
                        miMsgEntity = new MiMsgEntity();
                    } catch (Throwable th2) {
                        th = th2;
                    }
                    try {
                        miMsgEntity.parseJson(str);
                        miMsgEntity2 = miMsgEntity;
                    } catch (Throwable th3) {
                        th = th3;
                        miMsgEntity2 = miMsgEntity;
                        Logger.e(SDKMessageManager.a, Logger.getStackTraceString(th));
                    }
                }
                if (SDKMessageManager.this.d == null || miMsgEntity2 == null) {
                    return;
                }
                SDKMessageManager.this.d.a(miMsgEntity2);
            }
        }
    }

    private SDKMessageManager() {
    }

    public static SDKMessageManager a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1573, new Class[0], SDKMessageManager.class);
        if (patchProxyResultProxy.isSupported) {
            return (SDKMessageManager) patchProxyResultProxy.result;
        }
        if (b == null) {
            synchronized (SDKMessageManager.class) {
                if (b == null) {
                    b = new SDKMessageManager();
                }
            }
        }
        return b;
    }

    public void a(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 1574, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        this.e = context.getApplicationContext();
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction(context.getPackageName() + AppAntiStateChangeListener.b);
        if (Build.VERSION.SDK_INT >= 33) {
            this.e.registerReceiver(this.c, intentFilter, 2);
        } else {
            this.e.registerReceiver(this.c, intentFilter);
        }
        MiMsgManager.a().a(context);
    }

    public void a(b bVar) {
        this.d = bVar;
    }

    public void b() {
        Context context;
        MessageBroadcastReceiver messageBroadcastReceiver;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1575, new Class[0], Void.TYPE).isSupported || (context = this.e) == null || (messageBroadcastReceiver = this.c) == null) {
            return;
        }
        try {
            context.unregisterReceiver(messageBroadcastReceiver);
        } catch (Throwable th) {
            Logger.e("SDKMessageManager unregister error" + Log.getStackTraceString(th));
        }
        this.c = null;
    }
}
