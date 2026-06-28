package com.xiaomi.gamecenter.sdk.ui.notice.imageload;

import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes3.dex */
public interface OnImageLoadListener {
    void onLoadFail();

    void onLoadSuccess(Object obj, Drawable drawable);
}
