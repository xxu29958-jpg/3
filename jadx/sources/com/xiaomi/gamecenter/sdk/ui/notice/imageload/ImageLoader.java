package com.xiaomi.gamecenter.sdk.ui.notice.imageload;

import android.content.Context;
import android.widget.ImageView;
import com.xiaomi.gamecenter.sdk.entry.Image;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.utils.imgLoader.ImgTransformation;
import com.xiaomi.gamecenter.sdk.utils.imgLoader.c;

/* JADX INFO: loaded from: classes3.dex */
public class ImageLoader {
    private static final String GIF_TAG = "download/Wali";
    public static ChangeQuickRedirect changeQuickRedirect;

    public interface ImgCallback {
        void onLoad(boolean z, String str);
    }

    public static void bindImagePlaceHolder(Context context, ImageView imageView, int i) {
        if (PatchProxy.proxy(new Object[]{context, imageView, new Integer(i)}, null, changeQuickRedirect, true, 1666, new Class[]{Context.class, ImageView.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        if (i != 0) {
            try {
                imageView.setBackgroundResource(i);
            } catch (Throwable unused) {
                return;
            }
        }
        imageView.setImageDrawable(null);
    }

    public static void loadImage(Context context, ImageView imageView, Image image) {
        if (PatchProxy.proxy(new Object[]{context, imageView, image}, null, changeQuickRedirect, true, 1667, new Class[]{Context.class, ImageView.class, Image.class}, Void.TYPE).isSupported) {
            return;
        }
        loadImage(context, imageView, image, 0, 0, 0, (ImgTransformation) null);
    }

    public static void loadImage(Context context, ImageView imageView, Image image, int i, int i2, int i3, ImgTransformation imgTransformation) {
        Object[] objArr = {context, imageView, image, new Integer(i), new Integer(i2), new Integer(i3), imgTransformation};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Integer.TYPE;
        if (PatchProxy.proxy(objArr, null, changeQuickRedirect2, true, 1668, new Class[]{Context.class, ImageView.class, Image.class, cls, cls, cls, ImgTransformation.class}, Void.TYPE).isSupported) {
            return;
        }
        if (image == null) {
            bindImagePlaceHolder(context, imageView, i);
        } else {
            loadImage(context, imageView, image.getImagePath(), i, i2, i3, imgTransformation);
        }
    }

    public static void loadImage(Context context, ImageView imageView, Image image, int i, int i2, int i3, ImgTransformation imgTransformation, boolean z, boolean z2) {
        Object[] objArr = {context, imageView, image, new Integer(i), new Integer(i2), new Integer(i3), imgTransformation, new Byte(z ? (byte) 1 : (byte) 0), new Byte(z2 ? (byte) 1 : (byte) 0)};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Integer.TYPE;
        Class cls2 = Boolean.TYPE;
        if (PatchProxy.proxy(objArr, null, changeQuickRedirect2, true, 1669, new Class[]{Context.class, ImageView.class, Image.class, cls, cls, cls, ImgTransformation.class, cls2, cls2}, Void.TYPE).isSupported) {
            return;
        }
        if (image == null) {
            bindImagePlaceHolder(context, imageView, i);
        } else {
            loadImage(context, imageView, image.getImagePath(), i, i2, i3, imgTransformation, z, z2);
        }
    }

    public static void loadImage(Context context, ImageView imageView, Image image, int i, ImgTransformation imgTransformation) {
        if (PatchProxy.proxy(new Object[]{context, imageView, image, new Integer(i), imgTransformation}, null, changeQuickRedirect, true, 1671, new Class[]{Context.class, ImageView.class, Image.class, Integer.TYPE, ImgTransformation.class}, Void.TYPE).isSupported) {
            return;
        }
        if (image == null) {
            bindImagePlaceHolder(context, imageView, i);
        } else {
            loadImage(context, imageView, image.getImagePath(), i, 0, 0, imgTransformation);
        }
    }

    public static void loadImage(Context context, ImageView imageView, Image image, int i, ImgTransformation imgTransformation, boolean z, boolean z2) {
        Object[] objArr = {context, imageView, image, new Integer(i), imgTransformation, new Byte(z ? (byte) 1 : (byte) 0), new Byte(z2 ? (byte) 1 : (byte) 0)};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Boolean.TYPE;
        if (PatchProxy.proxy(objArr, null, changeQuickRedirect2, true, 1672, new Class[]{Context.class, ImageView.class, Image.class, Integer.TYPE, ImgTransformation.class, cls, cls}, Void.TYPE).isSupported) {
            return;
        }
        if (image == null) {
            bindImagePlaceHolder(context, imageView, i);
        } else {
            loadImage(context, imageView, image.getImagePath(), i, 0, 0, imgTransformation, z, z2);
        }
    }

    public static void loadImage(Context context, ImageView imageView, String str, int i, int i2, int i3, ImgTransformation imgTransformation) {
        Object[] objArr = {context, imageView, str, new Integer(i), new Integer(i2), new Integer(i3), imgTransformation};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Integer.TYPE;
        if (PatchProxy.proxy(objArr, null, changeQuickRedirect2, true, 1673, new Class[]{Context.class, ImageView.class, String.class, cls, cls, cls, ImgTransformation.class}, Void.TYPE).isSupported) {
            return;
        }
        loadImageWithRotate(context, imageView, str, i, i2, i3, imgTransformation, 0);
    }

    public static void loadImage(Context context, ImageView imageView, String str, int i, int i2, int i3, ImgTransformation imgTransformation, ImgCallback imgCallback) {
        Object[] objArr = {context, imageView, str, new Integer(i), new Integer(i2), new Integer(i3), imgTransformation, imgCallback};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Integer.TYPE;
        if (PatchProxy.proxy(objArr, null, changeQuickRedirect2, true, 1677, new Class[]{Context.class, ImageView.class, String.class, cls, cls, cls, ImgTransformation.class, ImgCallback.class}, Void.TYPE).isSupported) {
            return;
        }
        Logger.i("ImageLoader loadUrl=" + str);
        try {
            c.a().a(context, str).a(imageView).a(i).a(imgCallback).b();
        } catch (Throwable unused) {
        }
    }

    public static void loadImage(Context context, ImageView imageView, String str, int i, int i2, int i3, ImgTransformation imgTransformation, boolean z, boolean z2) {
        Object[] objArr = {context, imageView, str, new Integer(i), new Integer(i2), new Integer(i3), imgTransformation, new Byte(z ? (byte) 1 : (byte) 0), new Byte(z2 ? (byte) 1 : (byte) 0)};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Integer.TYPE;
        Class cls2 = Boolean.TYPE;
        if (PatchProxy.proxy(objArr, null, changeQuickRedirect2, true, 1674, new Class[]{Context.class, ImageView.class, String.class, cls, cls, cls, ImgTransformation.class, cls2, cls2}, Void.TYPE).isSupported) {
            return;
        }
        loadImageWithRotate(context, imageView, str, i, i2, i3, imgTransformation, 0, z, z2);
    }

    public static void loadImage(Context context, ImageView imageView, String str, int i, ImgTransformation imgTransformation) {
        if (PatchProxy.proxy(new Object[]{context, imageView, str, new Integer(i), imgTransformation}, null, changeQuickRedirect, true, 1670, new Class[]{Context.class, ImageView.class, String.class, Integer.TYPE, ImgTransformation.class}, Void.TYPE).isSupported) {
            return;
        }
        loadImage(context, imageView, str, i, 0, 0, imgTransformation);
    }

    public static void loadImageWithRotate(Context context, ImageView imageView, String str, int i, int i2, int i3, ImgTransformation imgTransformation, int i4) {
        Object[] objArr = {context, imageView, str, new Integer(i), new Integer(i2), new Integer(i3), imgTransformation, new Integer(i4)};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Integer.TYPE;
        if (PatchProxy.proxy(objArr, null, changeQuickRedirect2, true, 1675, new Class[]{Context.class, ImageView.class, String.class, cls, cls, cls, ImgTransformation.class, cls}, Void.TYPE).isSupported) {
            return;
        }
        loadImageWithRotate(context, imageView, str, i, i2, i3, imgTransformation, i4, false, true);
    }

    public static void loadImageWithRotate(Context context, ImageView imageView, String str, int i, int i2, int i3, ImgTransformation imgTransformation, int i4, boolean z, boolean z2) {
        Object[] objArr = {context, imageView, str, new Integer(i), new Integer(i2), new Integer(i3), imgTransformation, new Integer(i4), new Byte(z ? (byte) 1 : (byte) 0), new Byte(z2 ? (byte) 1 : (byte) 0)};
        ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
        Class cls = Integer.TYPE;
        Class cls2 = Boolean.TYPE;
        if (PatchProxy.proxy(objArr, null, changeQuickRedirect2, true, 1676, new Class[]{Context.class, ImageView.class, String.class, cls, cls, cls, ImgTransformation.class, cls, cls2, cls2}, Void.TYPE).isSupported) {
            return;
        }
        Logger.e("ImageLoader loadUrl=" + str);
        try {
            c.a().a(context, str).a(imgTransformation).a(imageView).b();
        } catch (Throwable unused) {
        }
    }
}
