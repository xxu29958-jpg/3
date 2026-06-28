package com.xiaomi.gamecenter.reportsdk.io;

import android.text.TextUtils;
import android.util.Log;
import com.loopj.android.http.AsyncHttpClient;
import com.xiaomi.gamecenter.sdk.utils.RSASignature;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.URL;
import java.util.zip.GZIPOutputStream;
import javax.net.ssl.HttpsURLConnection;

/* JADX INFO: loaded from: classes3.dex */
public class NetworkUtils {
    public static final String TAG = "NetworkUtils";

    public NetworkUtils() {
        throw new UnsupportedOperationException("u can't instantiate me...");
    }

    public static String convertStreamToString(InputStream inputStream) {
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream));
        StringBuilder sb = new StringBuilder();
        while (true) {
            try {
                try {
                    String line = bufferedReader.readLine();
                    if (line != null) {
                        sb.append(line);
                    }
                } catch (IOException e) {
                    Log.w(TAG, "convertStreamToString: ", e);
                }
                try {
                    break;
                } catch (IOException e2) {
                }
            } finally {
                try {
                    inputStream.close();
                } catch (IOException e22) {
                    Log.w(TAG, "convertStreamToString: ", e22);
                }
            }
        }
        return sb.toString();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:20:0x0057  */
    /* JADX WARN: Type inference failed for: r4v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r4v2 */
    /* JADX WARN: Type inference failed for: r4v5, types: [java.net.HttpURLConnection] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.lang.String get(java.lang.String r4) throws java.lang.Throwable {
        /*
            r0 = 0
            java.net.URL r1 = new java.net.URL     // Catch: java.lang.Throwable -> L29 java.lang.Exception -> L2e
            r1.<init>(r4)     // Catch: java.lang.Throwable -> L29 java.lang.Exception -> L2e
            java.net.URLConnection r4 = r1.openConnection()     // Catch: java.lang.Throwable -> L29 java.lang.Exception -> L2e
            java.net.HttpURLConnection r4 = (java.net.HttpURLConnection) r4     // Catch: java.lang.Throwable -> L29 java.lang.Exception -> L2e
            java.lang.String r0 = "GET"
            r4.setRequestMethod(r0)     // Catch: java.lang.Exception -> L27 java.lang.Throwable -> L54
            r0 = 30000(0x7530, float:4.2039E-41)
            r4.setReadTimeout(r0)     // Catch: java.lang.Exception -> L27 java.lang.Throwable -> L54
            r4.setConnectTimeout(r0)     // Catch: java.lang.Exception -> L27 java.lang.Throwable -> L54
            int r0 = r4.getResponseCode()     // Catch: java.lang.Exception -> L27 java.lang.Throwable -> L54
            java.lang.String r0 = java.lang.String.valueOf(r0)     // Catch: java.lang.Exception -> L27 java.lang.Throwable -> L54
            if (r4 == 0) goto L26
            r4.disconnect()
        L26:
            return r0
        L27:
            r0 = move-exception
            goto L32
        L29:
            r4 = move-exception
            r3 = r0
            r0 = r4
            r4 = r3
            goto L55
        L2e:
            r4 = move-exception
            r3 = r0
            r0 = r4
            r4 = r3
        L32:
            java.io.StringWriter r1 = new java.io.StringWriter     // Catch: java.lang.Throwable -> L54
            r1.<init>()     // Catch: java.lang.Throwable -> L54
            java.io.PrintWriter r2 = new java.io.PrintWriter     // Catch: java.lang.Throwable -> L54
            r2.<init>(r1)     // Catch: java.lang.Throwable -> L54
            r0.printStackTrace(r2)     // Catch: java.lang.Throwable -> L54
            r2.flush()     // Catch: java.lang.Throwable -> L54
            java.lang.String r0 = r1.toString()     // Catch: java.lang.Throwable -> L54
            java.lang.String r1 = "\n"
            java.lang.String r2 = ""
            java.lang.String r0 = r0.replaceAll(r1, r2)     // Catch: java.lang.Throwable -> L54
            if (r4 == 0) goto L53
            r4.disconnect()
        L53:
            return r0
        L54:
            r0 = move-exception
        L55:
            if (r4 == 0) goto L5a
            r4.disconnect()
        L5a:
            throw r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.reportsdk.io.NetworkUtils.get(java.lang.String):java.lang.String");
    }

    public static String getStringFromInputStream(InputStream inputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[1024];
        while (true) {
            int i = inputStream.read(bArr);
            if (i == -1) {
                inputStream.close();
                String string = byteArrayOutputStream.toString();
                byteArrayOutputStream.close();
                return string;
            }
            byteArrayOutputStream.write(bArr, 0, i);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:63:0x00de A[Catch: IOException -> 0x00da, TRY_LEAVE, TryCatch #2 {IOException -> 0x00da, blocks: (B:59:0x00d6, B:63:0x00de), top: B:71:0x00d6 }] */
    /* JADX WARN: Removed duplicated region for block: B:71:0x00d6 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r2v0 */
    /* JADX WARN: Type inference failed for: r2v1, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r2v13 */
    /* JADX WARN: Type inference failed for: r2v14 */
    /* JADX WARN: Type inference failed for: r2v15 */
    /* JADX WARN: Type inference failed for: r2v16 */
    /* JADX WARN: Type inference failed for: r2v2 */
    /* JADX WARN: Type inference failed for: r2v3, types: [T] */
    /* JADX WARN: Type inference failed for: r2v4 */
    /* JADX WARN: Type inference failed for: r2v5, types: [java.io.InputStream] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static <T> T post(java.lang.String r5, java.lang.String r6, java.lang.Class<T> r7) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 230
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.reportsdk.io.NetworkUtils.post(java.lang.String, java.lang.String, java.lang.Class):java.lang.Object");
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0 */
    /* JADX WARN: Type inference failed for: r1v1 */
    /* JADX WARN: Type inference failed for: r1v2, types: [javax.net.ssl.HttpsURLConnection] */
    /* JADX WARN: Type inference failed for: r1v20 */
    /* JADX WARN: Type inference failed for: r1v21 */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r1v6 */
    public static int postWithoutResbody(String str, String str2) throws Throwable {
        HttpsURLConnection httpsURLConnection;
        Object obj;
        HttpsURLConnection httpsURLConnection2;
        Object obj2;
        ?? r1 = 0;
        HttpsURLConnection httpsURLConnection3 = null;
        int responseCode = 0;
        try {
            try {
                httpsURLConnection2 = (HttpsURLConnection) new URL(str).openConnection();
            } catch (Throwable th) {
                th = th;
            }
        } catch (Exception e) {
            e = e;
        }
        try {
            httpsURLConnection2.setRequestProperty("Accept-Encoding", AsyncHttpClient.ENCODING_GZIP);
            httpsURLConnection2.setRequestProperty("Content-Encoding", AsyncHttpClient.ENCODING_GZIP);
            httpsURLConnection2.setRequestProperty("Content-Type", "application/x-www-form-urlencoded; charset=UTF-8");
            httpsURLConnection2.setRequestProperty("Connection", "close");
            httpsURLConnection2.setUseCaches(false);
            httpsURLConnection2.setReadTimeout(60000);
            httpsURLConnection2.setConnectTimeout(60000);
            httpsURLConnection2.setDoInput(true);
            httpsURLConnection2.setDoOutput(true);
            obj2 = "close";
            if (!TextUtils.isEmpty(str2)) {
                byte[] bytes = str2.getBytes(RSASignature.c);
                OutputStream outputStream = httpsURLConnection2.getOutputStream();
                GZIPOutputStream gZIPOutputStream = new GZIPOutputStream(outputStream);
                gZIPOutputStream.write(bytes);
                gZIPOutputStream.flush();
                gZIPOutputStream.close();
                responseCode = httpsURLConnection2.getResponseCode();
                obj2 = outputStream;
            }
        } catch (Exception e2) {
            e = e2;
            httpsURLConnection3 = httpsURLConnection2;
            Log.w(TAG, "postWithoutResbody: ", e);
            r1 = httpsURLConnection3;
            if (httpsURLConnection3 != null) {
                try {
                    httpsURLConnection3.getInputStream().close();
                } catch (IOException e3) {
                    e3.printStackTrace();
                }
                httpsURLConnection = httpsURLConnection3;
                obj = httpsURLConnection3;
            }
            return responseCode;
        } catch (Throwable th2) {
            th = th2;
            r1 = httpsURLConnection2;
            if (r1 != 0) {
                try {
                    r1.getInputStream().close();
                } catch (IOException e4) {
                    e4.printStackTrace();
                }
                r1.disconnect();
            }
            throw th;
        }
        if (httpsURLConnection2 == null) {
            return responseCode;
        }
        try {
            httpsURLConnection2.getInputStream().close();
            obj = obj2;
            httpsURLConnection = httpsURLConnection2;
        } catch (IOException e5) {
            e5.printStackTrace();
            obj = obj2;
            httpsURLConnection = httpsURLConnection2;
        }
        httpsURLConnection.disconnect();
        r1 = obj;
        return responseCode;
    }
}
