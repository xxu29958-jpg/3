package com.xiaomi.gamecenter.sdk.web.webview.webkit;

import android.os.Handler;
import android.os.Message;
import android.util.Log;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.web.webview.MainHandler;
import com.xiaomi.onetrack.a.a;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class BridgeHandler extends Handler {
    public static final int a = 256;
    public static final int b = 257;
    public static final String c = "__msg_type";
    public static ChangeQuickRedirect changeQuickRedirect = null;
    public static final String d = "__callback_id";
    public static final String e = "__event_id";
    public static final String f = "callback";
    public static final String g = "event";
    public static final String h = "migamecenter://private/setresult/";
    protected static final String i = "migamecenter://private/setresult/SCENE_FETCHQUEUE&";
    public static final String j = "param";
    public static final String k = "__params";
    public static final String l = "secertKey";
    private static final String m = "func";
    private static final String n = "params";
    private static final String o = "channel";
    private static final String p = "tagurl";
    private WeakReference<WebViewClient> q;

    public BridgeHandler(WebViewClient webViewClient) {
        this.q = new WeakReference<>(webViewClient);
    }

    @Override // android.os.Handler
    public void handleMessage(Message message) {
        Method method;
        if (PatchProxy.proxy(new Object[]{message}, this, changeQuickRedirect, false, SDefine.eU, new Class[]{Message.class}, Void.TYPE).isSupported) {
            return;
        }
        super.handleMessage(message);
        if (this.q.get() == null || message == null) {
            return;
        }
        int i2 = message.what;
        if (i2 == 256) {
            final WebView webView = (WebView) message.obj;
            if (webView != null) {
                MainHandler.a().postDelayed(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.web.webview.webkit.BridgeHandler.1
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // java.lang.Runnable
                    public void run() {
                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, SDefine.eV, new Class[0], Void.TYPE).isSupported) {
                            return;
                        }
                        Logger.e("load:javascript:JsBridge._fetchQueue();");
                        WebView webView2 = webView;
                        if (webView2 != null) {
                            try {
                                webView2.loadUrl("javascript:JsBridge._fetchQueue();");
                            } catch (Exception e2) {
                                Log.w("", "", e2);
                            }
                        }
                    }
                }, 50L);
                return;
            }
            return;
        }
        if (i2 != 257) {
            return;
        }
        WebView webView2 = (WebView) message.obj;
        try {
            JSONArray jSONArray = new JSONArray(new String(com.xiaomi.gamecenter.sdk.utils.a.a(message.getData().getString(a.C0079a.g))));
            Logger.e(jSONArray.toString());
            int length = jSONArray.length();
            Class<?> cls = this.q.get().getClass();
            for (int i3 = 0; i3 < length; i3++) {
                JSONObject jSONObject = jSONArray.getJSONObject(i3);
                Logger.e(jSONObject.toString());
                String strOptString = jSONObject.optString(c);
                Logger.e(strOptString);
                String string = jSONObject.getString(m);
                JSONObject jSONObject2 = jSONObject.getJSONObject("params");
                Class<?>[] clsArr = {WebView.class, String.class, String.class, JSONObject.class};
                Object[] objArr = new Object[4];
                objArr[0] = webView2;
                objArr[3] = jSONObject2;
                try {
                    method = cls.getMethod(string, clsArr);
                    method.setAccessible(true);
                } catch (Throwable th) {
                    Log.w("", "", th);
                }
                if ("call".equalsIgnoreCase(strOptString)) {
                    objArr[1] = f;
                    String strOptString2 = jSONObject.optString(d);
                    Logger.e("callbackId:" + strOptString2);
                    objArr[2] = strOptString2;
                } else if ("event".equalsIgnoreCase(strOptString)) {
                    objArr[1] = f;
                    String strOptString3 = jSONObject.optString(e);
                    Logger.e("eventId:" + strOptString3);
                    objArr[2] = strOptString3;
                }
                method.invoke(this.q.get(), objArr);
            }
        } catch (JSONException e2) {
            Log.w("", "", e2);
        }
    }
}
