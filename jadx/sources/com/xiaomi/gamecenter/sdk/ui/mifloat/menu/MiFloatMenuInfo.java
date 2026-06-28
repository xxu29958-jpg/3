package com.xiaomi.gamecenter.sdk.ui.mifloat.menu;

import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class MiFloatMenuInfo {
    public static ChangeQuickRedirect changeQuickRedirect;
    private List<MiFloatMenuItemInfo> a;

    public static MiFloatMenuInfo a(JSONObject jSONObject) {
        JSONObject jSONObjectOptJSONObject;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{jSONObject}, null, changeQuickRedirect, true, 1526, new Class[]{JSONObject.class}, MiFloatMenuInfo.class);
        if (patchProxyResultProxy.isSupported) {
            return (MiFloatMenuInfo) patchProxyResultProxy.result;
        }
        if (jSONObject == null || (jSONObjectOptJSONObject = jSONObject.optJSONObject("data")) == null) {
            return null;
        }
        MiFloatMenuInfo miFloatMenuInfo = new MiFloatMenuInfo();
        JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("menu");
        if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() <= 0) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
            arrayList.add(MiFloatMenuItemInfo.a(jSONArrayOptJSONArray.optJSONObject(i)));
        }
        miFloatMenuInfo.a(arrayList);
        return miFloatMenuInfo;
    }

    public List<MiFloatMenuItemInfo> a() {
        return this.a;
    }

    public void a(MiAppEntry miAppEntry) {
        List<MiFloatMenuItemInfo> list;
        if (PatchProxy.proxy(new Object[]{miAppEntry}, this, changeQuickRedirect, false, 1527, new Class[]{MiAppEntry.class}, Void.TYPE).isSupported || (list = this.a) == null || list.size() <= 0) {
            return;
        }
        for (MiFloatMenuItemInfo miFloatMenuItemInfo : this.a) {
            if (miFloatMenuItemInfo.d() != 2) {
                miFloatMenuItemInfo.d();
            }
        }
    }

    public void a(List<MiFloatMenuItemInfo> list) {
        this.a = list;
    }
}
