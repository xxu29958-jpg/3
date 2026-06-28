package com.xiaomi.onetrack.c;

/* JADX INFO: loaded from: classes3.dex */
class r implements Runnable {
    final /* synthetic */ m a;

    r(m mVar) {
        this.a = mVar;
    }

    /* JADX WARN: Removed duplicated region for block: B:35:0x009b A[EXC_TOP_SPLITTER, PHI: r4
  0x009b: PHI (r4v3 android.database.Cursor) = (r4v2 android.database.Cursor), (r4v4 android.database.Cursor) binds: [B:19:0x00b3, B:12:0x0099] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    @Override // java.lang.Runnable
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void run() {
        /*
            r14 = this;
            java.lang.String r0 = "*** deleted obsolete item count="
            java.lang.String r1 = "after delete obsolete record remains="
            java.lang.String r2 = "remove obsolete messages failed with "
            com.xiaomi.onetrack.c.m r3 = r14.a
            com.xiaomi.onetrack.c.m$a r3 = com.xiaomi.onetrack.c.m.a(r3)
            if (r3 != 0) goto L10
            goto Lb7
        L10:
            com.xiaomi.onetrack.c.m r3 = r14.a
            com.xiaomi.onetrack.c.m$a r3 = com.xiaomi.onetrack.c.m.a(r3)
            monitor-enter(r3)
            r4 = 0
            com.xiaomi.onetrack.c.m r5 = r14.a     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            com.xiaomi.onetrack.c.m$a r5 = com.xiaomi.onetrack.c.m.a(r5)     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            android.database.sqlite.SQLiteDatabase r6 = r5.getWritableDatabase()     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            java.util.Calendar r5 = java.util.Calendar.getInstance()     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            long r7 = java.lang.System.currentTimeMillis()     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            r5.setTimeInMillis(r7)     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            r7 = 6
            int r8 = r5.get(r7)     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            int r8 = r8 + (-7)
            r5.set(r7, r8)     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            r7 = 11
            r8 = 0
            r5.set(r7, r8)     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            r7 = 12
            r5.set(r7, r8)     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            r7 = 13
            r5.set(r7, r8)     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            long r7 = r5.getTimeInMillis()     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            java.lang.String r9 = "timestamp < ? "
            java.lang.String r5 = java.lang.Long.toString(r7)     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            java.lang.String[] r10 = new java.lang.String[]{r5}     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            java.lang.String r7 = "events"
            java.lang.String r5 = "timestamp"
            java.lang.String[] r8 = new java.lang.String[]{r5}     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            java.lang.String r13 = "timestamp ASC"
            r11 = 0
            r12 = 0
            android.database.Cursor r4 = r6.query(r7, r8, r9, r10, r11, r12, r13)     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            int r5 = r4.getCount()     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            if (r5 == 0) goto L82
            java.lang.String r5 = "events"
            int r5 = r6.delete(r5, r9, r10)     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            java.lang.String r6 = "SystemImpCacheManager"
            java.lang.StringBuilder r7 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            r7.<init>(r0)     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            r7.append(r5)     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            java.lang.String r0 = r7.toString()     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            com.xiaomi.onetrack.util.q.a(r6, r0)     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
        L82:
            com.xiaomi.onetrack.c.m r0 = r14.a     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            long r5 = r0.d()     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            java.lang.String r0 = "SystemImpCacheManager"
            java.lang.StringBuilder r7 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            r7.<init>(r1)     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            r7.append(r5)     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            java.lang.String r1 = r7.toString()     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            com.xiaomi.onetrack.util.q.a(r0, r1)     // Catch: java.lang.Throwable -> L9f java.lang.Exception -> La1
            if (r4 == 0) goto Lb6
        L9b:
            r4.close()     // Catch: java.lang.Exception -> Lb6 java.lang.Throwable -> Lbe
            goto Lb6
        L9f:
            r0 = move-exception
            goto Lb8
        La1:
            r0 = move-exception
            java.lang.String r1 = "SystemImpCacheManager"
            java.lang.StringBuilder r5 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L9f
            r5.<init>(r2)     // Catch: java.lang.Throwable -> L9f
            r5.append(r0)     // Catch: java.lang.Throwable -> L9f
            java.lang.String r0 = r5.toString()     // Catch: java.lang.Throwable -> L9f
            com.xiaomi.onetrack.util.q.d(r1, r0)     // Catch: java.lang.Throwable -> L9f
            if (r4 == 0) goto Lb6
            goto L9b
        Lb6:
            monitor-exit(r3)     // Catch: java.lang.Throwable -> Lbe
        Lb7:
            return
        Lb8:
            if (r4 == 0) goto Lc0
            r4.close()     // Catch: java.lang.Throwable -> Lbe java.lang.Exception -> Lc0
            goto Lc0
        Lbe:
            r0 = move-exception
            goto Lc1
        Lc0:
            throw r0     // Catch: java.lang.Throwable -> Lbe
        Lc1:
            monitor-exit(r3)     // Catch: java.lang.Throwable -> Lbe
            throw r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.onetrack.c.r.run():void");
    }
}
