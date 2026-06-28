package com.bantuxiaomi.net;

import cn.thinkingdata.core.router.TRouterMap;
import java.io.File;
import java.io.Serializable;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: PostParameter.java */
/* JADX INFO: loaded from: classes.dex */
public final class b implements Serializable, Comparable {
    private static final long d = -8708108746980739212L;
    private static final String e = "image/jpeg";
    private static final String f = "image/gif";
    private static final String g = "image/png";
    private static final String h = "application/octet-stream";
    String a;
    String b;
    private File c;

    public b(String name, String value) {
        this.c = null;
        this.a = name;
        this.b = value;
    }

    private b(String name, double value) {
        this.c = null;
        this.a = name;
        this.b = String.valueOf(value);
    }

    private b(String name, int value) {
        this.c = null;
        this.a = name;
        this.b = String.valueOf(value);
    }

    private b(String name, File file) {
        this.c = null;
        this.a = name;
        this.c = file;
    }

    private String a() {
        return this.a;
    }

    private String b() {
        return this.b;
    }

    private File c() {
        return this.c;
    }

    private boolean d() {
        return this.c != null;
    }

    private String e() {
        if (!d()) {
            throw new IllegalStateException("not a file");
        }
        String extensions = this.c.getName();
        int index = extensions.lastIndexOf(TRouterMap.DOT);
        if (-1 != index) {
            String extensions2 = extensions.substring(extensions.lastIndexOf(TRouterMap.DOT) + 1).toLowerCase();
            if (extensions2.length() == 3) {
                if ("gif".equals(extensions2)) {
                    return f;
                }
                if ("png".equals(extensions2)) {
                    return g;
                }
                if ("jpg".equals(extensions2)) {
                    return e;
                }
                return "application/octet-stream";
            }
            if (extensions2.length() == 4 && "jpeg".equals(extensions2)) {
                return e;
            }
            return "application/octet-stream";
        }
        return "application/octet-stream";
    }

    private static boolean a(b[] params) {
        int i = 0;
        boolean containsFile = false;
        if (params == null) {
            return false;
        }
        int length = params.length;
        while (true) {
            if (i >= length) {
                break;
            }
            if (!params[i].d()) {
                i++;
            } else {
                containsFile = true;
                break;
            }
        }
        return containsFile;
    }

    private static boolean a(List<b> params) {
        Iterator<b> it = params.iterator();
        while (it.hasNext()) {
            if (it.next().d()) {
                return true;
            }
        }
        return false;
    }

    private static b[] a(String name, String value) {
        return new b[]{new b(name, value)};
    }

    private static b[] a(String name, int value) {
        return new b[]{new b(name, String.valueOf(value))};
    }

    private static b[] a(String name1, String value1, String name2, String value2) {
        return new b[]{new b(name1, value1), new b(name2, value2)};
    }

    private static b[] a(String name1, int value1, String name2, int value2) {
        return new b[]{new b(name1, String.valueOf(value1)), new b(name2, String.valueOf(value2))};
    }

    public final int hashCode() {
        int result = this.a.hashCode();
        return (this.c != null ? this.c.hashCode() : 0) + (((result * 31) + this.b.hashCode()) * 31);
    }

    public final boolean equals(Object obj) {
        if (obj == null) {
            return false;
        }
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b that = (b) obj;
        if (this.c != null) {
            if (!this.c.equals(that.c)) {
                return false;
            }
        } else if (that.c != null) {
            return false;
        }
        return this.a.equals(that.a) && this.b.equals(that.b);
    }

    public final String toString() {
        return "PostParameter{name='" + this.a + "', value='" + this.b + "', file=" + this.c + '}';
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object o) {
        b that = (b) o;
        int compared = this.a.compareTo(that.a);
        if (compared == 0) {
            return this.b.compareTo(that.b);
        }
        return compared;
    }

    private static String b(b[] httpParams) {
        if (httpParams == null) {
            return "";
        }
        StringBuffer buf = new StringBuffer();
        for (int j = 0; j < httpParams.length; j++) {
            if (httpParams[j].d()) {
                throw new IllegalArgumentException("parameter [" + httpParams[j].a + "]should be text");
            }
            if (j != 0) {
                buf.append(com.alipay.sdk.m.s.a.n);
            }
            try {
                buf.append(URLEncoder.encode(httpParams[j].a, "UTF-8")).append("=").append(URLEncoder.encode(httpParams[j].b, "UTF-8"));
            } catch (UnsupportedEncodingException e2) {
            }
        }
        return buf.toString();
    }
}
