package com.netease.htprotect.factory;

import android.content.Context;
import com.netease.htprotect.HTPCallback;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    public JNIFactory a = JNIFactory.getInstance();

    private String a(String str, int i) {
        return this.a.d8f5300ec791da421(str, i);
    }

    private void a() {
        this.a.f190da6241bff18bf();
    }

    private byte[] a(String str, int i, boolean z) {
        return this.a.r25d273c7ad4065c1(str, i, z);
    }

    private String b(String str, int i) {
        return this.a.e9edd62242ad7aecf(str, i);
    }

    private String c(String str, int i) {
        return this.a.r316e12523620efb7(str, i);
    }

    public final InputStream a(InputStream inputStream) {
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            byte[] bArr = new byte[1024];
            while (true) {
                int i = inputStream.read(bArr);
                if (i <= 0) {
                    return new ByteArrayInputStream(this.a.e3aa07afb863c1kva(byteArrayOutputStream.toByteArray()));
                }
                byteArrayOutputStream.write(bArr, 0, i);
            }
        } catch (Exception unused) {
            return inputStream;
        }
    }

    public final String a(int i, String str) {
        return this.a.d0f149b4da6ec477(i, str);
    }

    public final void a(Context context, String str, String str2, int i, HTPCallback hTPCallback) {
        this.a.hccd63688a790ca65(context, str, str2, i, hTPCallback);
    }

    public final void a(String str, String str2, int i) {
        this.a.db8b1e50841128606(str, str2, i);
    }

    public final void a(String str, String str2, String str3, String str4, int i, String str5) {
        this.a.t76euy9fu8bv485zh(str, str2, str3, str4, i, str5);
    }

    public final void a(boolean z, int i, int i2, int i3, int i4, int i5) {
        this.a.u233ace17d63ca9e(z, i, i2, i3, i4, i5);
    }

    public final byte[] a(byte[] bArr, int i, int i2, boolean z, int i3, boolean z2) {
        return this.a.r25d273c7ad4065c3(bArr, i, i2, z, i3, z2);
    }

    public final String b(int i, String str) {
        return this.a.w3facf96be4b4fd19(i, str);
    }
}
