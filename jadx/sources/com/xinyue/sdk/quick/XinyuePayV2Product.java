package com.xinyue.sdk.quick;

import android.util.Log;
import com.xiaomi.onetrack.c.y;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class XinyuePayV2Product {
    public Object channelProductId;
    public Object channelProductInfo;
    public Object metaInfo;
    public String appId = "";
    public int status = 0;
    public String xinyueProductId = "";
    public String productName = "";
    public String productDes = "";
    public double amount = 0.0d;

    public void initWithJsonObject(JSONObject jSONObject) {
        try {
            this.appId = jSONObject.getString(y.b);
            this.status = jSONObject.getInt("status");
            this.metaInfo = jSONObject.get("data");
            this.xinyueProductId = jSONObject.getString("productId");
            this.productName = jSONObject.getString("productName");
            this.productDes = jSONObject.getString("productDes");
            this.amount = jSONObject.getDouble("productAmount");
            this.channelProductId = jSONObject.get("productChannelInfo");
        } catch (JSONException e) {
            e.printStackTrace();
            Log.e("[Error]", "initWithJsonObject: " + e);
        }
    }

    public void setInfoWithJsonString(String str) {
        try {
            initWithJsonObject(new JSONObject(str));
        } catch (JSONException e) {
            Log.e("[Error]", "initWithJsonObject: " + e);
        }
    }

    public String toJsonString() {
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put(y.b, this.appId);
            jSONObject.put("status", this.status);
            jSONObject.put("xinyueProductId", this.xinyueProductId);
            jSONObject.put("productName", this.productName);
            jSONObject.put("productDes", this.productDes);
            jSONObject.put("amount", this.amount);
            jSONObject.put("channelProductId", this.channelProductId);
            jSONObject.put("metaInfo", this.metaInfo);
            jSONObject.put("channelProductInfo", this.channelProductInfo);
            return jSONObject.toString();
        } catch (JSONException e) {
            Log.e("[Error]", "initWithJsonObject: " + e);
            return "";
        }
    }

    public String toString() {
        return toJsonString();
    }
}
