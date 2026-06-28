package com.xiaomi.gamecenter.reportsdk.utils;

import java.util.Random;
import java.util.UUID;

/* JADX INFO: loaded from: classes3.dex */
public class TelUtils {
    public static int versionCode = 1;

    public static int getRandom(int i) {
        return new Random().nextInt(i) + 1;
    }

    public static String getRandomIndex() {
        return MD5.getMD5_16(UUID.randomUUID().toString().getBytes());
    }
}
