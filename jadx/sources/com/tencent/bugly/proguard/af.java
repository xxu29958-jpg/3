package com.tencent.bugly.proguard;

import android.content.Context;
import com.xiaomi.gamecenter.sdk.utils.RSASignature;
import cz.msebera.android.httpclient.client.methods.HttpPost;
import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.URL;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: compiled from: BUGLY */
/* JADX INFO: loaded from: classes.dex */
public final class af {
    static af a;
    protected Context b;
    public Map<String, String> c = null;

    af(Context context) {
        this.b = context;
    }

    /* JADX WARN: Can't wrap try/catch for region: R(9:(2:118|24)|(6:26|(1:28)(1:29)|30|110|31|37)(11:38|(1:48)(1:47)|(3:122|50|(4:52|108|53|54)(7:60|114|61|62|116|63|64))|72|(1:74)|75|112|76|94|129|128)|85|(1:87)|119|88|94|129|128) */
    /* JADX WARN: Code restructure failed: missing block: B:90:0x015c, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:91:0x015d, code lost:
    
        r4 = r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:92:0x0162, code lost:
    
        if (com.tencent.bugly.proguard.al.a(r4) == false) goto L93;
     */
    /* JADX WARN: Removed duplicated region for block: B:87:0x0155 A[Catch: all -> 0x014b, TRY_LEAVE, TryCatch #6 {all -> 0x014b, blocks: (B:24:0x0092, B:26:0x00a9, B:30:0x00ba, B:29:0x00b8, B:50:0x00e3, B:52:0x00eb, B:61:0x010f, B:63:0x011c, B:85:0x014f, B:87:0x0155, B:72:0x012e, B:75:0x013b), top: B:118:0x0092 }] */
    /* JADX WARN: Removed duplicated region for block: B:93:0x0164 A[PHI: r4 r6 r10 r11 r12
  0x0164: PHI (r4v9 java.lang.Throwable) = (r4v8 java.lang.Throwable), (r4v20 java.lang.Throwable) binds: [B:92:0x0162, B:80:0x0148] A[DONT_GENERATE, DONT_INLINE]
  0x0164: PHI (r6v8 int) = (r6v7 int), (r6v14 int) binds: [B:92:0x0162, B:80:0x0148] A[DONT_GENERATE, DONT_INLINE]
  0x0164: PHI (r10v6 java.lang.String) = (r10v5 java.lang.String), (r10v11 java.lang.String) binds: [B:92:0x0162, B:80:0x0148] A[DONT_GENERATE, DONT_INLINE]
  0x0164: PHI (r11v7 int) = (r11v6 int), (r11v10 int) binds: [B:92:0x0162, B:80:0x0148] A[DONT_GENERATE, DONT_INLINE]
  0x0164: PHI (r12v7 int) = (r12v6 int), (r12v13 int) binds: [B:92:0x0162, B:80:0x0148] A[DONT_GENERATE, DONT_INLINE]] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final byte[] a(java.lang.String r20, byte[] r21, com.tencent.bugly.proguard.aj r22, java.util.Map<java.lang.String, java.lang.String> r23) {
        /*
            Method dump skipped, instruction units count: 400
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.tencent.bugly.proguard.af.a(java.lang.String, byte[], com.tencent.bugly.proguard.aj, java.util.Map):byte[]");
    }

    private static Map<String, String> a(HttpURLConnection httpURLConnection) {
        HashMap map = new HashMap();
        Map<String, List<String>> headerFields = httpURLConnection.getHeaderFields();
        if (headerFields == null || headerFields.size() == 0) {
            return null;
        }
        for (String str : headerFields.keySet()) {
            List<String> list = headerFields.get(str);
            if (list.size() > 0) {
                map.put(str, list.get(0));
            }
        }
        return map;
    }

    private static byte[] b(HttpURLConnection httpURLConnection) {
        BufferedInputStream bufferedInputStream;
        if (httpURLConnection == null) {
            return null;
        }
        try {
            bufferedInputStream = new BufferedInputStream(httpURLConnection.getInputStream());
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArr = new byte[1024];
                while (true) {
                    int i = bufferedInputStream.read(bArr);
                    if (i <= 0) {
                        break;
                    }
                    byteArrayOutputStream.write(bArr, 0, i);
                }
                byteArrayOutputStream.flush();
                byte[] byteArray = byteArrayOutputStream.toByteArray();
                try {
                    bufferedInputStream.close();
                } catch (Throwable th) {
                    th.printStackTrace();
                }
                return byteArray;
            } catch (Throwable th2) {
                th = th2;
                try {
                    if (!al.a(th)) {
                        th.printStackTrace();
                    }
                    return null;
                } finally {
                    if (bufferedInputStream != null) {
                        try {
                            bufferedInputStream.close();
                        } catch (Throwable th3) {
                            th3.printStackTrace();
                        }
                    }
                }
            }
        } catch (Throwable th4) {
            th = th4;
            bufferedInputStream = null;
        }
    }

    private static HttpURLConnection a(String str, byte[] bArr, String str2, Map<String, String> map) {
        if (str == null) {
            al.e("destUrl is null.", new Object[0]);
            return null;
        }
        HttpURLConnection httpURLConnectionA = a(str2, str);
        if (httpURLConnectionA == null) {
            al.e("Failed to get HttpURLConnection object.", new Object[0]);
            return null;
        }
        try {
            httpURLConnectionA.setRequestProperty("wup_version", "3.0");
            if (map != null && map.size() > 0) {
                for (Map.Entry<String, String> entry : map.entrySet()) {
                    httpURLConnectionA.setRequestProperty(entry.getKey(), URLEncoder.encode(entry.getValue(), RSASignature.c));
                }
            }
            httpURLConnectionA.setRequestProperty("A37", URLEncoder.encode(str2, RSASignature.c));
            httpURLConnectionA.setRequestProperty("A38", URLEncoder.encode(str2, RSASignature.c));
            OutputStream outputStream = httpURLConnectionA.getOutputStream();
            if (bArr == null) {
                outputStream.write(0);
            } else {
                outputStream.write(bArr);
            }
            return httpURLConnectionA;
        } catch (Throwable th) {
            if (!al.a(th)) {
                th.printStackTrace();
            }
            al.e("Failed to upload, please check your network.", new Object[0]);
            return null;
        }
    }

    private static HttpURLConnection a(String str, String str2) {
        HttpURLConnection httpURLConnection;
        try {
            URL url = new URL(str2);
            if (an.a != null) {
                httpURLConnection = (HttpURLConnection) url.openConnection(an.a);
            } else if (str != null && str.toLowerCase(Locale.US).contains("wap")) {
                httpURLConnection = (HttpURLConnection) url.openConnection(new Proxy(Proxy.Type.HTTP, new InetSocketAddress(System.getProperty("http.proxyHost"), Integer.parseInt(System.getProperty("http.proxyPort")))));
            } else {
                httpURLConnection = (HttpURLConnection) url.openConnection();
            }
            httpURLConnection.setConnectTimeout(30000);
            httpURLConnection.setReadTimeout(10000);
            httpURLConnection.setDoOutput(true);
            httpURLConnection.setDoInput(true);
            httpURLConnection.setRequestMethod(HttpPost.METHOD_NAME);
            httpURLConnection.setUseCaches(false);
            httpURLConnection.setInstanceFollowRedirects(false);
            return httpURLConnection;
        } catch (Throwable th) {
            if (al.a(th)) {
                return null;
            }
            th.printStackTrace();
            return null;
        }
    }
}
