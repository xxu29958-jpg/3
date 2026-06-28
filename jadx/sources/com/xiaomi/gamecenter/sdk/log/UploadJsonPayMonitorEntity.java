package com.xiaomi.gamecenter.sdk.log;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class UploadJsonPayMonitorEntity {
    public static ChangeQuickRedirect changeQuickRedirect;
    private List<UploadJsonLogEntity> a;
    private MonitorData b;

    public UploadJsonPayMonitorEntity(List<UploadJsonLogEntity> list, MonitorData monitorData) {
        this.a = list;
        this.b = monitorData;
    }

    public List<UploadJsonLogEntity> a() {
        return this.a;
    }

    public void a(MonitorData monitorData) {
        this.b = monitorData;
    }

    public void a(List<UploadJsonLogEntity> list) {
        this.a = list;
    }

    public MonitorData b() {
        return this.b;
    }

    public JSONObject c() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 956, new Class[0], JSONObject.class);
        if (patchProxyResultProxy.isSupported) {
            return (JSONObject) patchProxyResultProxy.result;
        }
        JSONObject jSONObject = new JSONObject();
        JSONArray jSONArray = new JSONArray();
        try {
            Iterator<UploadJsonLogEntity> it = this.a.iterator();
            while (it.hasNext()) {
                jSONArray.put(it.next().a());
            }
            jSONObject.put("logList", jSONArray);
            MonitorData monitorData = this.b;
            if (monitorData != null) {
                jSONObject.put("monitorInfo", monitorData.d());
            }
            return jSONObject;
        } catch (JSONException e) {
            Logger.d("UploadJsonPayMonitorEntity_toJson_ex:" + Logger.getStackTraceString(e));
            return jSONObject;
        }
    }
}
