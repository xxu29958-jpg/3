package com.bantuxiaomi.apiadapter.undefined;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.util.Log;
import com.bantuxiaomi.apiadapter.IActivityAdapter;
import com.bantuxiaomi.apiadapter.channel.check.g;
import com.bantuxiaomi.apiadapter.channel.check.z;

/* JADX INFO: loaded from: classes.dex */
public class ActivityAdapter implements IActivityAdapter {
    private final String a = "apiadapter.undefined";

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onActivityResult(Activity activity, int requestCode, int resultCode, Intent data) {
        Log.d("apiadapter.undefined", "onActivityResult");
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onCreate(Activity activity) {
        Log.d("apiadapter.undefined", "onCreate");
        g.o().a();
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onDestroy(Activity activity) {
        Log.d("apiadapter.undefined", "onDestroy");
        z.c();
        g.o().f();
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onNewIntent(Intent activity) {
        Log.d("apiadapter.undefined", "onNewIntent");
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onPause(Activity activity) {
        Log.d("apiadapter.undefined", "onPause");
        z.a();
        g.o().d();
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onRestart(Activity activity) {
        Log.d("apiadapter.undefined", "onRestart");
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onResume(Activity activity) {
        Log.d("apiadapter.undefined", "onResume");
        if (UserAdapter.getInstance().getUserInfo(activity) != null) {
            z.b();
        }
        g.o().c();
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onStop(Activity activity) {
        Log.d("apiadapter.undefined", "onStop");
        z.a();
        g.o().e();
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onStart(Activity activity) {
        Log.d("apiadapter.undefined", "onStart");
        g.o().b();
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onApplicationInit(Context context) {
        Log.d("apiadapter.undefined", "onApplicationInit");
        g.o().a(context);
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] grantResults) {
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onConfigurationChanged(Configuration newConfig) {
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void onWindowFocusChanged(boolean hasFocus) {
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
    public void startActivity(Intent intent) {
    }

    @Override // com.bantuxiaomi.apiadapter.IActivityAdapter
    public void startActivityForResult(Intent intent, int requestCode) {
    }
}
