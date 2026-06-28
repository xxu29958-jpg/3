package com.xiaomi.gamecenter.reportsdk;

/* JADX INFO: loaded from: classes3.dex */
public class InsertRecord implements Runnable {
    public ReportDataCreator dataCreator;
    public long dbKey;
    public int method;
    public String mid;
    public int num;
    public String param;
    public String uid;

    public InsertRecord(ReportDataCreator reportDataCreator, int i, int i2) {
        this.dbKey = -1L;
        this.dataCreator = reportDataCreator;
        this.method = i;
        this.num = i2;
    }

    public InsertRecord(String str, int i, int i2, long j) {
        this.param = str;
        this.method = i;
        this.num = i2;
        this.dbKey = j;
    }

    public InsertRecord(String str, int i, long j) {
        this.param = str;
        this.method = i;
        this.dbKey = j;
    }

    public int getMethod() {
        return this.method;
    }

    public int getNum() {
        return this.num;
    }

    /* JADX WARN: Removed duplicated region for block: B:71:0x01d5  */
    @Override // java.lang.Runnable
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void run() {
        /*
            Method dump skipped, instruction units count: 717
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.reportsdk.InsertRecord.run():void");
    }

    public void setMid(String str) {
        this.mid = str;
    }

    public void setUid(String str) {
        this.uid = str;
    }
}
