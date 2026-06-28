package com.xiaomi.gamecenter.channel.qw;

import com.xiaomi.gamecenter.channel.st.c;
import java.io.File;
import java.io.IOException;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public final class b {
    /* JADX WARN: Removed duplicated region for block: B:27:0x0060  */
    /* JADX WARN: Removed duplicated region for block: B:36:0x0063 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.lang.String a(java.io.File r3, int r4) {
        /*
            r4 = 0
            if (r3 == 0) goto L76
            boolean r0 = r3.exists()
            if (r0 == 0) goto L76
            boolean r0 = r3.isFile()
            if (r0 != 0) goto L10
            goto L76
        L10:
            if (r3 == 0) goto L60
            boolean r0 = r3.exists()
            if (r0 == 0) goto L60
            boolean r0 = r3.isFile()
            if (r0 != 0) goto L1f
            goto L60
        L1f:
            if (r3 == 0) goto L42
            boolean r0 = r3.exists()
            if (r0 == 0) goto L42
            boolean r0 = r3.isFile()
            if (r0 != 0) goto L2e
            goto L42
        L2e:
            java.util.Map r3 = a(r3)
            if (r3 == 0) goto L42
            r0 = 1296648281(0x4d494859, float:2.11060112E8)
            java.lang.Integer r0 = java.lang.Integer.valueOf(r0)
            java.lang.Object r3 = r3.get(r0)
            java.nio.ByteBuffer r3 = (java.nio.ByteBuffer) r3
            goto L43
        L42:
            r3 = r4
        L43:
            if (r3 == 0) goto L60
            byte[] r0 = r3.array()
            int r1 = r3.arrayOffset()
            int r2 = r3.position()
            int r1 = r1 + r2
            int r2 = r3.arrayOffset()
            int r3 = r3.limit()
            int r2 = r2 + r3
            byte[] r3 = java.util.Arrays.copyOfRange(r0, r1, r2)
            goto L61
        L60:
            r3 = r4
        L61:
            if (r3 == 0) goto L76
            int r0 = r3.length     // Catch: java.lang.Exception -> L72
            if (r0 <= 0) goto L76
            byte[] r3 = com.xiaomi.gamecenter.channel.st.b.a(r3)     // Catch: java.lang.Exception -> L72
            java.lang.String r0 = new java.lang.String     // Catch: java.lang.Exception -> L72
            java.lang.String r1 = "UTF-8"
            r0.<init>(r3, r1)     // Catch: java.lang.Exception -> L72
            return r0
        L72:
            r3 = move-exception
            r3.printStackTrace()
        L76:
            return r4
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.channel.qw.b.a(java.io.File, int):java.lang.String");
    }

    private static Map a(File file) throws com.xiaomi.gamecenter.channel.st.qw.b {
        if (file != null && file.exists() && file.isFile()) {
            try {
                return c.a(c.a(file));
            } catch (com.xiaomi.gamecenter.channel.st.qw.b unused) {
                throw new com.xiaomi.gamecenter.channel.st.qw.b("APK : " + file.getAbsolutePath() + " not have apk signature block");
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
        return null;
    }
}
