package com.xiaomi.gamecenter.sdk.log;

import android.text.TextUtils;
import android.util.Log;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.statistics.DataCollectFactory;
import com.xiaomi.gamecenter.sdk.statistics.OneTrackNumBean;
import com.xiaomi.gamecenter.sdk.utils.IOData;
import java.io.File;

/* JADX INFO: loaded from: classes3.dex */
public class CrashUploader implements Runnable {
    public static boolean a = true;
    public static boolean b;
    public static ChangeQuickRedirect changeQuickRedirect;
    private final String c;
    private final String d;
    private final String e;
    private final Thread f;
    private final Throwable g;
    private StringBuilder h = new StringBuilder();

    public CrashUploader(String str, String str2, String str3, Thread thread, Throwable th) {
        this.c = str + File.separator + "crashLog";
        this.f = thread;
        this.g = th;
        this.e = str3;
        this.d = str2;
    }

    private boolean a(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 884, new Class[]{String.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : str.contains("com.xiaomi.gamecenter.sdk");
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        String str;
        boolean z = false;
        if (!PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 883, new Class[0], Void.TYPE).isSupported && a) {
            StringBuilder sb = this.h;
            sb.append(this.d);
            sb.append("&&");
            sb.append("Thread: ");
            sb.append(this.f.getName());
            sb.append("&&");
            String stackTraceString = Log.getStackTraceString(this.g);
            str = "";
            if (!TextUtils.isEmpty(stackTraceString)) {
                boolean zA = a(stackTraceString);
                String[] strArrSplit = stackTraceString.split("\n");
                str = strArrSplit.length > 0 ? strArrSplit[0] : "";
                for (String str2 : strArrSplit) {
                    StringBuilder sb2 = this.h;
                    sb2.append(str2);
                    sb2.append("&&");
                }
                z = zA;
            }
            String str3 = str;
            IOData.a(this.c, this.h.toString(), true);
            String strA = IOData.a(this.c);
            if (b) {
                String str4 = z ? "SDK" : "Game";
                DataCollectFactory.trackNum(new OneTrackNumBean.Builder().num(SDefine.kj).gameSdkVer(this.e).step(str4).fuid(LogConfig.d().toString()).build());
                UploadJsonLogEntity uploadJsonLogEntityA = RuntimeLoggerUploader.a(str3, "MIO_MI_SP", "crash", strA, "GameVersion:" + this.e, LogConfig.d().toString(), System.currentTimeMillis(), str4);
                e eVar = new e();
                eVar.a().add(uploadJsonLogEntityA);
                c cVarA = b.a().a(eVar, 3000);
                if (cVarA == null || cVarA.a() != NetworkSuccessStatus.OK) {
                    Logger.e("GameCrashLog", "upload failed");
                } else {
                    new File(this.c).delete();
                    Logger.i("GameCrashLog", "upload succeed");
                }
            }
        }
    }
}
