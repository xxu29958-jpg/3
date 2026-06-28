package com.xiaomi.gamecenter.sdk.protocol;

import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.MiCommplatform;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.utils.AESEncryption;
import com.xiaomi.gamecenter.sdk.utils.AccountType;
import com.xiaomi.gamecenter.sdk.utils.PackgeInfoHelper;
import com.xiaomi.gamecenter.sdk.utils.g;
import java.io.File;
import java.io.FileOutputStream;
import java.io.RandomAccessFile;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public final class ServiceToken {
    public static ChangeQuickRedirect changeQuickRedirect;
    private static ServiceToken i;
    private static AccountType j;
    String a;
    String b;
    String c;
    String d;
    String e;
    String f;
    long g;
    long h;

    public static ServiceToken a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1056, new Class[0], ServiceToken.class);
        return patchProxyResultProxy.isSupported ? (ServiceToken) patchProxyResultProxy.result : a(PackgeInfoHelper.a().e(MiCommplatform.appInfo.getAppId()));
    }

    public static ServiceToken a(AccountType accountType) throws Throwable {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{accountType}, null, changeQuickRedirect, true, 1057, new Class[]{AccountType.class}, ServiceToken.class);
        if (patchProxyResultProxy.isSupported) {
            return (ServiceToken) patchProxyResultProxy.result;
        }
        AccountType accountType2 = j;
        if (accountType2 != null && i != null && accountType2.ordinal() == accountType.ordinal()) {
            return i;
        }
        File fileD = d(accountType);
        if (fileD == null || !fileD.exists()) {
            i = null;
            j = null;
        } else {
            c(accountType);
        }
        return i;
    }

    public static ServiceToken a(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1055, new Class[]{String.class}, ServiceToken.class);
        if (patchProxyResultProxy.isSupported) {
            return (ServiceToken) patchProxyResultProxy.result;
        }
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        return a(PackgeInfoHelper.a().e(str));
    }

    public static ServiceToken a(String str, long j2, AccountType accountType) throws Throwable {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, new Long(j2), accountType}, null, changeQuickRedirect, true, 1058, new Class[]{String.class, Long.TYPE, AccountType.class}, ServiceToken.class);
        if (patchProxyResultProxy.isSupported) {
            return (ServiceToken) patchProxyResultProxy.result;
        }
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        try {
            ServiceToken serviceToken = new ServiceToken();
            try {
                JSONObject jSONObject = new JSONObject(str);
                serviceToken.a = jSONObject.optString(ProDefine.b);
                serviceToken.b = jSONObject.optString(ProDefine.c);
                serviceToken.c = jSONObject.optString(ProDefine.d);
                serviceToken.f = jSONObject.optString(ProDefine.k);
                serviceToken.e = jSONObject.optString(ProDefine.e);
                serviceToken.d = jSONObject.has(ProDefine.j) ? jSONObject.optString(ProDefine.j) : "";
                serviceToken.g = jSONObject.optLong(ProDefine.f);
                serviceToken.h = j2;
                i = serviceToken;
                j = accountType;
                b(str, j2, accountType);
                return serviceToken;
            } catch (Exception unused) {
                return serviceToken;
            }
        } catch (Exception unused2) {
            return null;
        }
    }

    public static void b(AccountType accountType) {
        if (PatchProxy.proxy(new Object[]{accountType}, null, changeQuickRedirect, true, 1059, new Class[]{AccountType.class}, Void.TYPE).isSupported) {
            return;
        }
        File fileD = d(accountType);
        if (fileD != null && fileD.exists()) {
            fileD.delete();
        }
        i = null;
        j = null;
    }

    public static void b(String str) {
        if (PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1060, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        b(PackgeInfoHelper.a().e(str));
    }

    private static void b(String str, long j2, AccountType accountType) throws Throwable {
        File fileD;
        Throwable th;
        if (PatchProxy.proxy(new Object[]{str, new Long(j2), accountType}, null, changeQuickRedirect, true, 1061, new Class[]{String.class, Long.TYPE, AccountType.class}, Void.TYPE).isSupported || (fileD = d(accountType)) == null) {
            return;
        }
        FileOutputStream fileOutputStream = null;
        try {
            try {
                byte[] bArrA = AESEncryption.a((g.a() + ProDefine.o + str + ProDefine.o + j2 + ProDefine.o).getBytes(), ProDefine.p.getBytes());
                FileOutputStream fileOutputStream2 = new FileOutputStream(fileD);
                try {
                    fileOutputStream2.write(bArrA);
                    fileOutputStream2.close();
                } catch (Exception unused) {
                    fileOutputStream = fileOutputStream2;
                    fileOutputStream.close();
                } catch (Throwable th2) {
                    th = th2;
                    fileOutputStream = fileOutputStream2;
                    try {
                        fileOutputStream.close();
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

    public static void c(AccountType accountType) throws Throwable {
        File fileD;
        Throwable th;
        if (PatchProxy.proxy(new Object[]{accountType}, null, changeQuickRedirect, true, 1063, new Class[]{AccountType.class}, Void.TYPE).isSupported || (fileD = d(accountType)) == null || !fileD.exists()) {
            return;
        }
        String str = ProDefine.o;
        RandomAccessFile randomAccessFile = null;
        try {
            try {
                RandomAccessFile randomAccessFile2 = new RandomAccessFile(fileD, "r");
                try {
                    byte[] bArr = new byte[(int) randomAccessFile2.length()];
                    randomAccessFile2.read(bArr);
                    String[] strArrSplit = new String(AESEncryption.b(bArr, ProDefine.p.getBytes())).split(str);
                    if (!strArrSplit[0].equals(g.a())) {
                        try {
                            randomAccessFile2.close();
                        } catch (Exception unused) {
                        }
                    } else {
                        if (strArrSplit.length > 2) {
                            a(strArrSplit[1], Long.parseLong(strArrSplit[2]), accountType);
                        } else {
                            b(accountType);
                        }
                        randomAccessFile2.close();
                    }
                } catch (Exception unused2) {
                    randomAccessFile = randomAccessFile2;
                    randomAccessFile.close();
                } catch (Throwable th2) {
                    th = th2;
                    randomAccessFile = randomAccessFile2;
                    try {
                        randomAccessFile.close();
                        throw th;
                    } catch (Exception unused3) {
                        throw th;
                    }
                }
            } catch (Exception unused4) {
            }
        } catch (Exception unused5) {
        } catch (Throwable th3) {
            th = th3;
        }
    }

    private static File d(AccountType accountType) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{accountType}, null, changeQuickRedirect, true, 1062, new Class[]{AccountType.class}, File.class);
        if (patchProxyResultProxy.isSupported) {
            return (File) patchProxyResultProxy.result;
        }
        return new File(MiCommplatform.getApplicationContext().getFilesDir(), ProDefine.n + "type_" + accountType.ordinal());
    }

    public String b() {
        return this.a;
    }

    public String c() {
        return this.b;
    }

    public String d() {
        return this.c;
    }

    public String e() {
        return this.f;
    }

    public String f() {
        return this.d;
    }

    public String g() {
        return this.e;
    }

    public Long h() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1064, new Class[0], Long.class);
        return patchProxyResultProxy.isSupported ? (Long) patchProxyResultProxy.result : Long.valueOf(this.h);
    }
}
