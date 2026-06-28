package com.xiaomi.gamecenter.sdk.ui.widget.gridview;

import android.content.Context;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuIconItem;
import com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class MiFloatMenuGridAdapter extends BaseAdapter {
    public static ChangeQuickRedirect changeQuickRedirect;
    protected List<MiFloatMenuItemInfo> a;
    protected String c;
    protected String d;
    protected boolean e;
    public MiAppEntry g;
    private Context h;
    private int i;
    protected Object f = new Object();
    protected boolean b = false;

    public static class a {
        public static ChangeQuickRedirect changeQuickRedirect;
        private SparseArray<View> a = new SparseArray<>();
        private View b;
        private int c;
        private Context d;
        private MiFloatMenuItemInfo e;

        private a(Context context, ViewGroup viewGroup, int i, MiAppEntry miAppEntry, MiFloatMenuItemInfo miFloatMenuItemInfo) {
            this.d = context;
            this.e = miFloatMenuItemInfo;
            MiFloatMenuIconItem miFloatMenuIconItem = (MiFloatMenuIconItem) LayoutInflater.from(context).inflate(i, viewGroup, false);
            miFloatMenuIconItem.setAppEntry(miAppEntry);
            miFloatMenuIconItem.setTag(this);
            this.b = miFloatMenuIconItem;
        }

        public static a a(Context context, View view, ViewGroup viewGroup, int i, int i2, MiAppEntry miAppEntry, MiFloatMenuItemInfo miFloatMenuItemInfo) {
            a aVar;
            Object[] objArr = {context, view, viewGroup, new Integer(i), new Integer(i2), miAppEntry, miFloatMenuItemInfo};
            ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
            Class cls = Integer.TYPE;
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, null, changeQuickRedirect2, true, 1730, new Class[]{Context.class, View.class, ViewGroup.class, cls, cls, MiAppEntry.class, MiFloatMenuItemInfo.class}, a.class);
            if (patchProxyResultProxy.isSupported) {
                return (a) patchProxyResultProxy.result;
            }
            if (view == null) {
                aVar = new a(context, viewGroup, i, miAppEntry, miFloatMenuItemInfo);
            } else {
                aVar = (a) view.getTag();
                aVar.a(miFloatMenuItemInfo);
                aVar.b = view;
            }
            aVar.c = i2;
            return aVar;
        }

        public View a() {
            return this.b;
        }

        public void a(MiFloatMenuItemInfo miFloatMenuItemInfo) {
            this.e = miFloatMenuItemInfo;
        }

        public MiFloatMenuItemInfo b() {
            return this.e;
        }
    }

    public MiFloatMenuGridAdapter(Context context, MiAppEntry miAppEntry) {
        this.h = context;
        this.g = miAppEntry;
        this.i = ResourceUtils.f(context, "mio_mifloat_meun_icon_item");
    }

    public static boolean a(List<?> list) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{list}, null, changeQuickRedirect, true, 1723, new Class[]{List.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : list == null || list.size() <= 0;
    }

    public View a(View view, int i, MiFloatMenuItemInfo miFloatMenuItemInfo) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{view, new Integer(i), miFloatMenuItemInfo}, this, changeQuickRedirect, false, 1728, new Class[]{View.class, Integer.TYPE, MiFloatMenuItemInfo.class}, View.class);
        return patchProxyResultProxy.isSupported ? (View) patchProxyResultProxy.result : view instanceof MiFloatMenuIconItem ? ((MiFloatMenuIconItem) view).a(miFloatMenuItemInfo) : view;
    }

    public MiFloatMenuItemInfo a(int i) {
        List<MiFloatMenuItemInfo> list;
        Object obj;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 1726, new Class[]{Integer.TYPE}, MiFloatMenuItemInfo.class);
        if (patchProxyResultProxy.isSupported) {
            obj = patchProxyResultProxy.result;
        } else {
            if (i < 0 || !this.b || (list = this.a) == null || i >= list.size()) {
                return null;
            }
            obj = this.a.get(i);
        }
        return (MiFloatMenuItemInfo) obj;
    }

    public List<MiFloatMenuItemInfo> a() {
        return this.a;
    }

    public void a(String str) {
        this.c = str;
    }

    public void a(Object[] objArr) {
        if (PatchProxy.proxy(new Object[]{objArr}, this, changeQuickRedirect, false, 1722, new Class[]{Object[].class}, Void.TYPE).isSupported) {
            return;
        }
        a(objArr, false);
    }

    public boolean a(MiFloatMenuItemInfo miFloatMenuItemInfo, MiFloatMenuItemInfo miFloatMenuItemInfo2) {
        return false;
    }

    /* JADX WARN: Removed duplicated region for block: B:27:0x0083 A[Catch: all -> 0x00a7, TryCatch #0 {, blocks: (B:9:0x0032, B:11:0x003a, B:16:0x0054, B:18:0x005d, B:20:0x0065, B:21:0x006b, B:23:0x0071, B:29:0x0098, B:27:0x0083, B:28:0x0091, B:30:0x009b, B:31:0x00a5, B:12:0x0044, B:14:0x004a, B:15:0x004d), top: B:39:0x0032 }] */
    /* JADX WARN: Removed duplicated region for block: B:28:0x0091 A[Catch: all -> 0x00a7, TryCatch #0 {, blocks: (B:9:0x0032, B:11:0x003a, B:16:0x0054, B:18:0x005d, B:20:0x0065, B:21:0x006b, B:23:0x0071, B:29:0x0098, B:27:0x0083, B:28:0x0091, B:30:0x009b, B:31:0x00a5, B:12:0x0044, B:14:0x004a, B:15:0x004d), top: B:39:0x0032 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public java.lang.Object[] a(java.lang.Object[] r12, boolean r13) {
        /*
            r11 = this;
            java.lang.Byte r0 = new java.lang.Byte
            r0.<init>(r13)
            r1 = 2
            java.lang.Object[] r2 = new java.lang.Object[r1]
            r9 = 0
            r2[r9] = r12
            r10 = 1
            r2[r10] = r0
            com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect r4 = com.xiaomi.gamecenter.sdk.ui.widget.gridview.MiFloatMenuGridAdapter.changeQuickRedirect
            java.lang.Class[] r7 = new java.lang.Class[r1]
            java.lang.Class<java.lang.Object[]> r0 = java.lang.Object[].class
            r7[r9] = r0
            java.lang.Class r0 = java.lang.Boolean.TYPE
            r7[r10] = r0
            java.lang.Class<java.lang.Object[]> r8 = java.lang.Object[].class
            r5 = 0
            r6 = 1721(0x6b9, float:2.412E-42)
            r3 = r11
            com.xiaomi.gamecenter.sdk.robust.PatchProxyResult r0 = com.xiaomi.gamecenter.sdk.robust.PatchProxy.proxy(r2, r3, r4, r5, r6, r7, r8)
            boolean r1 = r0.isSupported
            if (r1 == 0) goto L2d
            java.lang.Object r12 = r0.result
            java.lang.Object[] r12 = (java.lang.Object[]) r12
            return r12
        L2d:
            if (r12 == 0) goto Lab
            java.lang.Object r1 = r3.f
            monitor-enter(r1)
            r3.b = r10     // Catch: java.lang.Throwable -> La7
            java.util.List<com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo> r0 = r3.a     // Catch: java.lang.Throwable -> La7
            r2 = 40
            if (r0 != 0) goto L44
            r3.e = r10     // Catch: java.lang.Throwable -> La7
            java.util.ArrayList r0 = new java.util.ArrayList     // Catch: java.lang.Throwable -> La7
            r0.<init>(r2)     // Catch: java.lang.Throwable -> La7
            r3.a = r0     // Catch: java.lang.Throwable -> La7
            goto L54
        L44:
            int r0 = r0.size()     // Catch: java.lang.Throwable -> La7
            if (r0 != 0) goto L4d
            r3.e = r10     // Catch: java.lang.Throwable -> La7
            goto L54
        L4d:
            r3.e = r9     // Catch: java.lang.Throwable -> La7
            java.util.List<com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo> r0 = r3.a     // Catch: java.lang.Throwable -> La7
            r0.size()     // Catch: java.lang.Throwable -> La7
        L54:
            java.util.ArrayList r0 = new java.util.ArrayList     // Catch: java.lang.Throwable -> La7
            r0.<init>(r2)     // Catch: java.lang.Throwable -> La7
            int r2 = r12.length     // Catch: java.lang.Throwable -> La7
            r4 = r9
        L5b:
            if (r4 >= r2) goto L9b
            r5 = r12[r4]     // Catch: java.lang.Throwable -> La7
            boolean r6 = r11.b()     // Catch: java.lang.Throwable -> La7
            if (r6 == 0) goto L81
            java.util.List<com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo> r6 = r3.a     // Catch: java.lang.Throwable -> La7
            java.util.Iterator r6 = r6.iterator()     // Catch: java.lang.Throwable -> La7
        L6b:
            boolean r7 = r6.hasNext()     // Catch: java.lang.Throwable -> La7
            if (r7 == 0) goto L81
            java.lang.Object r7 = r6.next()     // Catch: java.lang.Throwable -> La7
            com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo r7 = (com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo) r7     // Catch: java.lang.Throwable -> La7
            r8 = r5
            com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo r8 = (com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo) r8     // Catch: java.lang.Throwable -> La7
            boolean r7 = r11.a(r7, r8)     // Catch: java.lang.Throwable -> La7
            if (r7 == 0) goto L6b
            goto L98
        L81:
            if (r13 == 0) goto L91
            java.util.List<com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo> r6 = r3.a     // Catch: java.lang.Throwable -> La7
            r7 = r5
            com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo r7 = (com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo) r7     // Catch: java.lang.Throwable -> La7
            r6.add(r9, r7)     // Catch: java.lang.Throwable -> La7
            com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo r5 = (com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo) r5     // Catch: java.lang.Throwable -> La7
            r0.add(r5)     // Catch: java.lang.Throwable -> La7
            goto L98
        L91:
            java.util.List<com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo> r6 = r3.a     // Catch: java.lang.Throwable -> La7
            com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo r5 = (com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuItemInfo) r5     // Catch: java.lang.Throwable -> La7
            r6.add(r5)     // Catch: java.lang.Throwable -> La7
        L98:
            int r4 = r4 + 1
            goto L5b
        L9b:
            r11.c()     // Catch: java.lang.Throwable -> La7
            r11.notifyDataSetChanged()     // Catch: java.lang.Throwable -> La7
            java.lang.Object[] r12 = r0.toArray()     // Catch: java.lang.Throwable -> La7
            monitor-exit(r1)     // Catch: java.lang.Throwable -> La7
            return r12
        La7:
            r0 = move-exception
            r12 = r0
            monitor-exit(r1)     // Catch: java.lang.Throwable -> La7
            throw r12
        Lab:
            r3.b = r9
            r12 = 0
            return r12
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.ui.widget.gridview.MiFloatMenuGridAdapter.a(java.lang.Object[], boolean):java.lang.Object[]");
    }

    public void b(String str) {
        this.d = str;
    }

    public boolean b() {
        return false;
    }

    public void c() {
    }

    public void d() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1724, new Class[0], Void.TYPE).isSupported || a(this.a)) {
            return;
        }
        this.a.clear();
    }

    @Override // android.widget.Adapter
    public int getCount() {
        List<MiFloatMenuItemInfo> list;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1725, new Class[0], Integer.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Integer) patchProxyResultProxy.result).intValue();
        }
        if (!this.b || (list = this.a) == null) {
            return 0;
        }
        return list.size();
    }

    @Override // android.widget.Adapter
    public /* synthetic */ Object getItem(int i) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, this, changeQuickRedirect, false, 1729, new Class[]{Integer.TYPE}, Object.class);
        return patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : a(i);
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        if (!this.b || this.a == null) {
            return 0L;
        }
        return i;
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i), view, viewGroup}, this, changeQuickRedirect, false, 1727, new Class[]{Integer.TYPE, View.class, ViewGroup.class}, View.class);
        return patchProxyResultProxy.isSupported ? (View) patchProxyResultProxy.result : a(a.a(this.h, view, viewGroup, this.i, i, this.g, this.a.get(i)).b, i, a(i));
    }
}
