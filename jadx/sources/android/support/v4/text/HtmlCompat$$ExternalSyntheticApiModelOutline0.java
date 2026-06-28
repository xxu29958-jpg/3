package android.support.v4.text;

import android.graphics.Rect;
import android.graphics.Typeface;
import android.os.LocaleList;
import android.text.PrecomputedText;
import android.text.TextPaint;
import android.view.DisplayCutout;
import java.io.FileDescriptor;
import java.util.List;
import java.util.Locale;

/* JADX INFO: compiled from: D8$$SyntheticClass */
/* JADX INFO: loaded from: classes3.dex */
public final /* synthetic */ class HtmlCompat$$ExternalSyntheticApiModelOutline0 {
    public static /* synthetic */ Typeface.Builder m(FileDescriptor fileDescriptor) {
        return new Typeface.Builder(fileDescriptor);
    }

    public static /* bridge */ /* synthetic */ LocaleList m(Object obj) {
        return (LocaleList) obj;
    }

    public static /* synthetic */ LocaleList m(Locale[] localeArr) {
        return new LocaleList(localeArr);
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* synthetic */ PrecomputedText.Params.Builder m29m(TextPaint textPaint) {
        return new PrecomputedText.Params.Builder(textPaint);
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ PrecomputedText m30m(Object obj) {
        return (PrecomputedText) obj;
    }

    public static /* synthetic */ DisplayCutout m(Rect rect, List list) {
        return new DisplayCutout(rect, list);
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ DisplayCutout m33m(Object obj) {
        return (DisplayCutout) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* synthetic */ void m39m() {
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ boolean m44m(Object obj) {
        return obj instanceof LocaleList;
    }

    /* JADX INFO: renamed from: m$1, reason: collision with other method in class */
    public static /* synthetic */ void m48m$1() {
    }

    public static /* bridge */ /* synthetic */ boolean m$1(Object obj) {
        return obj instanceof PrecomputedText;
    }
}
