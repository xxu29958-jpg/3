package com.quickjoy.lib.jkhttp;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class Response {
    private int a;
    private byte[] b;
    private Headers c;

    Response(Builder builder) {
        this.a = builder.a;
        this.b = builder.b;
        this.c = builder.c;
    }

    public final int getResponseCode() {
        return this.a;
    }

    public final boolean isSuccessful() {
        return this.a >= 200 && this.a < 300;
    }

    public final byte[] getResponseStream() {
        return this.b;
    }

    public final Headers getHeaders() {
        return this.c;
    }

    public final String asString() {
        try {
            String str = InputStreamUtils.byteToString(this.b);
            return str;
        } catch (Exception e) {
            return null;
        }
    }

    public final JSONObject asJsonObject() throws JSONException {
        return new JSONObject(asString());
    }

    public final JSONArray asJsonArray() throws JSONException {
        return asString().length() == 0 ? new JSONArray() : new JSONArray(asString());
    }

    public static class Builder {
        int a = -1;
        byte[] b;
        Headers c;

        public Builder code(int responseCode) {
            this.a = responseCode;
            return this;
        }

        public Builder responseStream(byte[] responseStream) {
            this.b = responseStream;
            return this;
        }

        public Builder header(Headers header) {
            this.c = header;
            return this;
        }

        public Response build() {
            return new Response(this);
        }
    }
}
