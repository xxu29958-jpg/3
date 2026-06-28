package com.swpprotect.sdk.a;

import android.app.Activity;
import android.util.ArrayMap;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import com.loopj.android.http.RequestParams;
import cz.msebera.android.httpclient.HttpHeaders;
import cz.msebera.android.httpclient.client.methods.HttpPost;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.FileInputStream;
import java.io.InputStreamReader;
import java.io.RandomAccessFile;
import java.lang.reflect.Field;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.List;
import java.util.zip.Deflater;

/* JADX INFO: loaded from: classes.dex */
public class c {
    private static String a = "MoveEvent";
    private static int b = -1;
    private static String c = "https://scgc.fairguard.net:53956/v1/data";
    private static final boolean d = false;

    public static Activity a() {
        a("getRunningActivity begin1");
        try {
            Class<?> cls = Class.forName("android.app.ActivityThread");
            Object objInvoke = cls.getMethod("currentActivityThread", new Class[0]).invoke(null, new Object[0]);
            Field declaredField = cls.getDeclaredField("mActivities");
            declaredField.setAccessible(true);
            ArrayMap arrayMap = (ArrayMap) declaredField.get(objInvoke);
            a("map size:" + arrayMap.size());
        } catch (Exception e) {
            Log.e(a, e.toString());
        }
        for (Object obj : arrayMap.values()) {
            a("in loop");
            Class<?> cls2 = obj.getClass();
            Field declaredField2 = cls2.getDeclaredField("paused");
            declaredField2.setAccessible(true);
            if (!declaredField2.getBoolean(obj)) {
                Field declaredField3 = cls2.getDeclaredField("activity");
                declaredField3.setAccessible(true);
                return (Activity) declaredField3.get(obj);
            }
            return null;
        }
        return null;
    }

    public static List a(View view) {
        ArrayList arrayList = new ArrayList();
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i = 0; i < viewGroup.getChildCount(); i++) {
                View childAt = viewGroup.getChildAt(i);
                arrayList.add(childAt);
                arrayList.addAll(a(childAt));
            }
        }
        return arrayList;
    }

    public static void a(String str) {
    }

    public static void a(final String str, final String str2) {
        new Thread(new Runnable() { // from class: com.swpprotect.sdk.a.c.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(c.c).openConnection();
                    httpURLConnection.setDoOutput(true);
                    httpURLConnection.setRequestMethod(HttpPost.METHOD_NAME);
                    httpURLConnection.setRequestProperty("Content-Type", RequestParams.APPLICATION_JSON);
                    httpURLConnection.setRequestProperty(HttpHeaders.ACCEPT, RequestParams.APPLICATION_JSON);
                    httpURLConnection.setRequestProperty("gid", str2);
                    httpURLConnection.setConnectTimeout(8000);
                    httpURLConnection.setReadTimeout(1000);
                    httpURLConnection.connect();
                    DataOutputStream dataOutputStream = new DataOutputStream(httpURLConnection.getOutputStream());
                    dataOutputStream.writeBytes(str);
                    dataOutputStream.flush();
                    dataOutputStream.close();
                    httpURLConnection.getResponseCode();
                    httpURLConnection.disconnect();
                } catch (Exception e) {
                    Log.e(c.a, e.toString());
                }
            }
        }).start();
    }

    public static byte[] a(long j) {
        ArrayList arrayList = new ArrayList();
        do {
            byte b2 = (byte) (127 & j);
            j >>= 7;
            if (j != 0) {
                b2 = (byte) (b2 | 128);
            }
            arrayList.add(Byte.valueOf(b2));
        } while (j != 0);
        byte[] bArr = new byte[arrayList.size()];
        for (int i = 0; i < arrayList.size(); i++) {
            bArr[i] = ((Byte) arrayList.get(i)).byteValue();
        }
        return bArr;
    }

    public static byte[] a(byte[] bArr) {
        try {
            Deflater deflater = new Deflater();
            deflater.setLevel(-1);
            deflater.setInput(bArr);
            deflater.finish();
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(bArr.length);
            byte[] bArr2 = new byte[2048];
            while (!deflater.finished()) {
                byteArrayOutputStream.write(bArr2, 0, deflater.deflate(bArr2));
            }
            byteArrayOutputStream.close();
            return byteArrayOutputStream.toByteArray();
        } catch (Exception e) {
            Log.e(a, e.toString());
            return null;
        }
    }

    public static int b() {
        int i = b;
        if (i != -1) {
            return i;
        }
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new FileInputStream("/proc/self/maps")));
            while (true) {
                String line = bufferedReader.readLine();
                if (line == null) {
                    break;
                }
                String strTrim = line.trim();
                if (strTrim.endsWith("/linker") && strTrim.indexOf("r-xp") > 0) {
                    int iIndexOf = strTrim.indexOf(45);
                    long j = Long.parseLong(strTrim.substring(0, iIndexOf), 16);
                    if (Long.parseLong(strTrim.substring(iIndexOf + 1, strTrim.indexOf(32)), 16) >= 1000 + j) {
                        byte[] bArr = new byte[20];
                        RandomAccessFile randomAccessFile = new RandomAccessFile("/proc/self/mem", "r");
                        randomAccessFile.seek(j);
                        randomAccessFile.read(bArr);
                        randomAccessFile.close();
                        if (bArr[0] == 127 && bArr[1] == 69 && bArr[2] == 76 && bArr[3] == 70) {
                            int i2 = (bArr[19] << 8) | bArr[18];
                            if (i2 == 3) {
                                b = 1;
                            } else if (i2 == 40) {
                                b = 3;
                            } else if (i2 == 50 || i2 == 62) {
                                b = 2;
                            } else if (i2 != 183) {
                                b = 0;
                            } else {
                                b = 4;
                            }
                        }
                    }
                }
            }
            return b;
        } catch (Exception e) {
            Log.e(a, e.toString());
            return 0;
        }
    }
}
