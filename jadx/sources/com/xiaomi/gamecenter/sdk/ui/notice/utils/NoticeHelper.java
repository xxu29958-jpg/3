package com.xiaomi.gamecenter.sdk.ui.notice.utils;

import android.content.Context;
import android.text.TextUtils;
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
public class NoticeHelper {
    public static NoticeHelper a = null;
    private static final String b = "NoticeHelper";
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static ArrayList<NoticeTaskInfo> d = new ArrayList<>();
    private static final String e = "noticetaskfile";
    private Context c;

    public class NoticeTaskInfo {
        public static ChangeQuickRedirect changeQuickRedirect;
        String a;
        String b;
        boolean c;

        public NoticeTaskInfo() {
        }

        void a(DataInputStream dataInputStream) throws IOException {
            if (PatchProxy.proxy(new Object[]{dataInputStream}, this, changeQuickRedirect, false, 1684, new Class[]{DataInputStream.class}, Void.TYPE).isSupported) {
                return;
            }
            this.a = dataInputStream.readUTF();
            this.b = dataInputStream.readUTF();
            this.c = dataInputStream.readBoolean();
        }

        void a(DataOutputStream dataOutputStream) throws IOException {
            if (PatchProxy.proxy(new Object[]{dataOutputStream}, this, changeQuickRedirect, false, 1683, new Class[]{DataOutputStream.class}, Void.TYPE).isSupported) {
                return;
            }
            dataOutputStream.writeUTF(this.a);
            dataOutputStream.writeUTF(this.b);
            dataOutputStream.writeBoolean(this.c);
        }
    }

    private NoticeHelper(Context context) {
        this.c = context;
        b();
    }

    public static NoticeHelper a() {
        return a;
    }

    public static void a(Context context) {
        if (!PatchProxy.proxy(new Object[]{context}, null, changeQuickRedirect, true, 1678, new Class[]{Context.class}, Void.TYPE).isSupported && a == null) {
            a = new NoticeHelper(context);
        }
    }

    private void b() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1681, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        ArrayList<NoticeTaskInfo> arrayList = new ArrayList<>();
        try {
            FileInputStream fileInputStream = new FileInputStream(new File(this.c.getFilesDir(), e));
            DataInputStream dataInputStream = new DataInputStream(fileInputStream);
            int i = dataInputStream.readInt();
            for (int i2 = 0; i2 < i; i2++) {
                NoticeTaskInfo noticeTaskInfo = new NoticeTaskInfo();
                noticeTaskInfo.a(dataInputStream);
                arrayList.add(noticeTaskInfo);
            }
            dataInputStream.close();
            fileInputStream.close();
            d = arrayList;
        } catch (Exception unused) {
            d.clear();
        }
    }

    private void c() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1682, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(new File(this.c.getFilesDir(), e));
            DataOutputStream dataOutputStream = new DataOutputStream(fileOutputStream);
            dataOutputStream.writeInt(d.size());
            Iterator<NoticeTaskInfo> it = d.iterator();
            while (it.hasNext()) {
                it.next().a(dataOutputStream);
            }
            dataOutputStream.close();
            fileOutputStream.close();
        } catch (Exception unused) {
        }
    }

    public void a(String str, String str2, boolean z) {
        if (PatchProxy.proxy(new Object[]{str, str2, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 1679, new Class[]{String.class, String.class, Boolean.TYPE}, Void.TYPE).isSupported || TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            return;
        }
        for (NoticeTaskInfo noticeTaskInfo : d) {
            if (noticeTaskInfo.a.equals(str) && noticeTaskInfo.b.equals(str2)) {
                noticeTaskInfo.c = z;
                c();
                return;
            }
        }
        NoticeTaskInfo noticeTaskInfo2 = new NoticeTaskInfo();
        noticeTaskInfo2.a = str;
        noticeTaskInfo2.b = str2;
        noticeTaskInfo2.c = z;
        d.add(noticeTaskInfo2);
        try {
            c();
        } catch (Exception unused) {
        }
    }

    public boolean a(String str, String str2) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2}, this, changeQuickRedirect, false, 1680, new Class[]{String.class, String.class}, Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (d.size() > 0) {
            for (NoticeTaskInfo noticeTaskInfo : d) {
                if (noticeTaskInfo.a.equals(str) && noticeTaskInfo.b.equals(str2)) {
                    return noticeTaskInfo.c;
                }
            }
        }
        return true;
    }
}
