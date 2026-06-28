package com.xiaomi.onetrack.b;

import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes3.dex */
class j implements Callable<k> {
    final /* synthetic */ String a;
    final /* synthetic */ h b;

    j(h hVar, String str) {
        this.b = hVar;
        this.a = str;
    }

    /* JADX WARN: Removed duplicated region for block: B:36:0x008c A[EXC_TOP_SPLITTER, PHI: r4
  0x008c: PHI (r4v3 android.database.Cursor) = (r4v2 android.database.Cursor), (r4v5 android.database.Cursor) binds: [B:24:0x008a, B:15:0x007a] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:40:0x0098 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // java.util.concurrent.Callable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public com.xiaomi.onetrack.b.k call() throws java.lang.Exception {
        /*
            r12 = this;
            java.lang.String r1 = "getConfig  cursor.close"
            java.lang.String r2 = "ConfigDbManager"
            r3 = 0
            java.lang.String r7 = "app_id=?"
            com.xiaomi.onetrack.b.h r0 = r12.b     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
            com.xiaomi.onetrack.b.g r0 = com.xiaomi.onetrack.b.h.a(r0)     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
            android.database.sqlite.SQLiteDatabase r4 = r0.getWritableDatabase()     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
            java.lang.String r5 = "events_cloud"
            java.lang.String r0 = r12.a     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
            java.lang.String[] r8 = new java.lang.String[]{r0}     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
            r10 = 0
            r11 = 0
            r6 = 0
            r9 = 0
            android.database.Cursor r4 = r4.query(r5, r6, r7, r8, r9, r10, r11)     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
            java.lang.String r0 = "app_id"
            int r0 = r4.getColumnIndex(r0)     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            java.lang.String r5 = "cloud_data"
            int r5 = r4.getColumnIndex(r5)     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            java.lang.String r6 = "data_hash"
            int r6 = r4.getColumnIndex(r6)     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            java.lang.String r7 = "timestamp"
            int r7 = r4.getColumnIndex(r7)     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            boolean r8 = r4.moveToNext()     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            if (r8 == 0) goto L7a
            com.xiaomi.onetrack.b.k r8 = new com.xiaomi.onetrack.b.k     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            r8.<init>()     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            java.lang.String r0 = r4.getString(r0)     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            r8.a = r0     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            java.lang.String r0 = r4.getString(r5)     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            boolean r5 = android.text.TextUtils.isEmpty(r0)     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            if (r5 != 0) goto L5b
            org.json.JSONObject r5 = new org.json.JSONObject     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            r5.<init>(r0)     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            r8.e = r5     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
        L5b:
            org.json.JSONObject r0 = r8.e     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            int r0 = com.xiaomi.onetrack.b.h.a(r0)     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            long r9 = (long) r0     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            r8.b = r9     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            java.lang.String r0 = r4.getString(r6)     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            r8.d = r0     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            long r5 = r4.getLong(r7)     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            r8.c = r5     // Catch: java.lang.Exception -> L7d java.lang.Throwable -> L94
            if (r4 == 0) goto L79
            r4.close()     // Catch: java.lang.Exception -> L76
            return r8
        L76:
            com.xiaomi.onetrack.util.q.a(r2, r1)
        L79:
            return r8
        L7a:
            if (r4 == 0) goto L93
            goto L8c
        L7d:
            r0 = move-exception
            goto L83
        L7f:
            r0 = move-exception
            goto L96
        L81:
            r0 = move-exception
            r4 = r3
        L83:
            java.lang.String r0 = r0.getMessage()     // Catch: java.lang.Throwable -> L94
            com.xiaomi.onetrack.util.q.a(r2, r0)     // Catch: java.lang.Throwable -> L94
            if (r4 == 0) goto L93
        L8c:
            r4.close()     // Catch: java.lang.Exception -> L90
            goto L93
        L90:
            com.xiaomi.onetrack.util.q.a(r2, r1)
        L93:
            return r3
        L94:
            r0 = move-exception
            r3 = r4
        L96:
            if (r3 == 0) goto L9f
            r3.close()     // Catch: java.lang.Exception -> L9c
            goto L9f
        L9c:
            com.xiaomi.onetrack.util.q.a(r2, r1)
        L9f:
            throw r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.onetrack.b.j.call():com.xiaomi.onetrack.b.k");
    }
}
