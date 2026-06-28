package com.bantuxiaomi.apiadapter;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;

/* JADX INFO: loaded from: classes.dex */
public interface IActivityAdapter {
    ClassLoader getClassLoader();

    Resources getResources();

    void onActivityResult(Activity activity, int i, int i2, Intent intent);

    void onApplicationInit(Context context);

    void onConfigurationChanged(Configuration configuration);

    void onCreate(Activity activity);

    void onDestroy(Activity activity);

    void onNewIntent(Intent intent);

    void onPause(Activity activity);

    void onRequestPermissionsResult(int i, String[] strArr, int[] iArr);

    void onRestart(Activity activity);

    void onResume(Activity activity);

    void onStart(Activity activity);

    void onStop(Activity activity);

    void onWindowFocusChanged(boolean z);

    void startActivity(Intent intent);

    void startActivityForResult(Intent intent, int i);
}
