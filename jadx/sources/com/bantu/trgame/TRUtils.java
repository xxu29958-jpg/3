package com.bantu.trgame;

import android.util.Log;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class TRUtils {
    private static String TAG = "TRUtils";

    public static void trPlatformCall(String str) {
        Log.d(TAG, String.format("trPlatformCall %s", str));
        if (TRGame.instance == null) {
            return;
        }
        try {
            final JSONObject jSONObject = new JSONObject(str);
            TRGame.instance.runOnUiThread(new Runnable() { // from class: com.bantu.trgame.TRUtils.1
                @Override // java.lang.Runnable
                public void run() {
                    String string;
                    try {
                        string = jSONObject.getString("name");
                    } catch (JSONException e) {
                        e.printStackTrace();
                        string = null;
                    }
                    if (string.equals("startSDKQuitGame") || string.equals("gameDealExitFinish") || string.equals("loginQuGame") || string.equals("setUserData") || string.equals("qpayBegan")) {
                        return;
                    }
                    Log.d(TRUtils.TAG, "TODO" + jSONObject.toString());
                }
            });
        } catch (Exception e) {
            Log.d(TAG, e.getLocalizedMessage());
            e.printStackTrace();
        }
    }
}
