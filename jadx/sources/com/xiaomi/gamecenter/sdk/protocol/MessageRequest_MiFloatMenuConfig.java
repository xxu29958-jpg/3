package com.xiaomi.gamecenter.sdk.protocol;

import android.content.Context;
import android.text.TextUtils;
import com.alipay.sdk.m.p0.c;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuInfo;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class MessageRequest_MiFloatMenuConfig {
    private static final String a = Logger.DEF_TAG + ".MiFloatMenuConfig";
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static final String e = "http://10.38.164.188/knights/contentapi/setting/sdk/menu/list?";
    private static final String f = "https://app.knights.mi.com/knights/contentapi/setting/sdk/menu/list?";
    private MiAppEntry b;
    private Context c;
    private boolean d;

    public MessageRequest_MiFloatMenuConfig(Context context, MiAppEntry miAppEntry) {
        this.d = false;
        this.c = context;
        this.b = miAppEntry;
        this.d = DebugUtils.b();
    }

    public MiFloatMenuInfo a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1039, new Class[0], MiFloatMenuInfo.class);
        if (patchProxyResultProxy.isSupported) {
            return (MiFloatMenuInfo) patchProxyResultProxy.result;
        }
        if (this.b == null) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        try {
            sb.append(this.d ? e : f);
            sb.append("devAppId=" + this.b.getAppId());
            sb.append("&imeiMd5=" + Client.f);
            sb.append("&imeiSha1=" + Client.e);
            sb.append("&sdkVersion=SDK_MI_SP_3.4.7");
            sb.append("&ua=" + URLEncoder.encode(Client.g, "UTF-8"));
            Logger.d(a, "Menu Info request=" + sb.toString());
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
            String str2 = a;
            Logger.d(str2, "Menu Info response = " + str);
            if (TextUtils.isEmpty(str)) {
                return null;
            }
            JSONObject jSONObject = new JSONObject(str);
            if (jSONObject.optInt("errCode") == 200) {
                com.xiaomi.gamecenter.sdk.ui.mifloat.utils.c.a(this.b.getAppId(), com.xiaomi.gamecenter.sdk.utils.a.a(str.getBytes()));
            }
            Logger.d(str2, "Menu Info Result=" + jSONObject.toString());
            return MiFloatMenuInfo.a(jSONObject);
        } catch (Exception unused2) {
            return null;
        }
    }
}
