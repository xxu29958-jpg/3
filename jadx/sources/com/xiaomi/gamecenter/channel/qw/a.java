package com.xiaomi.gamecenter.channel.qw;

import java.io.File;

/* JADX INFO: loaded from: classes3.dex */
public final class a {
    public static String a(File file) throws Exception {
        try {
            return com.xiaomi.gamecenter.channel.st.b.a(file);
        } catch (Exception unused) {
            throw new Exception("APK : " + file.getAbsolutePath() + " don't have channel info from Zip Comment");
        }
    }

    public static boolean a(File file, String str) {
        return str != null && str.equals(b.a(file, 1296648281));
    }
}
