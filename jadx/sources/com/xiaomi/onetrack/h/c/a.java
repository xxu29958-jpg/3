package com.xiaomi.onetrack.h.c;

import java.util.HashMap;

/* JADX INFO: loaded from: classes3.dex */
public class a {
    HashMap<String, HashMap<String, Integer>> a;
    private String b;
    private int c;
    private HashMap<String, Integer> d;

    private a(C0082a c0082a) {
        this.b = c0082a.a;
        this.c = c0082a.b;
        this.a = c0082a.c;
        this.d = c0082a.d;
    }

    public String a() {
        return this.b;
    }

    public void a(String str) {
        this.b = str;
    }

    public int b() {
        return this.c;
    }

    public void a(int i) {
        this.c = i;
    }

    public HashMap<String, HashMap<String, Integer>> c() {
        return this.a;
    }

    public void a(HashMap<String, HashMap<String, Integer>> map) {
        this.a = map;
    }

    public HashMap<String, Integer> d() {
        return this.d;
    }

    public void b(HashMap<String, Integer> map) {
        this.d = map;
    }

    /* JADX INFO: renamed from: com.xiaomi.onetrack.h.c.a$a, reason: collision with other inner class name */
    public static class C0082a {
        private String a;
        private int b;
        private HashMap<String, HashMap<String, Integer>> c;
        private HashMap<String, Integer> d;

        public C0082a a(String str) {
            this.a = str;
            return this;
        }

        public C0082a a(int i) {
            this.b = i;
            return this;
        }

        public C0082a a(HashMap<String, HashMap<String, Integer>> map) {
            this.c = map;
            return this;
        }

        public C0082a b(HashMap<String, Integer> map) {
            this.d = map;
            return this;
        }

        public a a() {
            return new a(this);
        }
    }
}
