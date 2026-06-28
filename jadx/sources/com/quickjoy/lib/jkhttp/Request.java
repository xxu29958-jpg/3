package com.quickjoy.lib.jkhttp;

import com.quickjoy.lib.jkhttp.Headers;
import cz.msebera.android.httpclient.client.methods.HttpPost;

/* JADX INFO: loaded from: classes.dex */
public class Request {
    private String a;
    private String b;
    private Parameter c;
    private Headers d;

    Request(Builder builder) {
        this.a = builder.a;
        this.b = builder.b;
        this.c = builder.c;
        this.d = builder.d;
    }

    public String getUrl() {
        return this.a;
    }

    public void setUrl(String url) {
        this.a = url;
    }

    public String getMethod() {
        return this.b;
    }

    public void setMethod(String method) {
        this.b = method;
    }

    public Parameter getParameter() {
        return this.c;
    }

    public void setParameter(Parameter parameter) {
        this.c = parameter;
    }

    public Headers getHeader() {
        return this.d;
    }

    public void setHeader(Headers header) {
        this.d = header;
    }

    public static class Builder {
        String a;
        Parameter c;
        String b = "GET";
        Headers d = new Headers.Builder().build();

        public Builder url(String url) {
            this.a = url;
            return this;
        }

        public Builder parameter(Parameter parameter) {
            this.c = parameter;
            return this;
        }

        public Builder get() {
            this.b = "GET";
            return this;
        }

        public Builder post() {
            this.b = HttpPost.METHOD_NAME;
            return this;
        }

        public Builder header(String name, String value) {
            this.d.setHeader(name, value);
            return this;
        }

        public Builder addHeader(String name, String value) {
            this.d.addHeader(name, value);
            return this;
        }

        public Request build() {
            if (this.a == null) {
                throw new IllegalStateException("url == null");
            }
            return new Request(this);
        }
    }
}
