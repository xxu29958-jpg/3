package com.bantuxiaomi.c;

import android.app.Activity;
import android.os.Environment;
import android.os.Handler;
import android.util.Log;
import com.bantuxiaomi.ex.ExUtils;
import com.bantuxiaomi.utility.AppConfig;
import cz.msebera.android.httpclient.protocol.HTTP;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;

/* JADX INFO: compiled from: DownloadService.java */
/* JADX INFO: loaded from: classes.dex */
public final class a {
    private static final String b = "BaseLib U";
    private Activity c;
    private Handler d;
    private String g;
    private boolean e = false;
    private boolean f = false;
    public String a = "";
    private int h = 0;
    private int i = 0;

    public a(Activity activity, Handler handler) {
        this.g = "";
        this.c = activity;
        this.d = handler;
        this.g = d();
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [com.bantuxiaomi.c.a$1] */
    public final void a(final String downloadUrl, final String apkName) {
        if (!this.e) {
            new Thread() { // from class: com.bantuxiaomi.c.a.1
                @Override // java.lang.Thread, java.lang.Runnable
                public final void run() {
                    try {
                        a.this.e = true;
                        HttpURLConnection conn = (HttpURLConnection) new URL(downloadUrl).openConnection();
                        conn.setRequestProperty("Accept-Encoding", HTTP.IDENTITY_CODING);
                        conn.connect();
                        int length = conn.getContentLength();
                        a.this.h = (length / 1024) / 1024;
                        a.this.d.sendMessage(a.this.d.obtainMessage(2));
                        InputStream is = conn.getInputStream();
                        a.this.a = String.valueOf(System.currentTimeMillis()) + ".apk";
                        File apkFile = new File(a.this.g, a.this.a);
                        FileOutputStream fos = new FileOutputStream(apkFile);
                        int count = 0;
                        byte[] buf = new byte[512];
                        while (true) {
                            int numread = is.read(buf);
                            count += numread;
                            a.this.i = (count / 1024) / 1024;
                            a.this.d.sendMessage(a.this.d.obtainMessage(3));
                            if (numread <= 0) {
                                apkFile.renameTo(new File(a.this.g, apkName));
                                a.this.d.sendEmptyMessage(5);
                                break;
                            } else {
                                fos.write(buf, 0, numread);
                                if (a.this.f) {
                                    break;
                                }
                            }
                        }
                        if (a.this.f) {
                            a.d(a.this);
                            a.this.f = false;
                            a.this.d.sendEmptyMessage(6);
                        }
                        fos.close();
                        is.close();
                    } catch (Exception ex) {
                        Log.e(a.b, "beginDownload ex");
                        ExUtils.printThrowableInfo(ex);
                        a.this.d.sendMessage(a.this.d.obtainMessage(4, ex.getMessage()));
                        a.d(a.this);
                    } finally {
                        Log.d(a.b, "download finish");
                        a.this.e = false;
                    }
                }
            }.start();
        }
    }

    public final void a() {
        this.f = true;
    }

    public final int b() {
        return this.i;
    }

    public final int c() {
        return this.h;
    }

    static /* synthetic */ void d(a aVar) {
        File file = new File(aVar.g, aVar.a);
        if (file.exists()) {
            file.delete();
        }
    }

    private void e() {
        File apkFile = new File(this.g, this.a);
        if (apkFile.exists()) {
            apkFile.delete();
        }
    }

    public final String d() {
        String filePath;
        String productCode = AppConfig.getInstance().getProductCode();
        String filePath2 = "/gameApk/" + productCode;
        if (Environment.getExternalStorageState().equals("mounted")) {
            filePath = Environment.getExternalStorageDirectory() + filePath2;
        } else {
            filePath = this.c.getCacheDir() + filePath2;
        }
        File file = new File(filePath);
        if (!file.exists()) {
            file.mkdirs();
        }
        Log.e("quicksdk", "path:" + filePath);
        return filePath;
    }
}
