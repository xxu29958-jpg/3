package com.xiaomi.gamecenter.sdk.protocol.login;

import android.content.Context;
import com.alipay.sdk.m.p0.c;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class MessageRequest_GetFaultNotice {
    private static final String b = "http://10.38.164.93:13101/gamesdk/notice/crash?";
    private static final String c = "https://migc.activity.g.mi.com/gamesdk/notice/crash?";
    public static ChangeQuickRedirect changeQuickRedirect;
    public MiAppEntry a;
    private Context d;
    private boolean e;

    public MessageRequest_GetFaultNotice(Context context, MiAppEntry miAppEntry) {
        this.e = false;
        this.a = miAppEntry;
        this.d = context;
        this.e = DebugUtils.b();
    }

    public FaultInfo a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1071, new Class[0], FaultInfo.class);
        if (patchProxyResultProxy.isSupported) {
            return (FaultInfo) patchProxyResultProxy.result;
        }
        if (this.a == null) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        try {
            sb.append(this.e ? b : c);
            sb.append("devAppId=" + this.a.getAppId());
            sb.append("&imeiMd5=" + Client.f);
            sb.append("&imeiSha1=" + Client.d);
            sb.append("&sdkVersion=SDK_MI_SP_3.4.7&sdkType=2");
            sb.append("&ua=" + URLEncoder.encode(Client.g, "UTF-8"));
            Logger.d("Fault Info Request=" + sb.toString());
            String str = "";
            try {
                HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(sb.toString()).openConnection();
                httpURLConnection.setDoOutput(false);
                httpURLConnection.setDoInput(true);
                httpURLConnection.setRequestMethod("GET");
                httpURLConnection.setUseCaches(true);
                httpURLConnection.setInstanceFollowRedirects(true);
                httpURLConnection.setConnectTimeout(c.n);
                httpURLConnection.connect();
                if (httpURLConnection.getResponseCode() == 200) {
                    BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(httpURLConnection.getInputStream()));
                    while (true) {
                        String line = bufferedReader.readLine();
                        if (line == null) {
                            break;
                        }
                        str = str + line + "\n";
                    }
                    httpURLConnection.disconnect();
                }
            } catch (Exception unused) {
            }
            return FaultInfo.a(new JSONObject(str));
        } catch (Exception unused2) {
            return null;
        }
    }
}
