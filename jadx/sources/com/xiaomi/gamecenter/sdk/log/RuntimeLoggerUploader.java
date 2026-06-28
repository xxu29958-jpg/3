package com.xiaomi.gamecenter.sdk.log;

import android.os.Process;
import android.text.TextUtils;
import android.util.Base64;
import com.xiaomi.gamecenter.reportsdk.ReportOrigin;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.log.UploadJsonLogEntity;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackParams;
import com.xiaomi.gamecenter.sdk.utils.AESEncryption;
import com.xiaomi.gamecenter.sdk.utils.URLBase64;
import com.xiaomi.onetrack.c.y;
import java.util.List;
import javax.crypto.Cipher;
import javax.crypto.SecretKey;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.DESKeySpec;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class RuntimeLoggerUploader implements Runnable {
    private static final String a = "RuntimeLoggerUploader";
    public static ChangeQuickRedirect changeQuickRedirect;
    private String b;
    private boolean c;
    private String d = "";

    public RuntimeLoggerUploader(String str, boolean z) {
        this.b = str;
        this.c = z;
    }

    public static MonitorTagData a(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 940, new Class[]{String.class}, MonitorTagData.class);
        if (patchProxyResultProxy.isSupported) {
            return (MonitorTagData) patchProxyResultProxy.result;
        }
        if (!str.startsWith("pay") && !str.startsWith("login")) {
            return null;
        }
        int length = str.length();
        int iIndexOf = str.indexOf(com.alipay.sdk.m.s.a.n) + 1;
        if (length <= iIndexOf) {
            return null;
        }
        try {
            JSONObject jSONObject = new JSONObject(str.substring(iIndexOf));
            return new MonitorTagData(jSONObject.optString("type"), jSONObject.optString("client"), jSONObject.optInt(OneTrackParams.XMSdkParams.NUM), jSONObject.optString(y.b), jSONObject.optString("pkgName"));
        } catch (JSONException unused) {
            return null;
        }
    }

    public static UploadJsonLogEntity a(String str, String str2, String str3, String str4, String str5, String str6, long j, String str7) {
        String strA = str4;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2, str3, strA, str5, str6, new Long(j), str7}, null, changeQuickRedirect, true, 939, new Class[]{String.class, String.class, String.class, String.class, String.class, String.class, Long.TYPE, String.class}, UploadJsonLogEntity.class);
        if (patchProxyResultProxy.isSupported) {
            return (UploadJsonLogEntity) patchProxyResultProxy.result;
        }
        String oaid = Client.getOAID();
        if (!TextUtils.isEmpty(oaid)) {
            try {
                oaid = URLBase64.a(AESEncryption.b(oaid, "rtLZVLxGLlWwhKFH".getBytes("UTF-8")));
            } catch (Exception unused) {
            }
        }
        if (!TextUtils.isEmpty(strA)) {
            try {
                strA = URLBase64.a(AESEncryption.b(strA, "rtLZVLxGLlWwhKFH".getBytes("UTF-8")));
            } catch (Exception unused2) {
            }
        }
        return new UploadJsonLogEntity.Builder().b(str6).c(Client.c).d(oaid).a(Process.myPid()).a(Thread.currentThread().getId()).e(str).i(str2).j(str3).k(strA).a("").l(str5).b(j).g(Client.g).f(LogConfig.c()).h("WIFI").m(LogConfig.b()).n(TextUtils.isEmpty(str7) ? "" : str7).a();
    }

    public static String a(String str, String str2) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2}, null, changeQuickRedirect, true, 936, new Class[]{String.class, String.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : TextUtils.isEmpty(str2) ? str : str2.contains("start_login") ? "login" : str2.contains("start_pay") ? "pay" : str2.contains("Role_upload_start") ? "roleUpload" : str2.contains("人脸识别") ? "MiGameSDK_FaceDetect" : TextUtils.isEmpty(str) ? ReportOrigin.ORIGIN_OTHER : str;
    }

    public static String a(String str, boolean z) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, new Byte(z ? (byte) 1 : (byte) 0)}, null, changeQuickRedirect, true, 937, new Class[]{String.class, Boolean.TYPE}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : str.contains("binderDied:") ? "killGame" : (z && str.contains("UIInterruptReport:")) ? "mayKillGame" : "";
    }

    public static boolean a(String str, List<MonitorTagData> list, String str2, String str3, String str4, String str5, boolean z, boolean z2, String str6) {
        Object[] objArr = {str, list, str2, str3, str4, str5, new Byte(z ? (byte) 1 : (byte) 0), new Byte(z2 ? (byte) 1 : (byte) 0), str6};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Boolean.TYPE;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, null, changeQuickRedirect2, true, 935, new Class[]{String.class, List.class, String.class, String.class, String.class, String.class, cls, cls, String.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        String strReplaceAll = str.replaceAll("\n", "&&");
        String str7 = z ? "file_log" : "runtime";
        if (!TextUtils.isEmpty(str4)) {
            if (TextUtils.isEmpty(str7)) {
                str7 = str4;
            } else {
                str7 = str7 + "_" + str4;
            }
        }
        if (z2) {
            str7 = str7 + "_strTooLong";
        }
        UploadJsonLogEntity uploadJsonLogEntityA = a("E", LogConfig.e(), str2, strReplaceAll, str7, str5, System.currentTimeMillis(), str6);
        e eVar = new e();
        eVar.a().add(uploadJsonLogEntityA);
        c cVarA = (list == null || list.size() <= 0) ? b.a().a(eVar) : b.a().a(new UploadJsonPayMonitorEntity(eVar.a(), new MonitorData(list, Client.g, "MIO_MI_SP")));
        return cVarA != null && cVarA.a() == NetworkSuccessStatus.OK;
    }

    private String b(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 938, new Class[]{String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        try {
            SecretKey secretKeyGenerateSecret = SecretKeyFactory.getInstance("DES").generateSecret(new DESKeySpec(RuntimeLogWriter.a.getBytes("UTF-8")));
            byte[] bArrDecode = Base64.decode(str, 2);
            Cipher cipher = Cipher.getInstance("DES");
            cipher.init(2, secretKeyGenerateSecret);
            return new String(cipher.doFinal(bArrDecode));
        } catch (Exception unused) {
            return str;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:108:0x012b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:75:0x0130 A[Catch: IOException -> 0x0133, TRY_LEAVE, TryCatch #3 {IOException -> 0x0133, blocks: (B:73:0x012b, B:75:0x0130), top: B:108:0x012b }] */
    /* JADX WARN: Removed duplicated region for block: B:79:0x0145  */
    /* JADX WARN: Removed duplicated region for block: B:81:0x0149  */
    @Override // java.lang.Runnable
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void run() throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 413
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.log.RuntimeLoggerUploader.run():void");
    }
}
