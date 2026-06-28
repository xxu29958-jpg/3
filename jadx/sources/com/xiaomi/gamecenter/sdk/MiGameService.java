package com.xiaomi.gamecenter.sdk;

import android.app.Service;
import android.content.Intent;
import android.os.IBinder;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class MiGameService extends Service {
    private static final String a = "MiGameService";
    public static ChangeQuickRedirect changeQuickRedirect;

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{intent}, this, changeQuickRedirect, false, 239, new Class[]{Intent.class}, IBinder.class);
        return patchProxyResultProxy.isSupported ? (IBinder) patchProxyResultProxy.result : new ServiceCallbackImp(this);
    }
}
