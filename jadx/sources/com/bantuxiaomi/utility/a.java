package com.bantuxiaomi.utility;

import android.text.TextUtils;
import android.util.Log;
import com.bantuxiaomi.apiadapter.IAdapterFactory;
import com.bantuxiaomi.ex.ExUtils;

/* JADX INFO: compiled from: AdapterFactoryHelper.java */
/* JADX INFO: loaded from: classes.dex */
public final class a {
    private static final String a = "undefined";

    public static IAdapterFactory a() {
        String channelName = a;
        try {
            String xmlChannelName = AppConfig.getInstance().getConfigValue(String.valueOf(k.a()) + "_channel_name");
            if (!TextUtils.isEmpty(xmlChannelName)) {
                channelName = xmlChannelName.trim();
            }
        } catch (Exception e) {
            channelName = a;
        }
        if (TextUtils.isEmpty(channelName)) {
            channelName = a;
        }
        Log.d("chenjia", "channelName: " + channelName);
        String channelAdapterName = "com.bantuxiaomi.apiadapter." + channelName + ".AdapterFactory";
        try {
            return (IAdapterFactory) Class.forName(channelAdapterName).newInstance();
        } catch (Exception e2) {
            ExUtils.printThrowableInfo(e2);
            return null;
        }
    }
}
