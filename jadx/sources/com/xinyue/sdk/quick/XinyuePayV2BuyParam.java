package com.xinyue.sdk.quick;

import android.util.Log;
import com.bantuxiaomi.entity.GameRoleInfo;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class XinyuePayV2BuyParam {
    public String ext;
    public GameRoleInfo roleInfo = null;
    public XinyuePayV2Product xinyueProduct;

    public String toJsonString() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("ext", this.ext);
            jSONObject.put("product", this.xinyueProduct.toJsonString());
            return jSONObject.toString();
        } catch (JSONException unused) {
            Log.e("[XinyuePayParam]", "Json 解析错误!");
            return "";
        }
    }

    public String toString() {
        return a.a("XinyuePayParam{, xinyueProduct=").append(this.xinyueProduct).append(", ext='").append(this.ext).append('\'').append('}').toString();
    }
}
