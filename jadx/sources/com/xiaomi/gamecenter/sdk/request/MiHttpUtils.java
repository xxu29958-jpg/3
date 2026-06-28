package com.xiaomi.gamecenter.sdk.request;

import com.loopj.android.http.AsyncHttpClient;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import cz.msebera.android.httpclient.client.methods.HttpPost;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.ProtocolException;
import java.net.URL;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public final class MiHttpUtils {
    public static final int a = 15000;
    public static ChangeQuickRedirect changeQuickRedirect;

    private void a(QHttpRequest qHttpRequest, HttpURLConnection httpURLConnection) {
        if (PatchProxy.proxy(new Object[]{qHttpRequest, httpURLConnection}, this, changeQuickRedirect, false, 1079, new Class[]{QHttpRequest.class, HttpURLConnection.class}, Void.TYPE).isSupported) {
            return;
        }
        httpURLConnection.setConnectTimeout(a);
        httpURLConnection.setReadTimeout(qHttpRequest.d());
        httpURLConnection.setRequestProperty("Connection", "close");
    }

    private QHttpResponse c(QHttpRequest qHttpRequest, boolean z) {
        Throwable th;
        InputStream inputStream;
        Throwable th2;
        InputStream inputStream2;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{qHttpRequest, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 1077, new Class[]{QHttpRequest.class, Boolean.TYPE}, QHttpResponse.class);
        if (patchProxyResultProxy.isSupported) {
            return (QHttpResponse) patchProxyResultProxy.result;
        }
        QHttpResponse qHttpResponse = new QHttpResponse();
        Logger.d("MiHttpUtils", "HttpUtils start request :" + qHttpRequest.a());
        DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.io).eventType(OneTrackParams.OneTrackEventType.EVENT_MILINK).trackId(qHttpRequest.a()).build());
        try {
            HttpURLConnection httpURLConnectionB = b(qHttpRequest, z);
            if (httpURLConnectionB == null) {
                return null;
            }
            httpURLConnectionB.connect();
            int responseCode = httpURLConnectionB.getResponseCode();
            qHttpResponse.g = responseCode;
            Logger.d("MiHttpUtils", "HttpUtils response code:" + responseCode);
            if (responseCode != 200) {
                if (responseCode == 403 || responseCode == 400) {
                    try {
                        if (httpURLConnectionB.getContent() != null) {
                            inputStream2 = httpURLConnectionB.getInputStream();
                            try {
                                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream2));
                                while (bufferedReader.readLine() != null) {
                                }
                                bufferedReader.close();
                            } catch (IOException unused) {
                                if (inputStream2 != null) {
                                    inputStream2.close();
                                }
                            } catch (Throwable th3) {
                                th2 = th3;
                                if (inputStream2 == null) {
                                    throw th2;
                                }
                                inputStream2.close();
                                throw th2;
                            }
                        } else {
                            inputStream2 = null;
                        }
                        Map<String, List<String>> headerFields = httpURLConnectionB.getHeaderFields();
                        if (headerFields != null && headerFields.size() > 0) {
                            Iterator<Map.Entry<String, List<String>>> it = headerFields.entrySet().iterator();
                            while (it.hasNext()) {
                                it.next().getValue().toString();
                            }
                        }
                        if (inputStream2 != null) {
                            inputStream2.close();
                            return qHttpResponse;
                        }
                    } catch (IOException unused2) {
                        inputStream2 = null;
                    } catch (Throwable th4) {
                        th2 = th4;
                        inputStream2 = null;
                    }
                }
                return qHttpResponse;
            }
            try {
                StringBuilder sb = new StringBuilder();
                inputStream = httpURLConnectionB.getInputStream();
                try {
                    BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(inputStream));
                    while (true) {
                        String line = bufferedReader2.readLine();
                        if (line == null) {
                            break;
                        }
                        sb.append(line);
                        sb.append("\n");
                    }
                    bufferedReader2.close();
                    qHttpResponse.b = sb.toString().getBytes();
                    if (inputStream != null) {
                        inputStream.close();
                    }
                    DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.ip).eventType(OneTrackParams.OneTrackEventType.EVENT_MILINK).trackId(qHttpRequest.a).build());
                    return qHttpResponse;
                } catch (IOException unused3) {
                    if (inputStream != null) {
                        inputStream.close();
                    }
                    return null;
                } catch (Throwable th5) {
                    th = th5;
                    if (inputStream == null) {
                        throw th;
                    }
                    inputStream.close();
                    throw th;
                }
            } catch (IOException unused4) {
                inputStream = null;
            } catch (Throwable th6) {
                th = th6;
                inputStream = null;
            }
        } catch (ProtocolException | IOException | Exception unused5) {
        }
    }

    public QHttpResponse a(QHttpRequest qHttpRequest, boolean z) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{qHttpRequest, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 1076, new Class[]{QHttpRequest.class, Boolean.TYPE}, QHttpResponse.class);
        return patchProxyResultProxy.isSupported ? (QHttpResponse) patchProxyResultProxy.result : c(qHttpRequest, z);
    }

    public HttpURLConnection b(QHttpRequest qHttpRequest, boolean z) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{qHttpRequest, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 1078, new Class[]{QHttpRequest.class, Boolean.TYPE}, HttpURLConnection.class);
        if (patchProxyResultProxy.isSupported) {
            return (HttpURLConnection) patchProxyResultProxy.result;
        }
        HttpURLConnection httpURLConnection = null;
        try {
            if (qHttpRequest.b == null || qHttpRequest.b.length <= 0) {
                HttpURLConnection httpURLConnection2 = (HttpURLConnection) new URL(qHttpRequest.a).openConnection();
                try {
                    httpURLConnection2.setRequestMethod("GET");
                    a(qHttpRequest, httpURLConnection2);
                    return httpURLConnection2;
                } catch (Exception unused) {
                    httpURLConnection = httpURLConnection2;
                }
            } else {
                HttpURLConnection httpURLConnection3 = (HttpURLConnection) new URL(qHttpRequest.a).openConnection();
                try {
                    httpURLConnection3.setRequestMethod(HttpPost.METHOD_NAME);
                    httpURLConnection3.setRequestProperty("Content-Type", qHttpRequest.d);
                    httpURLConnection3.setRequestProperty("Content-Encoding", z ? AsyncHttpClient.ENCODING_GZIP : "");
                    for (String str : qHttpRequest.e().keySet()) {
                        httpURLConnection3.setRequestProperty(str, qHttpRequest.e().get(str));
                    }
                    httpURLConnection3.setFixedLengthStreamingMode(qHttpRequest.b.length);
                    httpURLConnection3.setDoOutput(true);
                    a(qHttpRequest, httpURLConnection3);
                    BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(httpURLConnection3.getOutputStream());
                    bufferedOutputStream.write(qHttpRequest.b);
                    bufferedOutputStream.flush();
                    bufferedOutputStream.close();
                    return httpURLConnection3;
                } catch (Exception unused2) {
                    httpURLConnection = httpURLConnection3;
                }
            }
        } catch (Exception unused3) {
        }
        return httpURLConnection;
    }
}
