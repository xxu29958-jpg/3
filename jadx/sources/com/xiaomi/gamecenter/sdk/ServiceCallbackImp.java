package com.xiaomi.gamecenter.sdk;

import android.content.Context;
import android.content.Intent;
import android.os.RemoteException;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.IServiceControl;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.thread.AppExecutors;
import com.xiaomi.gamecenter.sdk.utils.g;

/* JADX INFO: loaded from: classes3.dex */
public class ServiceCallbackImp extends IServiceControl.Stub {
    private static final String TAG = "ServiceCallbackImp";
    public static ChangeQuickRedirect changeQuickRedirect;
    private final Context context;

    public ServiceCallbackImp(Context context) {
        this.context = context;
    }

    @Override // com.xiaomi.gamecenter.sdk.IServiceControl
    public boolean sendCommand(final String str) throws RemoteException {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 361, new Class[]{String.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        int callingUid = getCallingUid();
        String nameForUid = this.context.getPackageManager().getNameForUid(callingUid);
        if (!TextUtils.equals(nameForUid, Client.l) || !g.c(this.context)) {
            Logger.i(TAG, "sendCommand check Fail uid :" + callingUid + "| callingPackage: " + nameForUid);
        } else if (TextUtils.equals("kill", str)) {
            AppExecutors.a().e().execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ServiceCallbackImp.1
                public static ChangeQuickRedirect changeQuickRedirect;

                @Override // java.lang.Runnable
                public void run() {
                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 362, new Class[0], Void.TYPE).isSupported) {
                        return;
                    }
                    ServiceClient.c();
                }
            });
        } else if (str != null && str.contains("isAdult")) {
            AppExecutors.a().e().execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ServiceCallbackImp.2
                public static ChangeQuickRedirect changeQuickRedirect;

                @Override // java.lang.Runnable
                public void run() {
                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 363, new Class[0], Void.TYPE).isSupported) {
                        return;
                    }
                    ServiceClient.a(str);
                }
            });
        }
        return true;
    }

    @Override // com.xiaomi.gamecenter.sdk.IServiceControl
    public void startActivity(String str, Intent intent) throws RemoteException {
        String str2;
        if (PatchProxy.proxy(new Object[]{str, intent}, this, changeQuickRedirect, false, 360, new Class[]{String.class, Intent.class}, Void.TYPE).isSupported) {
            return;
        }
        Logger.i(TAG, "startActivity: " + str);
        int callingUid = getCallingUid();
        String nameForUid = this.context.getPackageManager().getNameForUid(callingUid);
        if (TextUtils.equals(nameForUid, Client.l) && g.c(this.context)) {
            Context contextB = ServiceClient.b();
            if (contextB == null) {
                contextB = this.context;
                intent.addFlags(268435456);
            }
            contextB.startActivity(intent);
            str2 = "startActivity  end";
        } else {
            str2 = "startActivity check Fail uid :" + callingUid + "| callingPackage: " + nameForUid;
        }
        Logger.i(TAG, str2);
    }
}
