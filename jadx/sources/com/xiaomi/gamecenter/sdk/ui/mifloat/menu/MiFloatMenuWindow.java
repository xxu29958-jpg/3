package com.xiaomi.gamecenter.sdk.ui.mifloat.menu;

import android.content.Context;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ImageView;
import android.widget.ListAdapter;
import android.widget.RelativeLayout;
import android.widget.Space;
import android.widget.TextView;
import com.xiaomi.gamecenter.sdk.SDKAccountUtil;
import com.xiaomi.gamecenter.sdk.account.MilinkAccountProps;
import com.xiaomi.gamecenter.sdk.entry.Image;
import com.xiaomi.gamecenter.sdk.entry.MemInfo;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.entry.UserLevelAndVipInfo;
import com.xiaomi.gamecenter.sdk.entry.VipInfo;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.milink.MilinkAccount;
import com.xiaomi.gamecenter.sdk.protocol.ProDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.ui.mifloat.report.MiFloatDataReport;
import com.xiaomi.gamecenter.sdk.ui.mifloat.utils.b;
import com.xiaomi.gamecenter.sdk.ui.notice.imageload.ImageLoader;
import com.xiaomi.gamecenter.sdk.ui.widget.gridview.FloatMenuGridView;
import com.xiaomi.gamecenter.sdk.ui.widget.gridview.MiFloatMenuGridAdapter;
import com.xiaomi.gamecenter.sdk.utils.AccountType;
import com.xiaomi.gamecenter.sdk.utils.PackgeInfoHelper;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;
import com.xiaomi.gamecenter.sdk.utils.imgLoader.ImgTransformation;
import com.xiaomi.gamecenter.sdk.utils.imgLoader.c;
import com.xiaomi.gamecenter.sdk.utils.j;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class MiFloatMenuWindow extends RelativeLayout implements View.OnClickListener {
    private static final String a = Logger.DEF_TAG + ".MiFloatMenuWindow";
    public static ChangeQuickRedirect changeQuickRedirect;
    private ImageView b;
    private TextView c;
    private ImageView d;
    private TextView e;
    private View f;
    private FloatMenuGridView g;
    private MiFloatMenuGridAdapter h;
    private MiAppEntry i;
    private int j;
    private j k;
    private ImageView l;
    private ImageView m;
    private Space n;

    public MiFloatMenuWindow(Context context, AttributeSet attributeSet) throws Throwable {
        super(context, attributeSet);
        h();
    }

    public MiFloatMenuWindow(Context context, MiAppEntry miAppEntry) throws Throwable {
        super(context);
        this.i = miAppEntry;
        h();
    }

    static /* synthetic */ void a(MiFloatMenuWindow miFloatMenuWindow, String str) {
        if (PatchProxy.proxy(new Object[]{miFloatMenuWindow, str}, null, changeQuickRedirect, true, 1550, new Class[]{MiFloatMenuWindow.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        miFloatMenuWindow.a(str);
    }

    private void a(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 1549, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        ImageLoader.loadImage(getContext(), this.m, Image.get(str), ResourceUtils.c(getContext(), "vip_default_icon"), getResources().getDimensionPixelOffset(ResourceUtils.g(getContext(), "view_dimen_118")), getResources().getDimensionPixelOffset(ResourceUtils.g(getContext(), "view_dimen_38")), (ImgTransformation) null);
    }

    private void h() throws Throwable {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1534, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        this.k = j.c();
        LayoutInflater.from(getContext()).inflate(ResourceUtils.f(getContext(), "mio_mifloat_menu_layout"), this);
        this.b = (ImageView) findViewById(ResourceUtils.d(getContext(), "mifloat_menu_userav"));
        this.c = (TextView) findViewById(ResourceUtils.d(getContext(), "mifloat_menu_username"));
        this.n = (Space) findViewById(ResourceUtils.d(getContext(), "mifloat_name_top_margin"));
        this.d = (ImageView) findViewById(ResourceUtils.d(getContext(), "mifloat_menu_redpoint"));
        this.l = (ImageView) findViewById(ResourceUtils.d(getContext(), "mifloat_menu_member"));
        this.m = (ImageView) findViewById(ResourceUtils.d(getContext(), "mifloat_menu_vip"));
        this.e = (TextView) findViewById(ResourceUtils.d(getContext(), "mifloat_menu_vip_tips"));
        this.f = findViewById(ResourceUtils.d(getContext(), "mifloat_menu_title_parent"));
        this.g = (FloatMenuGridView) findViewById(ResourceUtils.d(getContext(), "mifloat_menu_gridview"));
        MiFloatMenuGridAdapter miFloatMenuGridAdapter = new MiFloatMenuGridAdapter(getContext(), this.i);
        this.h = miFloatMenuGridAdapter;
        this.g.setAdapter((ListAdapter) miFloatMenuGridAdapter);
        this.f.setOnClickListener(this);
        this.g.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuWindow.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
                if (!PatchProxy.proxy(new Object[]{adapterView, view, new Integer(i), new Long(j)}, this, changeQuickRedirect, false, 1551, new Class[]{AdapterView.class, View.class, Integer.TYPE, Long.TYPE}, Void.TYPE).isSupported && (view instanceof com.xiaomi.gamecenter.sdk.ui.widget.gridview.a)) {
                    ((com.xiaomi.gamecenter.sdk.ui.widget.gridview.a) view).a(view, i);
                }
            }
        });
        i();
    }

    private void i() throws Throwable {
        MilinkAccountProps milinkAccountPropsK;
        MilinkAccount milinkAccountA;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1535, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        String strE = b.b().e();
        String strF = b.b().f();
        if (this.i != null) {
            if (b.b().d() == null && (milinkAccountA = MilinkAccount.a(this.i.getAppId())) != null) {
                if (!TextUtils.isEmpty(milinkAccountA.g())) {
                    strF = milinkAccountA.g();
                }
                if (!TextUtils.isEmpty(milinkAccountA.h())) {
                    strE = milinkAccountA.h();
                }
            }
            if (TextUtils.isEmpty(strF)) {
                MilinkAccountProps milinkAccountPropsK2 = b.b().k();
                if (milinkAccountPropsK2 != null) {
                    strF = milinkAccountPropsK2.o() + "";
                } else {
                    strF = ResourceUtils.a(getContext(), "mifloat_default_nick_name");
                }
            }
            if (TextUtils.isEmpty(strE) && (milinkAccountPropsK = b.b().k()) != null) {
                strE = milinkAccountPropsK.g();
            }
            if (!TextUtils.isEmpty(strF)) {
                this.c.setText(strF);
            }
            if (!TextUtils.isEmpty(strE)) {
                ResourceUtils.g(getContext(), "view_dimen_96");
                int iC = ResourceUtils.c(getContext(), "game_icon");
                this.b.setImageResource(iC);
                (AccountType.AccountType_QQ == PackgeInfoHelper.a().e(this.i.getAppId()) ? c.a().a(getContext(), Image.get(strE)).a(this.b).a(iC).a() : c.a().a(getContext(), Image.get(strE)).a(this.b).a(iC)).b();
            }
            j jVar = this.k;
            if (jVar != null) {
                this.e.setVisibility(jVar.a(ProDefine.D, true) ? 0 : 8);
            }
        }
        String str = a;
        Logger.e(str, "headImgUrl " + strE);
        Logger.e(str, "nickName " + strF);
    }

    private void j() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1545, new Class[0], Void.TYPE).isSupported || this.i == null) {
            return;
        }
        if (com.xiaomi.gamecenter.sdk.ui.mifloat.utils.a.a(getContext(), "miservicesdk://mifloat_userinfo", "更多")) {
            j jVar = this.k;
            if (jVar != null) {
                jVar.b(ProDefine.D, false);
                this.k.a();
            }
            this.e.setVisibility(8);
        }
        MiFloatDataReport.c();
    }

    private void k() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1548, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        if (this.m.getVisibility() == 8 || this.l.getVisibility() == 8) {
            this.n.setVisibility(0);
        } else {
            this.n.setVisibility(8);
        }
    }

    private void setGiftRedPackPoint(boolean z) {
        MiFloatMenuGridAdapter miFloatMenuGridAdapter;
        List<MiFloatMenuItemInfo> listA;
        if (PatchProxy.proxy(new Object[]{new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 1543, new Class[]{Boolean.TYPE}, Void.TYPE).isSupported || (miFloatMenuGridAdapter = this.h) == null || (listA = miFloatMenuGridAdapter.a()) == null || listA.size() == 0) {
            return;
        }
        for (int i = 0; i < listA.size(); i++) {
            MiFloatMenuItemInfo miFloatMenuItemInfo = listA.get(i);
            if (miFloatMenuItemInfo != null && miFloatMenuItemInfo.d() == 2) {
                miFloatMenuItemInfo.a(z);
                this.h.notifyDataSetChanged();
                return;
            }
        }
    }

    private void setGiftRedPoint(boolean z) {
        MiFloatMenuGridAdapter miFloatMenuGridAdapter;
        List<MiFloatMenuItemInfo> listA;
        if (PatchProxy.proxy(new Object[]{new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 1540, new Class[]{Boolean.TYPE}, Void.TYPE).isSupported || (miFloatMenuGridAdapter = this.h) == null || (listA = miFloatMenuGridAdapter.a()) == null || listA.size() == 0) {
            return;
        }
        for (int i = 0; i < listA.size(); i++) {
            MiFloatMenuItemInfo miFloatMenuItemInfo = listA.get(i);
            if (miFloatMenuItemInfo != null && miFloatMenuItemInfo.d() == 3) {
                miFloatMenuItemInfo.a(z);
                this.h.notifyDataSetChanged();
                return;
            }
        }
    }

    public void a() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1536, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        this.d.setVisibility(0);
    }

    public void a(MiFloatMenuInfo miFloatMenuInfo) {
        List<MiFloatMenuItemInfo> listA;
        if (PatchProxy.proxy(new Object[]{miFloatMenuInfo}, this, changeQuickRedirect, false, 1544, new Class[]{MiFloatMenuInfo.class}, Void.TYPE).isSupported || miFloatMenuInfo == null || (listA = miFloatMenuInfo.a()) == null || listA.size() == 0) {
            return;
        }
        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.g.getLayoutParams();
        if (listA.size() == 4) {
            layoutParams.leftMargin = getResources().getDimensionPixelOffset(ResourceUtils.g(getContext(), "view_dimen_10"));
            layoutParams.rightMargin = getResources().getDimensionPixelOffset(ResourceUtils.g(getContext(), "view_dimen_10"));
            this.g.setNumColumns(4);
        } else {
            layoutParams.leftMargin = getResources().getDimensionPixelOffset(ResourceUtils.g(getContext(), "view_dimen_40"));
            layoutParams.rightMargin = getResources().getDimensionPixelOffset(ResourceUtils.g(getContext(), "view_dimen_40"));
            int dimensionPixelOffset = getResources().getDimensionPixelOffset(ResourceUtils.g(getContext(), "view_dimen_50"));
            this.g.setNumColumns(3);
            this.g.setVerticalSpacing(dimensionPixelOffset);
            this.g.setHorizontalSpacing(20);
        }
        this.h.d();
        this.h.a(listA.toArray());
        g();
    }

    public void b() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1537, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        this.d.setVisibility(8);
    }

    public void c() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1538, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        setGiftRedPoint(true);
    }

    public void d() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1539, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        setGiftRedPoint(false);
    }

    public void e() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1541, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        setGiftRedPackPoint(true);
    }

    public void f() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1542, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        setGiftRedPackPoint(false);
    }

    public void g() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1547, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        Logger.e("showVipAndMemberIcon");
        UserLevelAndVipInfo userLevelAndVipInfoL = b.b().l();
        if (this.m == null || this.l == null) {
            Logger.e("view is null , return");
            return;
        }
        if (userLevelAndVipInfoL == null || userLevelAndVipInfoL.getId() != SDKAccountUtil.d()) {
            Logger.e("no vip info cached or user changed");
            this.m.setVisibility(8);
            this.l.setVisibility(8);
            this.n.setVisibility(8);
            return;
        }
        VipInfo vipLevelInfo = userLevelAndVipInfoL.getVipLevelInfo();
        if (vipLevelInfo == null || vipLevelInfo.getLevel() <= 0) {
            this.m.setVisibility(8);
        } else {
            final String levelNickIcon = vipLevelInfo.getLevelNickIcon();
            post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.ui.mifloat.menu.MiFloatMenuWindow.2
                public static ChangeQuickRedirect changeQuickRedirect;

                @Override // java.lang.Runnable
                public void run() {
                    if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1552, new Class[0], Void.TYPE).isSupported) {
                        return;
                    }
                    MiFloatMenuWindow.a(MiFloatMenuWindow.this, levelNickIcon);
                }
            });
            this.m.setVisibility(0);
        }
        MemInfo memInfo = userLevelAndVipInfoL.getMemInfo();
        if (memInfo != null) {
            int iC = ResourceUtils.c(getContext(), "mio_game_member");
            int validateStatus = memInfo.getValidateStatus();
            if (validateStatus != 1) {
                if (validateStatus != 2) {
                    this.l.setVisibility(8);
                    k();
                    return;
                }
                iC = ResourceUtils.c(getContext(), "mio_game_vip_lost_icon");
            }
            this.l.setImageResource(iC);
            this.l.setVisibility(0);
        } else {
            this.l.setVisibility(8);
        }
        k();
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (!PatchProxy.proxy(new Object[]{view}, this, changeQuickRedirect, false, 1546, new Class[]{View.class}, Void.TYPE).isSupported && view.getId() == ResourceUtils.d(getContext(), "mifloat_menu_title_parent")) {
            j();
        }
    }

    public void setMiAppEntry(MiAppEntry miAppEntry) {
        this.i = miAppEntry;
    }
}
