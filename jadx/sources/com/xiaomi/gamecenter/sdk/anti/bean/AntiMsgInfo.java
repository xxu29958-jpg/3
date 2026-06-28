package com.xiaomi.gamecenter.sdk.anti.bean;

import android.util.Log;
import com.alipay.sdk.m.x.d;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import cz.msebera.android.httpclient.HttpStatus;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class AntiMsgInfo {
    public static ChangeQuickRedirect changeQuickRedirect;
    private AntiText a;
    private List<AntiText> b;
    private AntiText c;

    public AntiMsgInfo(AntiText antiText, List<AntiText> list, AntiText antiText2) {
        this.a = antiText;
        this.c = antiText2;
        this.b = list;
    }

    public static AntiMsgInfo a(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 421, new Class[]{String.class}, AntiMsgInfo.class);
        if (patchProxyResultProxy.isSupported) {
            return (AntiMsgInfo) patchProxyResultProxy.result;
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject(d.v);
            JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject(SDefine.cj);
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("content");
            if (jSONObjectOptJSONObject != null && jSONArrayOptJSONArray != null && jSONArrayOptJSONArray.length() > 0) {
                AntiText antiText = new AntiText(jSONObjectOptJSONObject);
                AntiText antiText2 = jSONObjectOptJSONObject2 != null ? new AntiText(jSONObjectOptJSONObject2) : null;
                int length = jSONArrayOptJSONArray.length();
                ArrayList arrayList = new ArrayList();
                for (int i = 0; i < length; i++) {
                    arrayList.add(new AntiText(jSONArrayOptJSONArray.getJSONObject(i)));
                }
                Collections.sort(arrayList, new Comparator<AntiText>() { // from class: com.xiaomi.gamecenter.sdk.anti.bean.AntiMsgInfo.1
                    public static ChangeQuickRedirect changeQuickRedirect;

                    public int a(AntiText antiText3, AntiText antiText4) {
                        PatchProxyResult patchProxyResultProxy2 = PatchProxy.proxy(new Object[]{antiText3, antiText4}, this, changeQuickRedirect, false, HttpStatus.SC_UNPROCESSABLE_ENTITY, new Class[]{AntiText.class, AntiText.class}, Integer.TYPE);
                        return patchProxyResultProxy2.isSupported ? ((Integer) patchProxyResultProxy2.result).intValue() : antiText3.a() - antiText4.a();
                    }

                    @Override // java.util.Comparator
                    public /* synthetic */ int compare(AntiText antiText3, AntiText antiText4) {
                        PatchProxyResult patchProxyResultProxy2 = PatchProxy.proxy(new Object[]{antiText3, antiText4}, this, changeQuickRedirect, false, HttpStatus.SC_LOCKED, new Class[]{Object.class, Object.class}, Integer.TYPE);
                        return patchProxyResultProxy2.isSupported ? ((Integer) patchProxyResultProxy2.result).intValue() : a(antiText3, antiText4);
                    }
                });
                return new AntiMsgInfo(antiText, arrayList, antiText2);
            }
        } catch (JSONException e) {
            Logger.e("AntiMsgInfo", Log.getStackTraceString(e));
        }
        return null;
    }

    public AntiText a() {
        return this.a;
    }

    public void a(AntiText antiText) {
        this.a = antiText;
    }

    public void a(List<AntiText> list) {
        this.b = list;
    }

    public List<AntiText> b() {
        return this.b;
    }

    public void b(AntiText antiText) {
        this.c = antiText;
    }

    public AntiText c() {
        return this.c;
    }
}
