package com.xiaomi.gamecenter.sdk.milink;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;

/* JADX INFO: loaded from: classes3.dex */
public class LoginBaseEvent {

    public static class DefaultEvent {
        public static ChangeQuickRedirect changeQuickRedirect;
        private int a;
        private String b;
        private int c = -1;

        public DefaultEvent(int i, String str, int i2) {
            this.a = i;
            this.b = str;
        }

        public int a() {
            return this.a;
        }

        public String b() {
            return this.b;
        }

        public int c() {
            return this.c;
        }
    }

    public static class ReportEvent {
        public static ChangeQuickRedirect changeQuickRedirect;
        private int a;
        private int b;
        private String c;
        private String d;

        public ReportEvent(int i, int i2) {
            this.a = i;
            this.b = i2;
        }

        public ReportEvent(int i, int i2, String str, String str2) {
            this.a = i;
            this.b = i2;
            this.c = str;
            this.d = str2;
        }

        public int a() {
            return this.a;
        }

        public int b() {
            return this.b;
        }

        public String c() {
            return this.c;
        }

        public String d() {
            return this.d;
        }
    }

    public static class ShowTipDialogEvent {
        public static ChangeQuickRedirect changeQuickRedirect;
        private int a;
        private String b;

        public ShowTipDialogEvent(int i, String str) {
            this.a = i;
            this.b = str;
        }

        public int a() {
            return this.a;
        }

        public String b() {
            return this.b;
        }
    }

    public static class StartLoginEvent {
        public static ChangeQuickRedirect changeQuickRedirect;
        private int a;
        private boolean b;

        public StartLoginEvent(int i, boolean z) {
            this.a = i;
            this.b = z;
        }

        public int a() {
            return this.a;
        }

        public boolean b() {
            return this.b;
        }
    }
}
