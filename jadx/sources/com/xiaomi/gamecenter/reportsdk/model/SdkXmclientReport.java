package com.xiaomi.gamecenter.reportsdk.model;

import android.content.Context;
import com.xiaomi.gamecenter.reportsdk.ReportAction;

/* JADX INFO: loaded from: classes3.dex */
public class SdkXmclientReport extends BaseReport {
    public String CID;
    public String appid;
    public String cpChannel;
    public String cuipage;
    public String cuipageid;
    public String from;
    public String position;
    public String uid;
    public String version;

    public SdkXmclientReport(Context context) {
        super(context);
        setAc(ReportAction.XM_CLIENT);
    }

    public String getAppid() {
        return this.appid;
    }

    public String getCID() {
        return this.CID;
    }

    public String getCpChannel() {
        return this.cpChannel;
    }

    public String getCuipage() {
        return this.cuipage;
    }

    public String getCuipageid() {
        return this.cuipageid;
    }

    public String getFrom() {
        return this.from;
    }

    public String getPosition() {
        return this.position;
    }

    public String getUid() {
        return this.uid;
    }

    public String getVersion() {
        return this.version;
    }

    public void setAppid(String str) {
        this.appid = str;
    }

    public void setCID(String str) {
        this.CID = str;
    }

    public void setCpChannel(String str) {
        this.cpChannel = str;
    }

    public void setCuipage(String str) {
        this.cuipage = str;
    }

    public void setCuipageid(String str) {
        this.cuipageid = str;
    }

    public void setFrom(String str) {
        this.from = str;
    }

    public void setPosition(String str) {
        this.position = str;
    }

    public void setUid(String str) {
        this.uid = str;
    }

    public void setVersion(String str) {
        this.version = str;
    }
}
