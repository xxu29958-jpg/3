package com.bantuxiaomi.utility;

import android.content.Context;
import android.util.Log;
import com.xiaomi.gamecenter.sdk.utils.RSASignature;
import java.io.InputStream;

/* JADX INFO: compiled from: AssetHelper.java */
/* JADX INFO: loaded from: classes.dex */
public class c {
    public static String a = "";
    private static final String b = "AppConfig";

    public static void a(Context ctx) {
        a(ctx, c.class.getName().contains(k.a()) ? String.valueOf(k.a()) + ".xml" : "channelcfg.xml");
    }

    /* JADX WARN: Removed duplicated region for block: B:104:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:106:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:17:0x0034 A[Catch: IOException -> 0x0038, TRY_LEAVE, TryCatch #1 {IOException -> 0x0038, blocks: (B:15:0x002f, B:17:0x0034), top: B:77:0x002f }] */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0059  */
    /* JADX WARN: Removed duplicated region for block: B:49:0x00dc A[Catch: IOException -> 0x00e1, TRY_LEAVE, TryCatch #5 {IOException -> 0x00e1, blocks: (B:47:0x00d7, B:49:0x00dc), top: B:79:0x00d7 }] */
    /* JADX WARN: Removed duplicated region for block: B:63:0x0107 A[Catch: IOException -> 0x010f, TRY_LEAVE, TryCatch #6 {IOException -> 0x010f, blocks: (B:61:0x0102, B:63:0x0107), top: B:81:0x0102 }] */
    /* JADX WARN: Removed duplicated region for block: B:77:0x002f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:79:0x00d7 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:81:0x0102 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static void a(android.content.Context r15, java.lang.String r16) {
        /*
            Method dump skipped, instruction units count: 294
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.bantuxiaomi.utility.c.a(android.content.Context, java.lang.String):void");
    }

    private static String a() {
        return c.class.getName().contains(k.a()) ? String.valueOf(k.a()) + ".xml" : "channelcfg.xml";
    }

    private static String b(Context ctx, String xmlName) {
        String data = "";
        try {
            InputStream in = ctx.getResources().getAssets().open(xmlName);
            byte[] buffer = new byte[in.available()];
            in.read(buffer);
            String data2 = new String(buffer, RSASignature.c);
            try {
                in.close();
                return data2;
            } catch (Exception e) {
                e = e;
                data = data2;
                Log.d(b, "无法读取到xml配置文件： " + e.toString());
                return data;
            }
        } catch (Exception e2) {
            e = e2;
        }
    }
}
