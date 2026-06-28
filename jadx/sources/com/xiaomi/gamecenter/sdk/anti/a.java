package com.xiaomi.gamecenter.sdk.anti;

import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Message;
import android.os.RemoteException;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.IGameCenterSDK;
import com.xiaomi.gamecenter.sdk.SDKConnection;
import com.xiaomi.gamecenter.sdk.anti.bean.GameInfo;
import com.xiaomi.gamecenter.sdk.anti.bean.UserInfo;
import com.xiaomi.gamecenter.sdk.anti.core.reporter.HeartBeatTimeReporter;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import com.xiaomi.onetrack.c.y;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class a implements Handler.Callback {
    public static final int a = 1;
    public static final int b = 300000;
    private static final a c = new a();
    public static ChangeQuickRedirect changeQuickRedirect;
    private HandlerThread d;
    private Handler e;
    private boolean f = false;
    private Context g;
    private UserInfo h;
    private GameInfo i;

    private a() {
        HandlerThread handlerThread = new HandlerThread(getClass().getSimpleName());
        this.d = handlerThread;
        handlerThread.start();
        this.e = new Handler(this.d.getLooper(), this);
    }

    public static a a() {
        return c;
    }

    private void a(int i) {
        if (PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 397, new Class[]{Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        Logger.d(MiAntiSDK.a, "loop anti message delayed " + i);
        this.e.sendEmptyMessageDelayed(1, (long) i);
    }

    private void e() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 396, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        a(300000);
    }

    private boolean f() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 398, new Class[0], Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        try {
            IGameCenterSDK iGameCenterSDKB = SDKConnection.b(true);
            if (iGameCenterSDKB == null) {
                return false;
            }
            String strUserAntiInfo = iGameCenterSDKB.userAntiInfo();
            if (!TextUtils.isEmpty(strUserAntiInfo)) {
                JSONObject jSONObject = new JSONObject(strUserAntiInfo);
                JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("userInfo");
                JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject("deviceInfo");
                JSONObject jSONObjectOptJSONObject3 = jSONObject.optJSONObject("gameInfo");
                if (jSONObjectOptJSONObject != null && jSONObjectOptJSONObject2 != null && jSONObjectOptJSONObject3 != null) {
                    UserInfo userInfo = new UserInfo(jSONObjectOptJSONObject.optString(OneTrackParams.CommonParams.FUID), jSONObjectOptJSONObject.optString("openId"), jSONObjectOptJSONObject.optString("openSession"));
                    this.h = userInfo;
                    userInfo.a(jSONObjectOptJSONObject.optString("pi"));
                    this.h.b(jSONObjectOptJSONObject.optBoolean("isAdult"));
                    this.h.a(jSONObjectOptJSONObject.optBoolean("isVisitor"));
                    GameInfo gameInfo = new GameInfo(jSONObjectOptJSONObject3.optString(y.b), this.g.getPackageName(), jSONObjectOptJSONObject3.optBoolean("isForceRealName"), jSONObjectOptJSONObject3.optBoolean("isSingleSDK"));
                    this.i = gameInfo;
                    MiAntiSDK.a(gameInfo);
                    MiAntiSDK.a(this.h);
                    MiAntiSDK.a(this.i.d());
                    return true ^ this.h.e();
                }
                return false;
            }
        } catch (RemoteException | NullPointerException | JSONException e) {
            Logger.e(MiAntiSDK.a, "check user anti state failed : " + Logger.getStackTraceString(e));
        }
        return false;
    }

    public void a(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 391, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        this.g = context.getApplicationContext();
    }

    public void b() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 393, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        boolean zF = f();
        Logger.d(MiAntiSDK.a, "init anti state : " + zF);
        if (zF) {
            this.f = true;
            e();
        }
    }

    public void c() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 394, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        a(0);
    }

    public void d() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 395, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        Logger.d(MiAntiSDK.a, "stop loop anti message");
        this.e.removeMessages(1);
    }

    @Override // android.os.Handler.Callback
    public boolean handleMessage(Message message) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{message}, this, changeQuickRedirect, false, 392, new Class[]{Message.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (message.what != 1) {
            Logger.e(MiAntiSDK.a, "unknown anti looper msg : " + message);
        } else if (this.f) {
            if (f() != this.f) {
                Logger.e(MiAntiSDK.a, "service anti state changed, sdk continue");
                MiAntiConstants.b = true;
                HeartBeatTimeReporter.h = true;
                MiAntiSDK.d(this.g.getPackageName());
                MiAntiSDK.a(this.g.getPackageName());
                return true;
            }
            e();
        }
        return false;
    }
}
