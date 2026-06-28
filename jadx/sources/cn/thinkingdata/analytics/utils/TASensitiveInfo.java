package cn.thinkingdata.analytics.utils;

import android.content.Context;
import android.provider.Settings;
import com.xiaomi.onetrack.api.al;

/* JADX INFO: loaded from: classes.dex */
public class TASensitiveInfo {
    public String getAndroidID(Context context) {
        try {
            return Settings.Secure.getString(context.getContentResolver(), al.D);
        } catch (Exception e) {
            e.printStackTrace();
            return "";
        }
    }
}
