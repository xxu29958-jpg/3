package com.xiaomi.gamecenter.reportsdk.log;

/* JADX INFO: loaded from: classes3.dex */
public interface ILogAppender {
    void close();

    void debug(String str, String str2);

    void error(String str, String str2, Throwable th);
}
