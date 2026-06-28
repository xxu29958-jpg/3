package cn.thinkingdata.core.network;

import cz.msebera.android.httpclient.client.methods.HttpPost;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.net.HttpURLConnection;
import java.net.ProtocolException;
import java.net.URL;
import java.util.Map;
import java.util.zip.GZIPOutputStream;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLSocketFactory;

/* JADX INFO: loaded from: classes.dex */
public class RealCall implements Call {
    private static final String TAG = "ThinkingAnalytics.RealCall";
    final TEHttpClient client;
    final Request originalRequest;

    class AsyncCall implements Runnable {
        private final TEHttpCallback responseCallback;

        public AsyncCall(TEHttpCallback tEHttpCallback) {
            this.responseCallback = tEHttpCallback;
        }

        @Override // java.lang.Runnable
        public void run() throws Throwable {
            try {
                this.responseCallback.onResponse(RealCall.this.performRequest());
            } catch (IOException e) {
                this.responseCallback.onError(e.getMessage());
            }
        }
    }

    private RealCall(TEHttpClient tEHttpClient, Request request) {
        this.client = tEHttpClient;
        this.originalRequest = request;
    }

    private String encodeData(String str) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(str.getBytes().length);
        GZIPOutputStream gZIPOutputStream = new GZIPOutputStream(byteArrayOutputStream);
        gZIPOutputStream.write(str.getBytes());
        gZIPOutputStream.close();
        byteArrayOutputStream.toByteArray();
        byteArrayOutputStream.close();
        return "";
    }

    private HttpURLConnection getHttpURLConnection() throws ProtocolException {
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(this.originalRequest.url).openConnection();
        SSLSocketFactory sSLSocketFactory = this.client.sslSocketFactory;
        if (sSLSocketFactory != null && (httpURLConnection instanceof HttpsURLConnection)) {
            ((HttpsURLConnection) httpURLConnection).setSSLSocketFactory(sSLSocketFactory);
        }
        httpURLConnection.setConnectTimeout(this.client.connectTimeout);
        httpURLConnection.setReadTimeout(this.client.readTimeout);
        if (HttpPost.METHOD_NAME.equals(this.originalRequest.method)) {
            httpURLConnection.setDoOutput(true);
        }
        httpURLConnection.setRequestMethod(this.originalRequest.method);
        return httpURLConnection;
    }

    static RealCall newRealCall(TEHttpClient tEHttpClient, Request request) {
        return new RealCall(tEHttpClient, request);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:26:0x0077 A[Catch: all -> 0x00c9, TRY_LEAVE, TryCatch #0 {all -> 0x00c9, blocks: (B:22:0x005d, B:24:0x0063, B:26:0x0077, B:43:0x00b6, B:44:0x00c8), top: B:70:0x005d }] */
    /* JADX WARN: Removed duplicated region for block: B:43:0x00b6 A[Catch: all -> 0x00c9, TRY_ENTER, TryCatch #0 {all -> 0x00c9, blocks: (B:22:0x005d, B:24:0x0063, B:26:0x0077, B:43:0x00b6, B:44:0x00c8), top: B:70:0x005d }] */
    /* JADX WARN: Removed duplicated region for block: B:62:0x00f1  */
    /* JADX WARN: Removed duplicated region for block: B:71:0x00ec A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:77:0x00e7 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:83:0x00e2 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:95:0x00dd A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:98:? A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public java.lang.String performRequest() throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 245
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: cn.thinkingdata.core.network.RealCall.performRequest():java.lang.String");
    }

    private void setHeaders(HttpURLConnection httpURLConnection) {
        Map<String, String> map = this.originalRequest.headers;
        if (map.size() > 0) {
            for (String str : map.keySet()) {
                httpURLConnection.setRequestProperty(str, map.get(str));
            }
        }
    }

    @Override // cn.thinkingdata.core.network.Call
    public void enqueue(TEHttpCallback tEHttpCallback) {
        tEHttpCallback.callBackOnMainThread = this.originalRequest.callBackOnMainThread;
        this.client.dispatcher.execute(new AsyncCall(tEHttpCallback));
    }

    @Override // cn.thinkingdata.core.network.Call
    public String execute() {
        return performRequest();
    }
}
