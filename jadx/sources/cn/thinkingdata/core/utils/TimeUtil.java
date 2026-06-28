package cn.thinkingdata.core.utils;

import android.text.TextUtils;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;
import java.util.TimeZone;

/* JADX INFO: loaded from: classes.dex */
public class TimeUtil {
    public static final String TIME_PATTERN = "yyyy-MM-dd HH:mm:ss.SSS";
    private static Map<String, ThreadLocal<SimpleDateFormat>> formatMaps = new HashMap();

    public static String formatDate(Date date, String str, TimeZone timeZone) {
        if (TextUtils.isEmpty(str)) {
            str = TIME_PATTERN;
        }
        SimpleDateFormat dateFormat = getDateFormat(str, timeZone);
        if (dateFormat == null) {
            return "";
        }
        try {
            return dateFormat.format(date);
        } catch (IllegalArgumentException e) {
            e.printStackTrace();
            return "";
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:9:0x002c A[Catch: all -> 0x0044, TryCatch #0 {, blocks: (B:6:0x0007, B:7:0x000b, B:9:0x002c, B:11:0x0037, B:12:0x003c), top: B:18:0x0007 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static synchronized java.text.SimpleDateFormat getDateFormat(final java.lang.String r4, final java.util.TimeZone r5) {
        /*
            java.lang.Class<cn.thinkingdata.core.utils.TimeUtil> r0 = cn.thinkingdata.core.utils.TimeUtil.class
            monitor-enter(r0)
            java.lang.String r1 = ""
            if (r5 == 0) goto Lb
            java.lang.String r1 = r5.getID()     // Catch: java.lang.Throwable -> L44
        Lb:
            java.lang.StringBuilder r2 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L44
            r2.<init>()     // Catch: java.lang.Throwable -> L44
            java.lang.StringBuilder r2 = r2.append(r4)     // Catch: java.lang.Throwable -> L44
            java.lang.String r3 = "_"
            java.lang.StringBuilder r2 = r2.append(r3)     // Catch: java.lang.Throwable -> L44
            java.lang.StringBuilder r1 = r2.append(r1)     // Catch: java.lang.Throwable -> L44
            java.lang.String r1 = r1.toString()     // Catch: java.lang.Throwable -> L44
            java.util.Map<java.lang.String, java.lang.ThreadLocal<java.text.SimpleDateFormat>> r2 = cn.thinkingdata.core.utils.TimeUtil.formatMaps     // Catch: java.lang.Throwable -> L44
            java.lang.Object r2 = r2.get(r1)     // Catch: java.lang.Throwable -> L44
            java.lang.ThreadLocal r2 = (java.lang.ThreadLocal) r2     // Catch: java.lang.Throwable -> L44
            if (r2 != 0) goto L3c
            cn.thinkingdata.core.utils.TimeUtil$1 r2 = new cn.thinkingdata.core.utils.TimeUtil$1     // Catch: java.lang.Throwable -> L44
            r2.<init>()     // Catch: java.lang.Throwable -> L44
            java.lang.Object r4 = r2.get()     // Catch: java.lang.Throwable -> L44
            if (r4 == 0) goto L3c
            java.util.Map<java.lang.String, java.lang.ThreadLocal<java.text.SimpleDateFormat>> r4 = cn.thinkingdata.core.utils.TimeUtil.formatMaps     // Catch: java.lang.Throwable -> L44
            r4.put(r1, r2)     // Catch: java.lang.Throwable -> L44
        L3c:
            java.lang.Object r4 = r2.get()     // Catch: java.lang.Throwable -> L44
            java.text.SimpleDateFormat r4 = (java.text.SimpleDateFormat) r4     // Catch: java.lang.Throwable -> L44
            monitor-exit(r0)
            return r4
        L44:
            r4 = move-exception
            monitor-exit(r0)
            throw r4
        */
        throw new UnsupportedOperationException("Method not decompiled: cn.thinkingdata.core.utils.TimeUtil.getDateFormat(java.lang.String, java.util.TimeZone):java.text.SimpleDateFormat");
    }
}
