package com.xiaomi.gamecenter.sdk.utils.imgLoader;

import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Shader;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public abstract class ImgTransformation {
    public static ChangeQuickRedirect changeQuickRedirect;
    protected int a = 0;
    protected int b = 0;
    protected Bitmap c = null;
    protected BitmapShader d = null;

    Bitmap a(Bitmap bitmap, int i, int i2) {
        Object[] objArr = {bitmap, new Integer(i), new Integer(i2)};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Integer.TYPE;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 2120, new Class[]{Bitmap.class, cls, cls}, Bitmap.class);
        if (patchProxyResultProxy.isSupported) {
            return (Bitmap) patchProxyResultProxy.result;
        }
        if (bitmap == null) {
            return null;
        }
        this.c = bitmap;
        if (i > bitmap.getWidth()) {
            i = bitmap.getWidth();
        }
        this.a = i;
        if (i2 > bitmap.getHeight()) {
            i2 = bitmap.getHeight();
        }
        this.b = i2;
        Matrix matrix = new Matrix();
        matrix.setScale((this.a * 1.0f) / bitmap.getWidth(), (this.b * 1.0f) / bitmap.getHeight());
        BitmapShader bitmapShader = new BitmapShader(bitmap, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
        this.d = bitmapShader;
        bitmapShader.setLocalMatrix(matrix);
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmap, 0, 0, bitmap.getWidth(), bitmap.getHeight(), matrix, true);
        Bitmap bitmapCreateBitmap2 = Bitmap.createBitmap(this.a, this.b, Bitmap.Config.ARGB_8888);
        a(new Canvas(bitmapCreateBitmap2), bitmapCreateBitmap);
        this.c = null;
        return bitmapCreateBitmap2;
    }

    public BitmapShader a() {
        return this.d;
    }

    public abstract void a(Canvas canvas, Bitmap bitmap);

    public Bitmap b() {
        return this.c;
    }
}
