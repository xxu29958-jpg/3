package com.qk.plugin.qkfx;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;

/* JADX INFO: compiled from: AlertDialog.java */
/* JADX INFO: loaded from: classes2.dex */
class CloseDrawable extends Drawable {
    private int width;
    private Paint paint = new Paint(4);
    private Bitmap bitmap = Bitmap.createBitmap(480, 854, Bitmap.Config.ARGB_8888);
    private Canvas canvas = new Canvas();

    public CloseDrawable() {
        this.canvas.setBitmap(this.bitmap);
        this.width = Math.min(this.bitmap.getWidth(), this.bitmap.getHeight());
    }

    public void init(int width, int height, int size, String backgroundColor) {
        int size2 = size / 2;
        this.paint.setColor(Color.parseColor(backgroundColor));
        this.paint.setStyle(Paint.Style.FILL);
        this.canvas.drawRect(0.0f, 0.0f, width, height, this.paint);
        Paint linePaint = new Paint(4);
        linePaint.setColor(Color.parseColor("#ffffff"));
        linePaint.setStyle(Paint.Style.STROKE);
        linePaint.setStrokeWidth(6.0f);
        linePaint.setAntiAlias(true);
        this.canvas.drawLine((width / 2) - size2, (height / 2) - size2, (width / 2) + size2, (height / 2) + size2, linePaint);
        this.canvas.drawLine((width / 2) - size2, (height / 2) + size2, (width / 2) + size2, (height / 2) - size2, linePaint);
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        canvas.drawBitmap(this.bitmap, 0.0f, 0.0f, (Paint) null);
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        return this.width;
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        return this.width;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int alpha) {
        this.paint.setAlpha(alpha);
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter cf) {
        this.paint.setColorFilter(cf);
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }
}
