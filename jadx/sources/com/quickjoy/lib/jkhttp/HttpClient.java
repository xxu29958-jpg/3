package com.quickjoy.lib.jkhttp;

import com.quickjoy.lib.jkhttp.Connect;
import cz.msebera.android.httpclient.HttpHeaders;

/* JADX INFO: loaded from: classes.dex */
public class HttpClient {
    private int a;
    private int b;
    private Request c;

    public HttpClient() {
        this(new Builder());
    }

    HttpClient(Builder builder) {
        this.a = builder.a;
        this.b = builder.b;
    }

    public int setConnectTimeout() {
        return this.a;
    }

    public int setReadTimeout() {
        return this.b;
    }

    public static class Builder {
        int a = 5000;
        int b = 5000;

        public Builder connectTimeout(int connectTimeout) {
            this.a = connectTimeout;
            return this;
        }

        public Builder readTimeout(int readTimeout) {
            this.b = readTimeout;
            return this;
        }

        public HttpClient build() {
            return new HttpClient(this);
        }
    }

    public HttpClient newCall(Request request) {
        this.c = request;
        return this;
    }

    public Response excute() throws Exception {
        Response response = new Connect.Builder().connectTimeout(this.a).readTimeout(this.b).method(this.c.getMethod()).url(this.c.getUrl()).parameter(this.c.getParameter()).build().doConnect();
        if (response.getResponseCode() == 301 || response.getResponseCode() == 302) {
            String newUrl = response.getHeaders().getHeaderValue(HttpHeaders.LOCATION);
            this.c.setUrl(newUrl);
            return new Connect.Builder().connectTimeout(this.a).readTimeout(this.b).method(this.c.getMethod()).url(newUrl).parameter(this.c.getParameter()).build().doConnect();
        }
        return response;
    }
}
