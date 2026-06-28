package com.xiaomi.gamecenter.sdk.ui.mifloat.utils;

import com.xiaomi.gamecenter.sdk.account.MilinkAccountProps;
import com.xiaomi.gamecenter.sdk.entry.LoginResult;
import com.xiaomi.gamecenter.sdk.entry.UserLevelAndVipInfo;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public class b {
    private static b b;
    public static ChangeQuickRedirect changeQuickRedirect;
    private String a;
    private LoginResult c;
    private long d;
    private String e;
    private UserLevelAndVipInfo f;
    private MilinkAccountProps g;

    private b() {
    }

    public static b b() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1604, new Class[0], b.class);
        if (patchProxyResultProxy.isSupported) {
            return (b) patchProxyResultProxy.result;
        }
        if (b == null) {
            synchronized (b.class) {
                if (b == null) {
                    b = new b();
                }
            }
        }
        return b;
    }

    public String a() {
        return this.e;
    }

    public void a(long j) {
        this.d = j;
    }

    public void a(MilinkAccountProps milinkAccountProps) {
        this.g = milinkAccountProps;
    }

    public void a(LoginResult loginResult) {
        this.c = loginResult;
    }

    public synchronized void a(UserLevelAndVipInfo userLevelAndVipInfo) {
        this.f = userLevelAndVipInfo;
    }

    public void a(String str) {
        this.e = str;
    }

    public void b(String str) {
        this.a = str;
    }

    public void c() {
        this.c = null;
    }

    public LoginResult d() {
        return this.c;
    }

    public String e() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1605, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        LoginResult loginResult = this.c;
        if (loginResult == null) {
            return null;
        }
        return loginResult.getHeadUrl();
    }

    public String f() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1606, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        LoginResult loginResult = this.c;
        if (loginResult == null) {
            return null;
        }
        return loginResult.getUserName();
    }

    public String g() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1607, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        LoginResult loginResult = this.c;
        if (loginResult == null) {
            return null;
        }
        return loginResult.getSession();
    }

    public long h() {
        return this.d;
    }

    public String i() {
        return this.a;
    }

    public boolean j() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1608, new Class[0], Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : !"N".equalsIgnoreCase(this.a);
    }

    public MilinkAccountProps k() {
        return this.g;
    }

    public synchronized UserLevelAndVipInfo l() {
        return this.f;
    }
}
