package com.xiaomi.gamecenter.sdk.milink;

import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.protocol.ProDefine;
import com.xiaomi.gamecenter.sdk.protocol.login.LoginThirdOauthResult;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.utils.AESEncryption;
import com.xiaomi.gamecenter.sdk.utils.AccountType;
import com.xiaomi.gamecenter.sdk.utils.PackgeInfoHelper;
import com.xiaomi.gamecenter.sdk.utils.RSASignature;
import java.io.File;
import java.io.RandomAccessFile;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public final class MilinkAccount {
    public static ChangeQuickRedirect changeQuickRedirect;
    private static MilinkAccount o;
    private int a;
    private long b;
    private String c;
    private String d;
    private String e;
    private String f;
    private String g;
    private int h;
    private int i;
    private boolean j;
    private boolean k;
    private boolean l;
    private boolean m;
    private String n;

    public static MilinkAccount a(AccountType accountType) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{accountType}, null, changeQuickRedirect, true, 972, new Class[]{AccountType.class}, MilinkAccount.class);
        if (patchProxyResultProxy.isSupported) {
            return (MilinkAccount) patchProxyResultProxy.result;
        }
        File fileC = c(accountType);
        if (fileC == null || !fileC.exists()) {
            o = null;
        } else {
            b(accountType);
        }
        return o;
    }

    public static MilinkAccount a(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 971, new Class[]{String.class}, MilinkAccount.class);
        if (patchProxyResultProxy.isSupported) {
            return (MilinkAccount) patchProxyResultProxy.result;
        }
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        return a(PackgeInfoHelper.a().e(str));
    }

    public static MilinkAccount a(String str, AccountType accountType) throws Throwable {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, accountType}, null, changeQuickRedirect, true, 974, new Class[]{String.class, AccountType.class}, MilinkAccount.class);
        if (patchProxyResultProxy.isSupported) {
            return (MilinkAccount) patchProxyResultProxy.result;
        }
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            MilinkAccount milinkAccount = new MilinkAccount();
            milinkAccount.a = jSONObject.optInt("retCode");
            milinkAccount.b = jSONObject.optInt("uuid");
            milinkAccount.c = jSONObject.optString("serviceToken");
            milinkAccount.d = jSONObject.optString("securityKey");
            milinkAccount.e = jSONObject.optString("passToken");
            milinkAccount.f = jSONObject.optString("nickname");
            milinkAccount.g = jSONObject.optString("headimgurl");
            milinkAccount.h = jSONObject.optInt("sex");
            milinkAccount.j = !TextUtils.isEmpty(milinkAccount.g);
            milinkAccount.k = !TextUtils.isEmpty(milinkAccount.f);
            o = milinkAccount;
            b(str, accountType);
            return milinkAccount;
        } catch (Exception unused) {
            return null;
        }
    }

    public static void a(LoginThirdOauthResult loginThirdOauthResult, AccountType accountType) throws Throwable {
        if (PatchProxy.proxy(new Object[]{loginThirdOauthResult, accountType}, null, changeQuickRedirect, true, 973, new Class[]{LoginThirdOauthResult.class, AccountType.class}, Void.TYPE).isSupported) {
            return;
        }
        MilinkAccount milinkAccount = new MilinkAccount();
        milinkAccount.a = loginThirdOauthResult.a();
        milinkAccount.b = loginThirdOauthResult.b();
        milinkAccount.c = loginThirdOauthResult.c();
        milinkAccount.d = loginThirdOauthResult.i();
        milinkAccount.e = loginThirdOauthResult.j();
        milinkAccount.f = loginThirdOauthResult.d();
        milinkAccount.g = loginThirdOauthResult.e();
        milinkAccount.h = loginThirdOauthResult.k();
        milinkAccount.j = !TextUtils.isEmpty(loginThirdOauthResult.e());
        milinkAccount.k = !TextUtils.isEmpty(loginThirdOauthResult.d());
        o = milinkAccount;
        b(milinkAccount.a(), accountType);
    }

    public static void b(AccountType accountType) throws Throwable {
        Throwable th;
        if (PatchProxy.proxy(new Object[]{accountType}, null, changeQuickRedirect, true, 977, new Class[]{AccountType.class}, Void.TYPE).isSupported) {
            return;
        }
        File fileC = c(accountType);
        if (!fileC.exists()) {
            return;
        }
        RandomAccessFile randomAccessFile = null;
        try {
            try {
                RandomAccessFile randomAccessFile2 = new RandomAccessFile(fileC, "r");
                try {
                    byte[] bArr = new byte[(int) randomAccessFile2.length()];
                    randomAccessFile2.read(bArr);
                    a(new String(AESEncryption.b(bArr, ProDefine.p.getBytes()), RSASignature.c), accountType);
                    randomAccessFile2.close();
                } catch (Exception unused) {
                    randomAccessFile = randomAccessFile2;
                    randomAccessFile.close();
                } catch (Throwable th2) {
                    th = th2;
                    randomAccessFile = randomAccessFile2;
                    try {
                        randomAccessFile.close();
                        throw th;
                    } catch (Exception unused2) {
                        throw th;
                    }
                }
            } catch (Exception unused3) {
            }
        } catch (Exception unused4) {
        } catch (Throwable th3) {
            th = th3;
        }
    }

    private static void b(String str, AccountType accountType) throws Throwable {
        File fileC;
        Throwable th;
        if (PatchProxy.proxy(new Object[]{str, accountType}, null, changeQuickRedirect, true, 975, new Class[]{String.class, AccountType.class}, Void.TYPE).isSupported || (fileC = c(accountType)) == null) {
            return;
        }
        RandomAccessFile randomAccessFile = null;
        try {
            try {
                byte[] bArrA = AESEncryption.a(str.getBytes(RSASignature.c), ProDefine.p.getBytes());
                RandomAccessFile randomAccessFile2 = new RandomAccessFile(fileC, "rw");
                try {
                    randomAccessFile2.write(bArrA);
                    randomAccessFile2.close();
                } catch (Exception unused) {
                    randomAccessFile = randomAccessFile2;
                    randomAccessFile.close();
                } catch (Throwable th2) {
                    th = th2;
                    randomAccessFile = randomAccessFile2;
                    try {
                        randomAccessFile.close();
                        throw th;
                    } catch (Exception unused2) {
                        throw th;
                    }
                }
            } catch (Exception unused3) {
            }
        } catch (Exception unused4) {
        } catch (Throwable th3) {
            th = th3;
        }
    }

    private static File c(AccountType accountType) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{accountType}, null, changeQuickRedirect, true, 976, new Class[]{AccountType.class}, File.class);
        if (patchProxyResultProxy.isSupported) {
            return (File) patchProxyResultProxy.result;
        }
        return new File(MiCommplatform.getApplicationContext().getFilesDir(), ProDefine.n + "milink_" + accountType.ordinal());
    }

    public String a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 970, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("retCode", this.a);
            jSONObject.put("uuid", this.b);
            jSONObject.put("serviceToken", this.c);
            jSONObject.put("securityKey", this.d);
            jSONObject.put("passToken", this.e);
            jSONObject.put("nickname", this.f);
            jSONObject.put("headimgurl", this.g);
            jSONObject.put("sex", this.h);
            jSONObject.put("loginStatus", this.i);
            jSONObject.put("hasInnerAvatar", this.j);
            jSONObject.put("hasInnerNickname", this.k);
            jSONObject.put("hasInnerSex", this.l);
            jSONObject.put("isSetGuide", this.m);
        } catch (JSONException unused) {
        }
        return jSONObject.toString();
    }

    public int b() {
        return this.a;
    }

    public long c() {
        return this.b;
    }

    public String d() {
        return this.c;
    }

    public String e() {
        return this.d;
    }

    public String f() {
        return this.e;
    }

    public String g() {
        return this.f;
    }

    public String h() {
        return this.g;
    }

    public int i() {
        return this.h;
    }

    public int j() {
        return this.i;
    }

    public boolean k() {
        return this.j;
    }

    public boolean l() {
        return this.k;
    }

    public boolean m() {
        return this.l;
    }

    public boolean n() {
        return this.m;
    }

    public String o() {
        return this.n;
    }
}
