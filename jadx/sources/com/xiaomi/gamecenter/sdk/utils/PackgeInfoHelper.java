package com.xiaomi.gamecenter.sdk.utils;

import android.content.Context;
import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes3.dex */
public final class PackgeInfoHelper {
    private static PackgeInfoHelper a = null;
    private static ArrayList<ClientPkgInfo> c = new ArrayList<>();
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static final String d = "pkginfo";
    private Context b;

    public class ClientPkgInfo {
        public static ChangeQuickRedirect changeQuickRedirect;
        String a;
        String b;
        String c;
        boolean d;
        int e = AccountType.AccountType_NOACCOUNT.ordinal();

        public ClientPkgInfo() {
        }

        void a(DataInputStream dataInputStream) throws IOException {
            if (PatchProxy.proxy(new Object[]{dataInputStream}, this, changeQuickRedirect, false, 1928, new Class[]{DataInputStream.class}, Void.TYPE).isSupported) {
                return;
            }
            this.a = dataInputStream.readUTF();
            this.b = dataInputStream.readUTF();
            this.c = dataInputStream.readUTF();
            this.d = dataInputStream.readBoolean();
            this.e = dataInputStream.readInt();
        }

        void a(DataOutputStream dataOutputStream) throws IOException {
            if (PatchProxy.proxy(new Object[]{dataOutputStream}, this, changeQuickRedirect, false, 1927, new Class[]{DataOutputStream.class}, Void.TYPE).isSupported) {
                return;
            }
            dataOutputStream.writeUTF(this.a);
            if (this.b == null) {
                this.b = "";
            }
            dataOutputStream.writeUTF(this.b);
            if (this.c == null) {
                this.c = "";
            }
            dataOutputStream.writeUTF(this.c);
            dataOutputStream.writeBoolean(this.d);
            dataOutputStream.writeInt(this.e);
        }
    }

    private PackgeInfoHelper(Context context) {
        this.b = context;
        d();
    }

    public static PackgeInfoHelper a() {
        return a;
    }

    public static void a(Context context) {
        if (!PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1914, new Class[]{Context.class}, Void.TYPE).isSupported && a == null) {
            a = new PackgeInfoHelper(context);
        }
    }

    private void c() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1924, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(new File(this.b.getFilesDir(), d));
            DataOutputStream dataOutputStream = new DataOutputStream(fileOutputStream);
            dataOutputStream.writeInt(c.size());
            Iterator<ClientPkgInfo> it = c.iterator();
            while (it.hasNext()) {
                it.next().a(dataOutputStream);
            }
            dataOutputStream.close();
            fileOutputStream.close();
        } catch (Exception unused) {
        }
    }

    private void d() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1925, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        ArrayList<ClientPkgInfo> arrayList = new ArrayList<>();
        try {
            File file = new File(this.b.getFilesDir(), d);
            j jVarC = j.c();
            String strA = jVarC.a(SDefine.a);
            if (TextUtils.isEmpty(strA) || strA.equals("false")) {
                if (file.exists()) {
                    file.delete();
                }
                jVarC.b(SDefine.a, com.xiaomi.onetrack.util.a.i);
                jVarC.a();
            }
            FileInputStream fileInputStream = new FileInputStream(new File(this.b.getFilesDir(), d));
            DataInputStream dataInputStream = new DataInputStream(fileInputStream);
            int i = dataInputStream.readInt();
            for (int i2 = 0; i2 < i; i2++) {
                ClientPkgInfo clientPkgInfo = new ClientPkgInfo();
                clientPkgInfo.a(dataInputStream);
                arrayList.add(clientPkgInfo);
            }
            dataInputStream.close();
            fileInputStream.close();
            c = arrayList;
        } catch (Throwable unused) {
            c.clear();
        }
    }

    public String a(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1916, new Class[]{String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        for (ClientPkgInfo clientPkgInfo : c) {
            if (clientPkgInfo.b.equals(str)) {
                return clientPkgInfo.a;
            }
        }
        return null;
    }

    public void a(MiAppEntry miAppEntry) {
        if (PatchProxy.proxy(new Object[]{miAppEntry}, this, changeQuickRedirect, false, 1915, new Class[]{MiAppEntry.class}, Void.TYPE).isSupported || miAppEntry == null || c(miAppEntry.getNewAppId())) {
            return;
        }
        ClientPkgInfo clientPkgInfo = new ClientPkgInfo();
        clientPkgInfo.a = miAppEntry.getNewAppId();
        clientPkgInfo.b = miAppEntry.getPkgName();
        clientPkgInfo.c = miAppEntry.getPkgLabel();
        clientPkgInfo.d = false;
        c.add(clientPkgInfo);
        try {
            c();
        } catch (Exception unused) {
        }
    }

    public void a(String str, AccountType accountType) {
        ArrayList<ClientPkgInfo> arrayList;
        if (PatchProxy.proxy(new Object[]{str, accountType}, this, changeQuickRedirect, false, 1921, new Class[]{String.class, AccountType.class}, Void.TYPE).isSupported || (arrayList = c) == null || accountType == null) {
            return;
        }
        for (ClientPkgInfo clientPkgInfo : arrayList) {
            if (clientPkgInfo.a.equals(str)) {
                clientPkgInfo.e = accountType.ordinal();
                c();
                return;
            }
        }
    }

    public void a(String str, boolean z) {
        ArrayList<ClientPkgInfo> arrayList;
        if (PatchProxy.proxy(new Object[]{str, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 1920, new Class[]{String.class, Boolean.TYPE}, Void.TYPE).isSupported || (arrayList = c) == null) {
            return;
        }
        for (ClientPkgInfo clientPkgInfo : arrayList) {
            if (clientPkgInfo.a.equals(str)) {
                clientPkgInfo.d = z;
                c();
                return;
            }
        }
    }

    public String b(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1917, new Class[]{String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        for (ClientPkgInfo clientPkgInfo : c) {
            if (TextUtils.equals(clientPkgInfo.a, str)) {
                return clientPkgInfo.b;
            }
        }
        return null;
    }

    public void b() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1926, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        try {
            c.clear();
            new File(this.b.getFilesDir(), d).delete();
        } catch (Exception unused) {
        }
    }

    public boolean c(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1918, new Class[]{String.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        ArrayList<ClientPkgInfo> arrayList = c;
        if (arrayList != null) {
            Iterator<ClientPkgInfo> it = arrayList.iterator();
            while (it.hasNext()) {
                if (it.next().a.equals(str)) {
                    return true;
                }
            }
        }
        return false;
    }

    public boolean d(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1919, new Class[]{String.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        ArrayList<ClientPkgInfo> arrayList = c;
        if (arrayList != null) {
            for (ClientPkgInfo clientPkgInfo : arrayList) {
                if (clientPkgInfo.a.equals(str)) {
                    return clientPkgInfo.d;
                }
            }
        }
        return false;
    }

    public AccountType e(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1922, new Class[]{String.class}, AccountType.class);
        if (patchProxyResultProxy.isSupported) {
            return (AccountType) patchProxyResultProxy.result;
        }
        ArrayList<ClientPkgInfo> arrayList = c;
        if (arrayList != null) {
            for (ClientPkgInfo clientPkgInfo : arrayList) {
                if (clientPkgInfo.a.equals(str)) {
                    return AccountType.fromInt(clientPkgInfo.e);
                }
            }
        }
        return AccountType.AccountType_NOACCOUNT;
    }

    public boolean f(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1923, new Class[]{String.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        ArrayList<ClientPkgInfo> arrayList = c;
        if (arrayList != null) {
            Iterator<ClientPkgInfo> it = arrayList.iterator();
            while (it.hasNext()) {
                if (it.next().b.equals(str)) {
                    return true;
                }
            }
        }
        return false;
    }
}
