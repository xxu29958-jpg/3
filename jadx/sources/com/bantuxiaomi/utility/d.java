package com.bantuxiaomi.utility;

import com.xiaomi.gamecenter.sdk.report.SDefine;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.OutputStream;

/* JADX INFO: compiled from: Base64.java */
/* JADX INFO: loaded from: classes.dex */
public final class d {
    private static final char[] a = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".toCharArray();

    public static String a(byte[] data) {
        int len = data.length;
        StringBuffer buf = new StringBuffer((data.length * 3) / 2);
        int end = len - 3;
        int i = 0;
        while (i <= end) {
            int d = ((data[i] & 255) << 16) | ((data[i + 1] & 255) << 8) | (data[i + 2] & 255);
            buf.append(a[(d >> 18) & 63]);
            buf.append(a[(d >> 12) & 63]);
            buf.append(a[(d >> 6) & 63]);
            buf.append(a[d & 63]);
            i += 3;
        }
        if (i == (len + 0) - 2) {
            int d2 = ((data[i] & 255) << 16) | ((data[i + 1] & 255) << 8);
            buf.append(a[(d2 >> 18) & 63]);
            buf.append(a[(d2 >> 12) & 63]);
            buf.append(a[(d2 >> 6) & 63]);
            buf.append("=");
        } else if (i == (len + 0) - 1) {
            int d3 = (data[i] & 255) << 16;
            buf.append(a[(d3 >> 18) & 63]);
            buf.append(a[(d3 >> 12) & 63]);
            buf.append("==");
        }
        return buf.toString();
    }

    private static int a(char c) {
        if (c >= 'A' && c <= 'Z') {
            return c - 'A';
        }
        if (c >= 'a' && c <= 'z') {
            return (c - 'a') + 26;
        }
        if (c >= '0' && c <= '9') {
            return (c - '0') + 26 + 26;
        }
        switch (c) {
            case '+':
                return 62;
            case '/':
                return 63;
            case SDefine.ad /* 61 */:
                return 0;
            default:
                throw new RuntimeException("unexpected code: " + c);
        }
    }

    public static byte[] a(String s) {
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        try {
            a(s, bos);
            byte[] decodedBytes = bos.toByteArray();
            try {
                bos.close();
            } catch (IOException ex) {
                System.err.println("Error while decoding BASE64: " + ex.toString());
            }
            return decodedBytes;
        } catch (IOException e) {
            throw new RuntimeException();
        }
    }

    private static void a(String s, OutputStream os) throws IOException {
        int i = 0;
        int len = s.length();
        while (true) {
            if (i < len && s.charAt(i) <= ' ') {
                i++;
            } else if (i != len) {
                int tri = (a(s.charAt(i)) << 18) + (a(s.charAt(i + 1)) << 12) + (a(s.charAt(i + 2)) << 6) + a(s.charAt(i + 3));
                os.write((tri >> 16) & 255);
                if (s.charAt(i + 2) != '=') {
                    os.write((tri >> 8) & 255);
                    if (s.charAt(i + 3) != '=') {
                        os.write(tri & 255);
                        i += 4;
                    } else {
                        return;
                    }
                } else {
                    return;
                }
            } else {
                return;
            }
        }
    }
}
