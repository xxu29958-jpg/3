package com.xiaomi.gamecenter.sdk.hy.dj.http;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import com.alipay.sdk.m.s.a;
import com.xiaomi.gamecenter.sdk.ChannelPreference;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.oauth.jar.BuildConfig;
import com.xiaomi.gamecenter.sdk.pay.SDKConfig;
import com.xiaomi.gamecenter.sdk.request.MiHttpUtils;
import com.xiaomi.gamecenter.sdk.request.QHttpRequest;
import com.xiaomi.gamecenter.sdk.request.QHttpResponse;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import java.io.UnsupportedEncodingException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

/* JADX INFO: loaded from: classes3.dex */
public class RestClient {
    private static Context a;
    private static volatile RestClient b;
    private static final Handler c = new Handler(Looper.getMainLooper());
    public static ChangeQuickRedirect changeQuickRedirect;

    public RestClient(Context context) {
        a = context;
    }

    public static String a(Map<String, String> map) {
        StringBuilder sb;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{map}, null, changeQuickRedirect, true, 770, new Class[]{Map.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        ArrayList arrayList = new ArrayList(map.keySet());
        Collections.sort(arrayList);
        String string = "";
        for (int i = 0; i < arrayList.size(); i++) {
            String str = (String) arrayList.get(i);
            String str2 = map.get(str);
            if (!TextUtils.isEmpty(str2)) {
                if (i == arrayList.size() - 1) {
                    sb = new StringBuilder();
                    sb.append(string);
                    sb.append(str);
                    sb.append("=");
                    sb.append(str2);
                } else {
                    sb = new StringBuilder();
                    sb.append(string);
                    sb.append(str);
                    sb.append("=");
                    sb.append(str2);
                    sb.append(a.n);
                }
                string = sb.toString();
            }
        }
        return string;
    }

    public static void a(Context context) {
        if (!PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 767, new Class[]{Context.class}, Void.TYPE).isSupported && b == null) {
            b = new RestClient(context);
        }
    }

    public static void a(final String str, final Map<String, String> map, final RequestListener requestListener) {
        if (PatchProxy.proxy(new Object[]{str, map, requestListener}, null, changeQuickRedirect, true, 768, new Class[]{String.class, Map.class, RequestListener.class}, Void.TYPE).isSupported) {
            return;
        }
        requestListener.a();
        new Thread(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.hy.dj.http.RestClient.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                byte[] bytes;
                if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 771, new Class[0], Void.TYPE).isSupported) {
                    return;
                }
                try {
                    bytes = RestClient.a((Map<String, String>) map).getBytes("UTF-8");
                } catch (UnsupportedEncodingException unused) {
                    bytes = null;
                }
                if (bytes == null) {
                    RestClient.c.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.hy.dj.http.RestClient.1.1
                        public static ChangeQuickRedirect changeQuickRedirect;

                        @Override // java.lang.Runnable
                        public void run() {
                            if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 772, new Class[0], Void.TYPE).isSupported) {
                                return;
                            }
                            requestListener.b("http 错误");
                            requestListener.b();
                        }
                    });
                    return;
                }
                final QHttpResponse qHttpResponseA = new MiHttpUtils().a(QHttpRequest.a(str, QHttpRequest.RequestMethod.POST, bytes, null, false), false);
                RestClient.c.post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.hy.dj.http.RestClient.1.2
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // java.lang.Runnable
                    public void run() {
                        RequestListener requestListener2;
                        StringBuilder sb;
                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 773, new Class[0], Void.TYPE).isSupported) {
                            return;
                        }
                        QHttpResponse qHttpResponse = qHttpResponseA;
                        if (qHttpResponse == null) {
                            requestListener2 = requestListener;
                            sb = new StringBuilder("request error ");
                            sb.append(qHttpResponseA);
                        } else if (qHttpResponse.f() == 200) {
                            requestListener.a(new String(qHttpResponseA.a()));
                            requestListener.b();
                        } else {
                            requestListener2 = requestListener;
                            sb = new StringBuilder("request error ");
                            sb.append(qHttpResponseA.f());
                        }
                        requestListener2.b(sb.toString());
                        requestListener.b();
                    }
                });
            }
        }).start();
    }

    public static Map<String, Object> b(Context context) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 769, new Class[]{Context.class}, Map.class);
        if (patchProxyResultProxy.isSupported) {
            return (Map) patchProxyResultProxy.result;
        }
        HashMap map = new HashMap();
        map.put(ChannelPreference.b, Client.c);
        try {
            map.put("imsi", Client.h);
        } catch (Exception unused) {
        }
        map.put(OneTrackParams.CommonParams.UA, Client.g);
        map.put("clientType", "android");
        map.put("carrierInfo", Client.k);
        map.put("channelId", Client.i(context));
        map.put("sdkVersion", BuildConfig.m);
        map.put("nonceStr", UUID.randomUUID().toString());
        map.put("timeStamp", System.currentTimeMillis() + "");
        map.put("publishChannel", SDKConfig.a);
        map.put("oaid", Client.getOAID());
        if (DebugUtils.b()) {
            map.put("remoteIp", "218.94.62.44");
        }
        return map;
    }

    public RestClient a() {
        return b;
    }
}
