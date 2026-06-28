package com.xiaomi.gamecenter.reportsdk.model;

import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class EXT {
    public String account;
    public String accountapi;
    public String code;
    public String exStack;
    public String exname;
    public String from;
    public String localtime;
    public String migc;
    public String misg;
    public String packageName;
    public PayInfo payInfo;
    public int pay_method;
    public String sext;
    public Map<String, Long> timeMap;

    public PayInfo getPayInfo() {
        if (this.payInfo == null) {
            this.payInfo = new PayInfo();
        }
        return this.payInfo;
    }
}
