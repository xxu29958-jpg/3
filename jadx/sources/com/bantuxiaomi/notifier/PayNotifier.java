package com.bantuxiaomi.notifier;

/* JADX INFO: loaded from: classes.dex */
public interface PayNotifier {
    void onCancel(String str);

    void onFailed(String str, String str2, String str3);

    void onSuccess(String str, String str2, String str3);
}
