package com.bantuxiaomi.b;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import com.bantuxiaomi.utility.AppConfig;

/* JADX INFO: compiled from: GlobalReceiver.java */
/* JADX INFO: loaded from: classes.dex */
public final class a extends BroadcastReceiver {
    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        if ("android.net.conn.CONNECTIVITY_CHANGE".equals(intent.getAction())) {
            NetworkInfo info = ((ConnectivityManager) context.getSystemService("connectivity")).getActiveNetworkInfo();
            if (info != null) {
                if (info.getType() == 1) {
                    AppConfig.getInstance().setNetType(1);
                    return;
                }
                switch (info.getSubtype()) {
                    case 1:
                    case 2:
                    case 4:
                    case 7:
                    case 11:
                        AppConfig.getInstance().setNetType(8);
                        break;
                    case 3:
                    case 5:
                    case 6:
                    case 8:
                    case 9:
                    case 10:
                    case 12:
                    case 14:
                    case 15:
                        AppConfig.getInstance().setNetType(9);
                        break;
                    case 13:
                        AppConfig.getInstance().setNetType(10);
                        break;
                    default:
                        AppConfig.getInstance().setNetType(0);
                        break;
                }
                return;
            }
            AppConfig.getInstance().setNetType(-1);
        }
    }
}
