package com.bantuxiaomi.ex;

import android.content.Context;
import android.support.v4.content.ContextCompat;
import android.util.Log;
import com.alipay.sdk.m.u.i;
import com.bantuxiaomi.utility.f;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import java.io.PrintWriter;
import java.io.StringWriter;

/* JADX INFO: loaded from: classes.dex */
public class ExUtils {
    private static final String a = "BaseLib ExU";

    public static String a(Context ctx, String uid, String userName, String roleName, Throwable ex, String eNum, String crashNode) {
        String eTrace = "{\r\n" + a(ex) + i.d + "\r\n";
        StringBuilder sb = new StringBuilder();
        sb.append("=begin").append("\r\n");
        sb.append("uid:" + uid).append("\r\n");
        sb.append("user_name:" + userName).append("\r\n");
        sb.append("roleName:" + roleName).append("\r\n");
        sb.append("eType:" + ex.toString()).append("\r\n");
        sb.append("eTrace:" + eTrace);
        sb.append("eNum:" + eNum).append("\r\n");
        sb.append("crashNode:" + crashNode).append("\r\n");
        if (ContextCompat.checkSelfPermission(ctx, "android.permission.READ_PHONE_STATE") == 0) {
            sb.append("crashMem:" + f.a(ctx).l()).append("\r\n");
            sb.append("totalMem:" + f.a(ctx).k()).append("\r\n");
            sb.append("cpuName:" + f.a(ctx).j()).append("\r\n");
            sb.append("isCrash:false").append("\r\n");
            sb.append("sdAvailableMem:" + (f.a(ctx).l().equals("") ? SDefine.p : f.a(ctx).l())).append("\r\n");
        }
        sb.append("=end").append("\r\n").append("\r\n");
        return sb.toString();
    }

    public static String a(Throwable ex) {
        StringWriter stringWriter = new StringWriter();
        PrintWriter printWriter = new PrintWriter(stringWriter);
        ex.printStackTrace(printWriter);
        return stringWriter.toString();
    }

    public static void printThrowableInfo(Throwable ex) {
        Log.e(a, "====printThrowableInfo begin====");
        StringWriter stringWriter = new StringWriter();
        PrintWriter printWriter = new PrintWriter(stringWriter);
        ex.printStackTrace(printWriter);
        Log.e(a, stringWriter.toString());
        Log.e(a, "====printThrowableInfo end====");
    }
}
