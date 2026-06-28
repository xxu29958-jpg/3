package com.bantuxiaomi.apiadapter.channel.check;

import android.content.Context;
import android.widget.Toast;

/* JADX INFO: compiled from: QuickToast.java */
/* JADX INFO: loaded from: classes.dex */
public final class x {
    public static Toast a(Context context, String text) {
        Toast toast = new Toast(context);
        y textView = new y(context);
        toast.setGravity(17, 0, 0);
        toast.setDuration(1);
        textView.setText(text);
        toast.setView(textView);
        return toast;
    }
}
