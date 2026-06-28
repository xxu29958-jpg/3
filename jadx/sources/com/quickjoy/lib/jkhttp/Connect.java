package com.quickjoy.lib.jkhttp;

import com.loopj.android.http.AsyncHttpClient;
import com.quickjoy.lib.jkhttp.Headers;
import cz.msebera.android.httpclient.client.methods.HttpPost;
import cz.msebera.android.httpclient.client.utils.URLEncodedUtils;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.zip.GZIPInputStream;

/* JADX INFO: loaded from: classes.dex */
public class Connect {
    private String a;
    private String b;
    private Parameter c;
    private boolean d;
    private int e;
    private int f;
    private int g;
    private InputStream h;
    private byte[] i;
    private Headers j;
    private Headers k;

    Connect(Builder builder) {
        this.a = builder.a;
        this.b = builder.b;
        this.c = builder.c;
        this.e = builder.d;
        this.f = builder.e;
        this.d = builder.f;
        this.j = builder.g;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:45:0x0146 A[Catch: Exception -> 0x018a, TRY_LEAVE, TryCatch #4 {Exception -> 0x018a, blocks: (B:43:0x0142, B:45:0x0146), top: B:78:0x0142 }] */
    /* JADX WARN: Removed duplicated region for block: B:74:0x013f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:93:? A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public com.quickjoy.lib.jkhttp.Response doConnect() throws java.lang.Exception {
        /*
            Method dump skipped, instruction units count: 408
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.quickjoy.lib.jkhttp.Connect.doConnect():com.quickjoy.lib.jkhttp.Response");
    }

    private void a() throws Exception {
        HttpURLConnection urlConn = null;
        OutputStream postStream = null;
        try {
            try {
                URL mUrl = new URL(this.a);
                HttpURLConnection urlConn2 = (HttpURLConnection) mUrl.openConnection();
                urlConn2.setConnectTimeout(this.e);
                urlConn2.setReadTimeout(this.f);
                if (this.j != null && this.j.getHeaderMaps() != null) {
                    for (String name : this.j.getHeaderMaps().keySet()) {
                        urlConn2.setRequestProperty(name, this.j.getHeaderValue(name));
                    }
                }
                if (this.b.equalsIgnoreCase(HttpPost.METHOD_NAME)) {
                    urlConn2.setRequestMethod(HttpPost.METHOD_NAME);
                    urlConn2.setRequestProperty("Content-Type", URLEncodedUtils.CONTENT_TYPE);
                    urlConn2.setDoInput(true);
                    urlConn2.setDoOutput(true);
                    urlConn2.setUseCaches(false);
                    if (this.c != null && this.c.a != null && this.c.a.size() > 0) {
                        String postParam = this.c.toString();
                        byte[] bytes = postParam.getBytes("UTF-8");
                        urlConn2.setRequestProperty("Content-Length", Integer.toString(bytes.length));
                        postStream = urlConn2.getOutputStream();
                        postStream.write(bytes);
                        postStream.flush();
                    }
                } else if (this.b.equalsIgnoreCase("GET")) {
                    urlConn2.setRequestMethod("GET");
                } else {
                    throw new IllegalArgumentException("unsupported http method:" + this.b);
                }
                this.g = urlConn2.getResponseCode();
                this.h = urlConn2.getInputStream();
                this.k = new Headers.Builder().header(urlConn2.getHeaderFields()).build();
                if (this.h != null && AsyncHttpClient.ENCODING_GZIP.equals(urlConn2.getContentEncoding())) {
                    this.h = new GZIPInputStream(this.h);
                }
                this.i = InputStreamUtils.InputStreamToByte(this.h);
                try {
                    urlConn2.disconnect();
                } catch (Exception e) {
                }
                if (postStream != null) {
                    try {
                        postStream.close();
                    } catch (Exception e2) {
                    }
                }
                try {
                    if (this.h != null) {
                        this.h.close();
                    }
                } catch (Exception e3) {
                }
            } catch (Throwable th) {
                try {
                    urlConn.disconnect();
                } catch (Exception e4) {
                }
                if (0 != 0) {
                    try {
                        postStream.close();
                    } catch (Exception e5) {
                    }
                }
                try {
                    if (this.h != null) {
                        this.h.close();
                        throw th;
                    }
                    throw th;
                } catch (Exception e6) {
                    throw th;
                }
            }
        } catch (Exception e7) {
            throw e7;
        }
    }

    public static class Builder {
        String a;
        String b;
        Parameter c;
        int d;
        int e;
        boolean f;
        Headers g;

        public Builder url(String url) {
            this.a = url;
            return this;
        }

        public Builder method(String method) {
            this.b = method;
            return this;
        }

        public Builder connectTimeout(int connectTimeout) {
            this.d = connectTimeout;
            return this;
        }

        public Builder readTimeout(int readTimeout) {
            this.e = readTimeout;
            return this;
        }

        public Builder parameter(Parameter parameter) {
            this.c = parameter;
            return this;
        }

        public Builder headers(Headers headers) {
            this.g = headers;
            return this;
        }

        /* JADX WARN: Removed duplicated region for block: B:11:0x0025  */
        /* JADX WARN: Removed duplicated region for block: B:16:0x004b  */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public com.quickjoy.lib.jkhttp.Connect build() {
            /*
                Method dump skipped, instruction units count: 203
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.quickjoy.lib.jkhttp.Connect.Builder.build():com.quickjoy.lib.jkhttp.Connect");
        }
    }
}
