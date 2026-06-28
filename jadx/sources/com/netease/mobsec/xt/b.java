package com.netease.mobsec.xt;

import com.xiaomi.gamecenter.sdk.hy.dj.config.ResultCode;
import cz.msebera.android.httpclient.message.TokenParser;
import java.io.BufferedReader;
import java.io.FileInputStream;
import java.io.InputStreamReader;

/* JADX INFO: loaded from: classes.dex */
public class b {
    public static final String a = a(new char[]{6, 16}, "͏́ʃ̎͝ɛ");
    public static final String b = a(new char[]{',', '1', 23, 190}, "̞̘˾ˑʃ͞");
    public static final String c = a(new char[]{161, 251, '\t', '~'}, "ʣʷ̀˅ʇɞ");
    public static final String d = a(new char[]{175, 191, 174, 229}, "̒ʕʳɫ̾ˈ");

    public static String a(char[] cArr, String str) {
        int length = str.length();
        for (int i = 0; i < cArr.length; i++) {
            char c2 = cArr[i];
            if (c2 > 255) {
                cArr[i] = (char) ((c2 ^ (255 & str.charAt(i % length))) & 65535);
            } else {
                int i2 = ((((((((c2 << 7) | (c2 >> 1)) & 255) + i) & 255) ^ i) & 255) + ResultCode.l) & 255;
                int i3 = (((((i2 << 7) & 255) ^ ((i2 >> 1) & 255)) & 255) - 86) & 255;
                cArr[i] = (char) ((((((i3 << 5) & 255) | ((i3 >> 3) & 255)) & 255) ^ str.charAt(i % length)) & 255 & 255);
            }
        }
        return new String(cArr);
    }

    public static boolean a() throws Throwable {
        BufferedReader bufferedReader;
        String line;
        BufferedReader bufferedReader2 = null;
        boolean z = false;
        try {
            bufferedReader = new BufferedReader(new InputStreamReader(new FileInputStream(a(new char[]{'m', 239, 6, '[', 0, 'b', 222, 'Q', 207, 'D', 'Z', TokenParser.DQUOTE, 166, 207, 22}, "ʹ̢̟ͤʜ̼"))));
        } catch (Exception unused) {
        } catch (Throwable th) {
            th = th;
        }
        try {
            do {
                try {
                    line = bufferedReader.readLine();
                    if (line != null) {
                        if (line.contains(a(new char[]{'g', 251, 219, 253, '#', 's', '_', 227, 187, 4, 217, 147, 255, 147, 'j', 155}, "̤ʣˇɢ˞ʿ")) || line.contains(a(new char[]{'|', 20, 139, 135, 167, 235, 'd', '\f', 139, 135, 'E', 'j', 215, ',', 184, 24}, "ˬˬ͎̻ͅ˻"))) {
                            break;
                        }
                    }
                } catch (Exception unused2) {
                    bufferedReader2 = bufferedReader;
                    if (bufferedReader2 != null) {
                        bufferedReader = bufferedReader2;
                    }
                    return z;
                } catch (Throwable th2) {
                    th = th2;
                    bufferedReader2 = bufferedReader;
                    if (bufferedReader2 != null) {
                        try {
                            bufferedReader2.close();
                        } catch (Exception unused3) {
                        }
                    }
                    throw th;
                }
                break;
            } while (!line.contains(a(new char[]{162, 21, '!', '[', 171, '^', 'J', 138, 'a', 4, TokenParser.DQUOTE, 246, 2}, "˛˺ʑͥ\u0382ʞ")));
            break;
            bufferedReader.close();
        } catch (Exception unused4) {
        }
        z = true;
        return z;
    }

    /* JADX WARN: Code restructure failed: missing block: B:27:0x009f, code lost:
    
        if (r0.contains(a(new char[]{156, 128, 211}, "ʼ˛͘˥͗͏")) == false) goto L39;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static boolean b() throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 261
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.netease.mobsec.xt.b.b():boolean");
    }
}
