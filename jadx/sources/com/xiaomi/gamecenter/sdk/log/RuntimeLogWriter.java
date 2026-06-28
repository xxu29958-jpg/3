package com.xiaomi.gamecenter.sdk.log;

import android.text.TextUtils;
import android.util.Base64;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.LinkedList;
import java.util.Locale;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;
import javax.crypto.Cipher;
import javax.crypto.SecretKey;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.DESKeySpec;

/* JADX INFO: loaded from: classes3.dex */
public class RuntimeLogWriter implements Runnable {
    public static final String a = "RuntimeLogWriter";
    static final int b = 1024;
    static final long c = 4194304;
    public static ChangeQuickRedirect changeQuickRedirect;
    private LinkedBlockingQueue<String> d = new LinkedBlockingQueue<>();
    private boolean e = false;
    private String f;
    private String g;
    private String h;

    public RuntimeLogWriter(String str, String str2, String str3) {
        this.f = str;
        this.g = str2;
        this.h = str3;
    }

    private void a(String str, String str2) throws Throwable {
        Throwable th;
        FileWriter fileWriter;
        if (PatchProxy.proxy(new Object[]{str, str2}, this, changeQuickRedirect, false, 912, new Class[]{String.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        FileWriter fileWriter2 = null;
        try {
            try {
                File file = new File(this.f);
                if (!file.exists()) {
                    file.createNewFile();
                }
                fileWriter = new FileWriter(str, true);
            } catch (IOException unused) {
                return;
            }
        } catch (IOException unused2) {
        } catch (Throwable th2) {
            th = th2;
        }
        try {
            fileWriter.write(str2);
            fileWriter.close();
        } catch (IOException unused3) {
            fileWriter2 = fileWriter;
            if (fileWriter2 != null) {
                fileWriter2.close();
            }
        } catch (Throwable th3) {
            th = th3;
            fileWriter2 = fileWriter;
            if (fileWriter2 == null) {
                throw th;
            }
            try {
                fileWriter2.close();
                throw th;
            } catch (IOException unused4) {
                throw th;
            }
        }
    }

    private String b(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 914, new Class[]{String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        try {
            SecretKey secretKeyGenerateSecret = SecretKeyFactory.getInstance("DES").generateSecret(new DESKeySpec(a.getBytes("UTF-8")));
            Cipher cipher = Cipher.getInstance("DES");
            cipher.init(1, secretKeyGenerateSecret);
            return Base64.encodeToString(cipher.doFinal(str.getBytes("UTF-8")), 2);
        } catch (Exception unused) {
            return str;
        }
    }

    private void c() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 913, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        new File(this.f).delete();
    }

    static /* synthetic */ void c(RuntimeLogWriter runtimeLogWriter) {
        if (PatchProxy.proxy(new Object[]{runtimeLogWriter}, null, changeQuickRedirect, true, 915, new Class[]{RuntimeLogWriter.class}, Void.TYPE).isSupported) {
            return;
        }
        runtimeLogWriter.c();
    }

    public String a() {
        return this.f;
    }

    public void a(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 910, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        if (str.length() > 1024) {
            str = str.substring(0, 1024);
        }
        this.d.offer(str);
    }

    public void b() {
        this.e = true;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        String strPoll;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 911, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        StringBuilder sb = new StringBuilder();
        String str = new SimpleDateFormat("yyyy-MM-dd-HH:mm:ss:SSS", Locale.getDefault()).format(new Date());
        String str2 = "uploadIndex=" + this.g;
        a(this.f, b(str2) + "\n");
        a(this.f, b(str) + "\n");
        a(this.f, LogConfig.c() + "\n");
        sb.append(str2);
        sb.append("&&");
        sb.append(str);
        sb.append("&&");
        final LinkedList linkedList = new LinkedList();
        String strA = "";
        final boolean z = false;
        final String strA2 = "";
        while (true) {
            if ((this.e && this.d.size() == 0) || z) {
                break;
            }
            try {
                strPoll = this.d.poll(100L, TimeUnit.MILLISECONDS);
            } catch (InterruptedException unused) {
                strPoll = null;
            }
            if (!TextUtils.isEmpty(strPoll)) {
                MonitorTagData monitorTagDataA = RuntimeLoggerUploader.a(strPoll);
                if (monitorTagDataA != null) {
                    linkedList.add(monitorTagDataA);
                }
                if (sb.length() < c) {
                    String str3 = this.f;
                    StringBuilder sb2 = new StringBuilder();
                    sb2.append(b("fuid:" + LogConfig.d()));
                    sb2.append("\n");
                    a(str3, sb2.toString());
                    a(this.f, b(strPoll) + "\n");
                    sb.append(strPoll);
                    sb.append("&&");
                } else {
                    z = true;
                }
                strA2 = RuntimeLoggerUploader.a(strA2, strPoll);
                strA = RuntimeLoggerUploader.a(strPoll, false);
            }
        }
        if (!TextUtils.isEmpty(this.g)) {
            if (TextUtils.isEmpty(strA)) {
                strA = this.g;
            } else {
                strA = strA + "_" + this.g;
            }
        }
        final String str4 = strA;
        if (!d.a().c()) {
            c();
            return;
        }
        final String string = sb.toString();
        if (TextUtils.equals("Login_succeed", strA2)) {
            z = false;
        }
        if (TextUtils.isEmpty(string)) {
            return;
        }
        d.a().b().execute(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.log.RuntimeLogWriter.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // java.lang.Runnable
            public void run() {
                if (!PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 916, new Class[0], Void.TYPE).isSupported && RuntimeLoggerUploader.a(string, linkedList, strA2, RuntimeLogWriter.this.h, str4, Long.toString(LogConfig.d().longValue()), false, z, RuntimeLogWriter.this.g)) {
                    RuntimeLogWriter.c(RuntimeLogWriter.this);
                }
            }
        });
    }
}
