package com.netease.htprotect.e;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    public static int a(byte[] bArr) {
        if (bArr == null) {
            return -99;
        }
        return (bArr[0] & 255) | ((bArr[3] & 255) << 24) | ((bArr[2] & 255) << 16) | ((bArr[1] & 255) << 8);
    }
}
