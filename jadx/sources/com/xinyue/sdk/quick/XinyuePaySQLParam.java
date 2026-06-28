package com.xinyue.sdk.quick;

import java.util.Date;

/* JADX INFO: loaded from: classes.dex */
public class XinyuePaySQLParam {
    public int _id;
    private long mTime;
    public String xinyueProductId = "";
    public String xinyueOrderId = "";
    public String ext = "";

    public XinyuePaySQLParam() {
        this.mTime = 0L;
        this.mTime = new Date().getTime();
    }

    public long getTime() {
        return this.mTime;
    }

    public void setTime(long j) {
        this.mTime = j;
    }

    public String toString() {
        return a.a("XinyuePaySQLParam{_id=").append(this._id).append(", xinyueProductId='").append(this.xinyueProductId).append('\'').append(", xinyueOrderId='").append(this.xinyueOrderId).append('\'').append(", ext='").append(this.ext).append('\'').append(", mTime=").append(this.mTime).append('}').toString();
    }
}
