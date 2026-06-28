package com.bantu.trgame;

import android.content.Context;
import android.content.pm.PackageManager;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.UnsupportedEncodingException;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class FunctionConst {
    public static String gameServerUrl = "http://pt.trgame.cn:9009";
    private static FunctionConst instance;
    public boolean EncryptResource = false;
    public boolean ShowFrame = false;
    public boolean EnableUUAd = false;
    public String WXAPPID = "";
    public String WXMCHID = "";
    public String WXSecret = "";
    public String QQAPPID = "";
    public boolean EnableGeTui = false;

    public static FunctionConst getInstance(Context context) {
        if (instance == null) {
            FunctionConst functionConst = new FunctionConst();
            instance = functionConst;
            functionConst.loadConfig(context);
        }
        return instance;
    }

    private FunctionConst() {
    }

    private String readAssetsFile(InputStream inputStream) throws Throwable {
        StringBuilder sb;
        BufferedReader bufferedReader;
        BufferedReader bufferedReader2 = null;
        try {
            try {
                sb = new StringBuilder();
                bufferedReader = new BufferedReader(new InputStreamReader(inputStream, "UTF-8"));
            } catch (Throwable th) {
                th = th;
            }
        } catch (UnsupportedEncodingException e) {
            e = e;
        } catch (IOException e2) {
            e = e2;
        }
        try {
            for (String line = bufferedReader.readLine(); line != null; line = bufferedReader.readLine()) {
                sb.append(line);
            }
            String string = sb.toString();
            try {
                bufferedReader.close();
            } catch (IOException e3) {
                e3.printStackTrace();
            }
            return string;
        } catch (UnsupportedEncodingException e4) {
            e = e4;
            bufferedReader2 = bufferedReader;
            e.printStackTrace();
            if (bufferedReader2 != null) {
                try {
                    bufferedReader2.close();
                } catch (IOException e5) {
                    e5.printStackTrace();
                }
            }
            return "";
        } catch (IOException e6) {
            e = e6;
            bufferedReader2 = bufferedReader;
            e.printStackTrace();
            if (bufferedReader2 != null) {
                try {
                    bufferedReader2.close();
                } catch (IOException e7) {
                    e7.printStackTrace();
                }
            }
            return "";
        } catch (Throwable th2) {
            th = th2;
            bufferedReader2 = bufferedReader;
            if (bufferedReader2 != null) {
                try {
                    bufferedReader2.close();
                } catch (IOException e8) {
                    e8.printStackTrace();
                }
            }
            throw th;
        }
    }

    private String getApplicationMetaData(Context context, String str) {
        try {
            return String.valueOf(context.getPackageManager().getApplicationInfo(context.getPackageName(), 128).metaData.get(str));
        } catch (PackageManager.NameNotFoundException unused) {
            return str;
        }
    }

    private void loadConfig(Context context) {
        try {
            try {
                JSONObject jSONObject = new JSONObject(readAssetsFile(context.getAssets().open("GameResources/function.txt")));
                this.EnableUUAd = jSONObject.optBoolean("EnableUUAd");
                this.EncryptResource = jSONObject.optBoolean("EncryptResource");
                this.ShowFrame = jSONObject.optBoolean("ShowFrame");
                this.WXAPPID = jSONObject.optString("WXAPPID");
                this.WXMCHID = jSONObject.optString("WXMCHID");
                this.WXSecret = jSONObject.optString("WXSecret");
                this.QQAPPID = jSONObject.optString("QQAPPID");
                this.EnableGeTui = jSONObject.optBoolean("EnableGeTui");
            } catch (JSONException e) {
                e.printStackTrace();
            }
        } catch (IOException e2) {
            e2.printStackTrace();
        }
    }

    private static String getResFileContent(Context context, String str) {
        InputStream inputStreamOpen;
        try {
            inputStreamOpen = context.getAssets().open(str);
        } catch (IOException e) {
            e.printStackTrace();
            inputStreamOpen = null;
        }
        if (inputStreamOpen == null) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStreamOpen));
        while (bufferedReader.ready()) {
            try {
                sb.append(bufferedReader.readLine());
            } catch (IOException unused) {
                return null;
            }
        }
        bufferedReader.close();
        return sb.toString();
    }

    public static void setGameServerUrlToJava(String str) {
        gameServerUrl = str;
    }
}
