package com.bantuxiaomi.apiadapter.xiaomi;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.Bundle;
import android.util.Log;
import com.bantuxiaomi.apiadapter.IActivityAdapter;

/* JADX INFO: loaded from: classes.dex */
public class ActivityAdapter implements IActivityAdapter {
    private static Context mContext = null;
    public static final String tag = "channel.xiaomi";

    public void attachBaseContext(Context context) {
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public ClassLoader getClassLoader() {
        return null;
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public Resources getResources() {
        return null;
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onConfigurationChanged(Configuration configuration) {
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
    }

    public void onRestoreInstanceState(Bundle bundle) {
    }

    public void onSaveInstanceState(Bundle bundle) {
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onWindowFocusChanged(boolean z) {
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void startActivity(Intent intent) {
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void startActivityForResult(Intent intent, int i) {
    }

    public static int getResId(String str, String str2) {
        return mContext.getResources().getIdentifier(str, str2, mContext.getPackageName());
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onActivityResult(Activity activity, int i, int i2, Intent intent) {
        Log.d(tag, "onActivityResult");
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onApplicationInit(Context context) {
        Log.d(tag, "onApplicationInit");
        mContext = context;
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onStart(Activity activity) {
        Log.d(tag, "onStart");
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onCreate(Activity activity) {
        Log.d(tag, "onCreate");
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onDestroy(Activity activity) {
        Log.d(tag, "onDestroy");
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onNewIntent(Intent intent) {
        Log.d(tag, "onNewIntent");
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onPause(Activity activity) {
        Log.d(tag, "onPause");
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onRestart(Activity activity) {
        Log.d(tag, "onRestart");
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onResume(Activity activity) {
        Log.d(tag, "onResume");
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onStop(Activity activity) {
        Log.d(tag, "onStop");
    }

    public static ActivityAdapter getInstance() {
        return AdapterHolder.adapter;
    }

    private static class AdapterHolder {
        private static ActivityAdapter adapter = new ActivityAdapter();

        private AdapterHolder() {
        }
    }
}
