package com.bantuxiaomi.c;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.ProgressDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.support.v4.content.FileProvider;
import android.util.Log;
import java.io.File;

/* JADX INFO: compiled from: UpateUtils.java */
/* JADX INFO: loaded from: classes.dex */
public final class b {
    private static final String a = "BaseLib U";

    public static int a(Activity activity) {
        int code = 1;
        try {
            code = activity.getPackageManager().getPackageInfo(activity.getPackageName(), 0).versionCode;
        } catch (PackageManager.NameNotFoundException e) {
            Log.e(a, e.getMessage());
        }
        Log.d(a, "currentVersionCode:" + code);
        return code;
    }

    @SuppressLint({"NewApi"})
    private static ProgressDialog a(Activity activity, DialogInterface.OnClickListener cancelListener) {
        ProgressDialog dialog = new ProgressDialog(activity);
        dialog.setMessage("正在下载更新");
        dialog.setIndeterminate(false);
        dialog.setProgressStyle(1);
        dialog.setMax(100);
        dialog.setProgress(0);
        dialog.setProgressNumberFormat("%1d MB/%2d MB");
        dialog.setCancelable(false);
        dialog.setButton(-2, "取消", cancelListener);
        return dialog;
    }

    public static void a(Activity activity, File file) {
        Intent intent = new Intent("android.intent.action.VIEW");
        intent.setFlags(268435456);
        if (Build.VERSION.SDK_INT >= 24) {
            intent.setFlags(1);
            Uri uri = FileProvider.getUriForFile(activity, String.valueOf(activity.getPackageName()) + ".fileprovider", file);
            intent.setDataAndType(uri, "application/vnd.android.package-archive");
        } else {
            intent.setDataAndType(Uri.fromFile(file), "application/vnd.android.package-archive");
        }
        activity.startActivity(intent);
    }

    public static AlertDialog a(Context ctx, CharSequence title, CharSequence message, CharSequence okText, DialogInterface.OnClickListener oklistener, CharSequence cancelText, DialogInterface.OnClickListener cancellistener) {
        AlertDialog.Builder builder = new AlertDialog.Builder(ctx);
        builder.setMessage(message);
        builder.setTitle(title);
        builder.setPositiveButton(okText, oklistener);
        builder.setNegativeButton(cancelText, cancellistener);
        builder.setCancelable(false);
        return builder.create();
    }
}
