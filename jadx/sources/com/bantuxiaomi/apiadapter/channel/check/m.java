package com.bantuxiaomi.apiadapter.channel.check;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;

/* JADX INFO: compiled from: CloseButton.java */
/* JADX INFO: loaded from: classes.dex */
final class m extends Drawable {
    private int d;
    private Paint a = new Paint(4);
    private Bitmap c = Bitmap.createBitmap(480, 854, Bitmap.Config.ARGB_8888);
    private Canvas b = new Canvas();

    public m() {
        this.b.setBitmap(this.c);
        this.d = Math.min(this.c.getWidth(), this.c.getHeight());
    }

    public final void a(int width, int height, int size, String backgroundColor) {
        int size2 = size / 2;
        this.a.setColor(Color.parseColor(backgroundColor));
        this.a.setStyle(Paint.Style.FILL);
        this.b.drawRect(0.0f, 0.0f, width, height, this.a);
        Paint linePaint = new Paint(4);
        linePaint.setColor(Color.parseColor("#8B8B7A"));
        linePaint.setStyle(Paint.Style.STROKE);
        linePaint.setStrokeWidth(6.0f);
        linePaint.setAntiAlias(true);
        this.b.drawLine((width / 2) - size2, (height / 2) - size2, (width / 2) + size2, (height / 2) + size2, linePaint);
        this.b.drawLine((width / 2) - size2, (height / 2) + size2, (width / 2) + size2, (height / 2) - size2, linePaint);
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        canvas.drawBitmap(this.c, 0.0f, 0.0f, (Paint) null);
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicWidth() {
        return this.d;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicHeight() {
        return this.d;
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int alpha) {
        this.a.setAlpha(alpha);
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter cf) {
        this.a.setColorFilter(cf);
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        return -3;
    }
}
