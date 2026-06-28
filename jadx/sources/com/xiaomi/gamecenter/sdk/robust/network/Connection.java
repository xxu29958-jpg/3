package com.xiaomi.gamecenter.sdk.robust.network;

import android.text.TextUtils;
import android.util.Log;
import com.alipay.sdk.m.s.a;
import com.xiaomi.gamecenter.sdk.robust.MiPatchCallback;
import com.xiaomi.gamecenter.sdk.robust.MiPatchManager;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.text.Collator;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class Connection {
    private static final int CONN_TIME_OUT = 10000;
    private static final String GET = "GET";
    public static final int MAX_TRY_COUNT = 3;
    private static final String POST = "POST";
    private static final int READ_TIME_OUT = 10000;
    public int mResponseCode;
    protected Map<String, List<String>> mResponseHeader;
    private int mTryCount;
    public String mUrlString;
    private ConcurrentMap<String, String> mParamters = new ConcurrentHashMap();
    private boolean isGet = true;
    private boolean isEnableRetry = false;

    public Connection(String str) {
        if (TextUtils.isEmpty(str)) {
            throw new RuntimeException("Connection URL is Empty!!!!!!");
        }
        this.mUrlString = str;
    }

    private String doGet() {
        InputStream inputStream;
        try {
            HttpURLConnection httpURLConnection = getHttpURLConnection("GET");
            int responseCode = httpURLConnection.getResponseCode();
            this.mResponseCode = responseCode;
            if (responseCode == 200) {
                StringBuilder sb = new StringBuilder();
                inputStream = httpURLConnection.getInputStream();
                try {
                    BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream));
                    while (true) {
                        String line = bufferedReader.readLine();
                        if (line == null) {
                            break;
                        }
                        sb.append(line);
                    }
                    bufferedReader.close();
                    String string = sb.toString();
                    if (inputStream != null) {
                        try {
                            return string;
                        } catch (IOException e) {
                        }
                    }
                    return string;
                } catch (Throwable th) {
                    th = th;
                    try {
                        this.mResponseCode = -1;
                        th.printStackTrace();
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (IOException e2) {
                                e2.printStackTrace();
                            }
                        }
                        return null;
                    } finally {
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (IOException e3) {
                                e3.printStackTrace();
                            }
                        }
                    }
                }
            }
        } catch (Throwable th2) {
            th = th2;
            inputStream = null;
        }
        return null;
    }

    private String doPost(String str) {
        InputStream inputStream;
        try {
            byte[] bytes = !TextUtils.isEmpty(str) ? str.getBytes("UTF-8") : null;
            HttpURLConnection httpURLConnection = getHttpURLConnection("POST");
            if (bytes != null) {
                httpURLConnection.setFixedLengthStreamingMode(bytes.length);
                httpURLConnection.setDoOutput(true);
                BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(httpURLConnection.getOutputStream());
                bufferedOutputStream.write(bytes);
                bufferedOutputStream.flush();
                bufferedOutputStream.close();
            }
            httpURLConnection.connect();
            int responseCode = httpURLConnection.getResponseCode();
            this.mResponseCode = responseCode;
            if (responseCode == 200) {
                StringBuilder sb = new StringBuilder();
                inputStream = httpURLConnection.getInputStream();
                try {
                    BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream));
                    while (true) {
                        String line = bufferedReader.readLine();
                        if (line == null) {
                            break;
                        }
                        sb.append(line);
                    }
                    bufferedReader.close();
                    String string = sb.toString();
                    if (inputStream != null) {
                        try {
                            return string;
                        } catch (IOException e) {
                        }
                    }
                    return string;
                } catch (Throwable unused) {
                    try {
                        this.mResponseCode = -1;
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (IOException e2) {
                                e2.printStackTrace();
                            }
                        }
                        return null;
                    } finally {
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (IOException e3) {
                                e3.printStackTrace();
                            }
                        }
                    }
                }
            }
        } catch (Throwable unused2) {
            inputStream = null;
        }
        return null;
    }

    private HttpURLConnection getHttpURLConnection(String str) throws IOException {
        if (TextUtils.equals("GET", str) && this.mParamters.size() > 0) {
            this.mUrlString += "?" + paramsToString();
        }
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(this.mUrlString).openConnection();
        httpURLConnection.setRequestMethod(str);
        httpURLConnection.setConnectTimeout(10000);
        httpURLConnection.setReadTimeout(10000);
        httpURLConnection.setRequestProperty("Connection", "close");
        return httpURLConnection;
    }

    public void addParamter(String str, String str2) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            return;
        }
        this.mParamters.put(str, str2);
    }

    public void addParamterMap(HashMap<String, String> map, MiPatchCallback miPatchCallback) {
        if (map == null || map.size() == 0) {
            return;
        }
        for (String str : map.keySet()) {
            if (!TextUtils.isEmpty(map.get(str))) {
                String str2 = map.get(str);
                this.mParamters.put(str, str2);
                miPatchCallback.log(MiPatchManager.TAG, "add param: " + str + "-" + str2);
            }
        }
    }

    public String execute() {
        return execute(null);
    }

    public String execute(String str) {
        int i;
        String strDoGet = this.isGet ? doGet() : doPost(str);
        if (this.mResponseCode != -1 || !this.isEnableRetry || (i = this.mTryCount) >= 3) {
            return strDoGet;
        }
        this.mTryCount = i + 1;
        return execute(str);
    }

    public int getResponseCode() {
        return this.mResponseCode;
    }

    public Map<String, List<String>> getResponseHeader() {
        return this.mResponseHeader;
    }

    public String getUrlString() {
        return this.mUrlString;
    }

    public JSONObject paramsToJson() {
        ConcurrentMap<String, String> concurrentMap = this.mParamters;
        if (concurrentMap == null || concurrentMap.size() == 0) {
            return null;
        }
        JSONObject jSONObject = new JSONObject();
        for (Map.Entry<String, String> entry : this.mParamters.entrySet()) {
            if (!TextUtils.isEmpty(entry.getValue())) {
                try {
                    jSONObject.put(entry.getKey(), URLEncoder.encode(entry.getValue(), "UTF-8"));
                } catch (Exception unused) {
                }
            }
        }
        return jSONObject;
    }

    public String paramsToString() {
        ConcurrentMap<String, String> concurrentMap = this.mParamters;
        if (concurrentMap != null && concurrentMap.size() != 0) {
            StringBuilder sb = new StringBuilder();
            ArrayList<String> arrayList = new ArrayList(this.mParamters.keySet());
            Collections.sort(arrayList, Collator.getInstance());
            for (String str : arrayList) {
                sb.append(str);
                sb.append("=");
                try {
                    sb.append(URLEncoder.encode(this.mParamters.get(str), "UTF-8"));
                } catch (Exception unused) {
                    sb.append("");
                }
                sb.append(a.n);
            }
            int length = sb.length();
            if (length > 1) {
                return sb.deleteCharAt(length - 1).toString();
            }
        }
        return "";
    }

    public int requestFile(File file) {
        FileOutputStream fileOutputStream;
        HttpURLConnection httpURLConnection;
        int responseCode;
        BufferedInputStream bufferedInputStream;
        InputStream inputStream;
        byte[] bArr;
        Log.e("Robust", "Connection requestFile url=" + this.mUrlString);
        BufferedInputStream bufferedInputStream2 = null;
        try {
            try {
                httpURLConnection = (HttpURLConnection) new URL(this.mUrlString).openConnection();
                httpURLConnection.setRequestMethod("GET");
                httpURLConnection.setConnectTimeout(10000000);
                httpURLConnection.setReadTimeout(10000000);
                httpURLConnection.connect();
                responseCode = httpURLConnection.getResponseCode();
                this.mResponseCode = responseCode;
            } catch (Throwable unused) {
                fileOutputStream = null;
            }
        } catch (IOException unused2) {
        }
        if (responseCode == 200) {
            fileOutputStream = new FileOutputStream(file);
            try {
                bufferedInputStream = new BufferedInputStream(httpURLConnection.getInputStream());
            } catch (Throwable unused3) {
            }
            try {
                inputStream = httpURLConnection.getInputStream();
                bArr = new byte[1024];
            } catch (Throwable unused4) {
                bufferedInputStream2 = bufferedInputStream;
                try {
                    this.mResponseCode = -1;
                    if (bufferedInputStream2 != null) {
                        bufferedInputStream2.close();
                    }
                    if (fileOutputStream != null) {
                    }
                    return this.mResponseCode;
                } catch (Throwable th) {
                    if (bufferedInputStream2 != null) {
                        try {
                            bufferedInputStream2.close();
                        } catch (IOException unused5) {
                            throw th;
                        }
                    }
                    if (fileOutputStream != null) {
                        fileOutputStream.close();
                    }
                    throw th;
                }
            }
            while (true) {
                int i = inputStream.read(bArr);
                if (i == -1) {
                    break;
                }
                fileOutputStream.write(bArr, 0, i);
                fileOutputStream.close();
                return this.mResponseCode;
            }
            inputStream.close();
            fileOutputStream.close();
            bufferedInputStream2 = bufferedInputStream;
        } else {
            fileOutputStream = null;
        }
        if (bufferedInputStream2 != null) {
            bufferedInputStream2.close();
        }
        if (fileOutputStream != null) {
            fileOutputStream.close();
        }
        return this.mResponseCode;
    }

    public void setMethod(boolean z) {
        this.isGet = z;
    }
}
