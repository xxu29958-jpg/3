package com.alipay.sdk.m.l0;

/* JADX INFO: loaded from: classes3.dex */
public class c {
    public static byte[] a(int i) {
        return new byte[]{(byte) ((i >> 24) % 256), (byte) ((i >> 16) % 256), (byte) ((i >> 8) % 256), (byte) (i % 256)};
    }
}
