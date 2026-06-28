package com.xiaomi.greendao.internal;

import com.xiaomi.greendao.DaoException;
import com.xiaomi.greendao.Property;
import cz.msebera.android.httpclient.message.TokenParser;

/* JADX INFO: loaded from: classes3.dex */
public class SqlUtils {
    public static final char[] a = "0123456789ABCDEF".toCharArray();

    public static String a(String str, String str2) {
        StringBuilder sb = new StringBuilder("SELECT COUNT(*) FROM \"");
        sb.append(str);
        sb.append("\" ");
        if (str2 != null) {
            sb.append(str2);
            sb.append(TokenParser.SP);
        }
        return sb.toString();
    }

    public static String a(String str, String str2, String[] strArr) {
        StringBuilder sb = new StringBuilder(str);
        sb.append(TokenParser.DQUOTE);
        sb.append(str2);
        sb.append("\" (");
        a(sb, strArr);
        sb.append(") VALUES (");
        a(sb, strArr.length);
        sb.append(')');
        return sb.toString();
    }

    public static String a(String str, String str2, String[] strArr, boolean z) {
        if (str2 == null || str2.length() < 0) {
            throw new DaoException("Table alias required");
        }
        StringBuilder sb = new StringBuilder(z ? "SELECT DISTINCT " : "SELECT ");
        a(sb, str2, strArr).append(" FROM ");
        sb.append(TokenParser.DQUOTE);
        sb.append(str);
        sb.append(TokenParser.DQUOTE);
        sb.append(TokenParser.SP);
        sb.append(str2);
        sb.append(TokenParser.SP);
        return sb.toString();
    }

    public static String a(String str, String[] strArr) {
        String str2 = "\"" + str + TokenParser.DQUOTE;
        StringBuilder sb = new StringBuilder("DELETE FROM ");
        sb.append(str2);
        if (strArr != null && strArr.length > 0) {
            sb.append(" WHERE ");
            b(sb, str2, strArr);
        }
        return sb.toString();
    }

    public static String a(String str, String[] strArr, String[] strArr2) {
        String str2 = "\"" + str + TokenParser.DQUOTE;
        StringBuilder sb = new StringBuilder("UPDATE ");
        sb.append(str2);
        sb.append(" SET ");
        b(sb, strArr);
        sb.append(" WHERE ");
        b(sb, str2, strArr2);
        return sb.toString();
    }

    public static String a(byte[] bArr) {
        return "X'" + b(bArr) + '\'';
    }

    public static StringBuilder a(StringBuilder sb, int i) {
        for (int i2 = 0; i2 < i; i2++) {
            if (i2 < i - 1) {
                sb.append("?,");
            } else {
                sb.append('?');
            }
        }
        return sb;
    }

    public static StringBuilder a(StringBuilder sb, String str) {
        sb.append(TokenParser.DQUOTE);
        sb.append(str);
        sb.append(TokenParser.DQUOTE);
        return sb;
    }

    public static StringBuilder a(StringBuilder sb, String str, Property property) {
        if (str != null) {
            sb.append(str);
            sb.append('.');
        }
        sb.append(TokenParser.DQUOTE);
        sb.append(property.e);
        sb.append(TokenParser.DQUOTE);
        return sb;
    }

    public static StringBuilder a(StringBuilder sb, String str, String str2) {
        sb.append(str);
        sb.append(".\"");
        sb.append(str2);
        sb.append(TokenParser.DQUOTE);
        return sb;
    }

    public static StringBuilder a(StringBuilder sb, String str, String[] strArr) {
        int length = strArr.length;
        for (int i = 0; i < length; i++) {
            a(sb, str, strArr[i]);
            if (i < length - 1) {
                sb.append(',');
            }
        }
        return sb;
    }

    public static StringBuilder a(StringBuilder sb, String[] strArr) {
        int length = strArr.length;
        for (int i = 0; i < length; i++) {
            sb.append(TokenParser.DQUOTE);
            sb.append(strArr[i]);
            sb.append(TokenParser.DQUOTE);
            if (i < length - 1) {
                sb.append(',');
            }
        }
        return sb;
    }

    public static String b(byte[] bArr) {
        char[] cArr = new char[bArr.length * 2];
        for (int i = 0; i < bArr.length; i++) {
            byte b = bArr[i];
            int i2 = i * 2;
            char[] cArr2 = a;
            cArr[i2] = cArr2[(b & 255) >>> 4];
            cArr[i2 + 1] = cArr2[b & 15];
        }
        return new String(cArr);
    }

    public static StringBuilder b(StringBuilder sb, String str, String[] strArr) {
        for (int i = 0; i < strArr.length; i++) {
            a(sb, str, strArr[i]).append("=?");
            if (i < strArr.length - 1) {
                sb.append(',');
            }
        }
        return sb;
    }

    public static StringBuilder b(StringBuilder sb, String[] strArr) {
        for (int i = 0; i < strArr.length; i++) {
            a(sb, strArr[i]).append("=?");
            if (i < strArr.length - 1) {
                sb.append(',');
            }
        }
        return sb;
    }
}
