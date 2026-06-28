package com.bantuxiaomi.net;

import com.quickjoy.lib.jkhttp.Response;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class ApiResult<T> {
    private T data;
    private JSONObject error;
    private boolean result;

    public boolean getResult() {
        return this.result;
    }

    public void setResult(boolean result) {
        this.result = result;
    }

    public JSONObject getError() {
        return this.error;
    }

    public void setError(JSONObject error) {
        this.error = error;
    }

    public T getData() {
        return this.data;
    }

    public void setData(T data) {
        this.data = data;
    }

    public ApiResult() {
    }

    public ApiResult(boolean result, JSONObject error, T data) {
        this.result = result;
        this.error = error;
        this.data = data;
    }

    public ApiResult(Response res) throws Exception {
        a(res.asJsonObject());
    }

    public ApiResult(JSONObject json) throws Exception {
        a(json);
    }

    private void a(JSONObject jSONObject) throws Exception {
        try {
            this.result = jSONObject.getBoolean("result");
            this.error = jSONObject.getJSONObject("error");
            try {
                this.data = (T) jSONObject.getJSONArray("data");
            } catch (Exception e) {
                try {
                    this.data = (T) jSONObject.getJSONObject("data");
                } catch (Exception e2) {
                    this.data = (T) jSONObject.getString("data");
                }
            }
        } catch (JSONException e3) {
            throw new Exception(String.valueOf(e3.getMessage()) + ":" + jSONObject.toString(), e3);
        }
    }
}
