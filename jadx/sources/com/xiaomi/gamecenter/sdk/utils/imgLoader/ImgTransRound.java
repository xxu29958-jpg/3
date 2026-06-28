package com.xiaomi.gamecenter.sdk.utils.imgLoader;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;

/* JADX INFO: loaded from: classes3.dex */
public class ImgTransRound extends ImgTransformation {
    public static ChangeQuickRedirect changeQuickRedirect;
    private int e;

    public ImgTransRound(int i) {
        this.e = i;
    }

    @Override // com.xiaomi.gamecenter.sdk.utils.imgLoader.ImgTransformation
    public void a(Canvas canvas, Bitmap bitmap) {
        if (PatchProxy.proxy(new Object[]{canvas, bitmap}, this, changeQuickRedirect, false, 2119, new Class[]{Canvas.class, Bitmap.class}, Void.TYPE).isSupported) {
            return;
        }
        canvas.drawARGB(0, 0, 0, 0);
        Paint paint = new Paint();
        paint.setAntiAlias(true);
        if (a() != null) {
            paint.setShader(a());
        }
        RectF rectF = new RectF(0.0f, 0.0f, this.a, this.b);
        int i = this.e;
        canvas.drawRoundRect(rectF, i, i, paint);
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_IN));
        Rect rect = new Rect();
        canvas.drawBitmap(bitmap, rect, rect, paint);
    }
}
