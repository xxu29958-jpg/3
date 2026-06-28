package com.bantuxiaomi.apiadapter.channel.check;

import android.content.Context;
import com.bantuxiaomi.User;
import com.bantuxiaomi.entity.GameRoleInfo;
import com.bantuxiaomi.entity.OrderInfo;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: Checker.java */
/* JADX INFO: loaded from: classes.dex */
public final class k {
    private List<String> a = new ArrayList();
    private List<String> b = new ArrayList();
    private List<String> c = new ArrayList();
    private List<String> d = new ArrayList();
    private i e;
    private f f;
    private GameRoleInfo g;
    private boolean h;
    private Context i;

    public k(Context context, f counter) {
        this.f = counter;
        this.i = context;
        this.e = new i(context, counter);
    }

    public final void a() {
        if (this.f.p() == 1) {
            this.e.a(this.a);
        }
    }

    public final void a(String orderID, OrderInfo orderInfo, GameRoleInfo roleInfo) {
        StringBuilder sb = new StringBuilder();
        sb.append("pay\r\n");
        if (this.f.s() == 1) {
            sb.append("( user: ").append(User.getInstance().getUserInfo().getUserName()).append("  uid: ").append(User.getInstance().getUserInfo().getUID()).append(" )\r\n");
        }
        sb.append("orderId: ").append(orderID).append("\r\n");
        sb.append("amount: ").append(orderInfo.getAmount()).append("\r\n");
        sb.append("count: ").append(orderInfo.getCount()).append("\r\n");
        sb.append("cpOrderId: ").append(orderInfo.getCpOrderID()).append("\r\n");
        sb.append("goodsId: ").append(orderInfo.getGoodsID()).append("\r\n");
        sb.append("goodsName: ").append(orderInfo.getGoodsName()).append("\r\n");
        sb.append("ServerID: ").append(roleInfo.getServerID()).append("\r\n");
        sb.append("ServerName: ").append(roleInfo.getServerName());
        this.d.add(sb.toString());
        this.b.clear();
        this.e.d(this.b);
        this.e.e(this.b);
        if (this.g != null) {
            i.a(this.b, this.g);
        }
        i.b(this.b, roleInfo);
    }

    public final void b() {
        if (this.f.n() == 1) {
            this.e.f(this.a);
        }
    }

    public final void c() {
        if (this.f.o() == 1) {
            this.e.c(this.a);
            this.e.b(this.a);
            i.a(this.a, "init");
        }
    }

    public final void a(GameRoleInfo roleInfo, boolean createRole) {
        StringBuilder sb = new StringBuilder();
        sb.append("setGameRoleInfo\r\n");
        if (this.f.q() == 1) {
            sb.append("( user: ").append(User.getInstance().getUserInfo().getUserName()).append("  uid: ").append(User.getInstance().getUserInfo().getUID()).append(" )\r\n");
        }
        if (createRole) {
            sb.append("创建角色\r\n");
        }
        sb.append("调用次数:").append(this.f.q()).append("\r\n");
        sb.append("createRole: ").append(createRole).append("\r\n");
        sb.append("createRoleTime: ").append(roleInfo.getRoleCreateTime()).append("\r\n");
        sb.append("ServerID: ").append(roleInfo.getServerID()).append("\r\n");
        sb.append("GameBalance: ").append(roleInfo.getGameBalance()).append("\r\n");
        sb.append("GameRoleID: ").append(roleInfo.getGameRoleID()).append("\r\n");
        sb.append("GameRoleLevel: ").append(roleInfo.getGameRoleLevel()).append("\r\n");
        sb.append("GameRoleName: ").append(roleInfo.getGameRoleName()).append("\r\n");
        sb.append("PartyName: ").append(roleInfo.getPartyName()).append("\r\n");
        sb.append("VipLevel: ").append(roleInfo.getVipLevel()).append("\r\n");
        sb.append("ServerID: ").append(roleInfo.getServerID()).append("\r\n");
        sb.append("ServerName: ").append(roleInfo.getServerName());
        String string = sb.toString();
        x.a(this.i, string).show();
        this.d.add(string);
        this.g = roleInfo;
        this.h = createRole;
    }

    public final void d() {
        if (this.f.r() == 1) {
            i.a(this.c, "logout");
        }
    }

    public final List<String> e() {
        return this.a;
    }

    public final List<String> f() {
        return this.b;
    }

    public final List<String> g() {
        return this.c;
    }

    public final List<String> h() {
        return this.d;
    }

    private void b(GameRoleInfo roleInfo, boolean createRole) {
        StringBuilder sb = new StringBuilder();
        sb.append("setGameRoleInfo\r\n");
        if (this.f.q() == 1) {
            sb.append("( user: ").append(User.getInstance().getUserInfo().getUserName()).append("  uid: ").append(User.getInstance().getUserInfo().getUID()).append(" )\r\n");
        }
        if (createRole) {
            sb.append("创建角色\r\n");
        }
        sb.append("调用次数:").append(this.f.q()).append("\r\n");
        sb.append("createRole: ").append(createRole).append("\r\n");
        sb.append("createRoleTime: ").append(roleInfo.getRoleCreateTime()).append("\r\n");
        sb.append("ServerID: ").append(roleInfo.getServerID()).append("\r\n");
        sb.append("GameBalance: ").append(roleInfo.getGameBalance()).append("\r\n");
        sb.append("GameRoleID: ").append(roleInfo.getGameRoleID()).append("\r\n");
        sb.append("GameRoleLevel: ").append(roleInfo.getGameRoleLevel()).append("\r\n");
        sb.append("GameRoleName: ").append(roleInfo.getGameRoleName()).append("\r\n");
        sb.append("PartyName: ").append(roleInfo.getPartyName()).append("\r\n");
        sb.append("VipLevel: ").append(roleInfo.getVipLevel()).append("\r\n");
        sb.append("ServerID: ").append(roleInfo.getServerID()).append("\r\n");
        sb.append("ServerName: ").append(roleInfo.getServerName());
        String content = sb.toString();
        x.a(this.i, content).show();
        this.d.add(content);
    }

    private void b(String orderID, OrderInfo orderInfo, GameRoleInfo roleInfo) {
        StringBuilder sb = new StringBuilder();
        sb.append("pay\r\n");
        if (this.f.s() == 1) {
            sb.append("( user: ").append(User.getInstance().getUserInfo().getUserName()).append("  uid: ").append(User.getInstance().getUserInfo().getUID()).append(" )\r\n");
        }
        sb.append("orderId: ").append(orderID).append("\r\n");
        sb.append("amount: ").append(orderInfo.getAmount()).append("\r\n");
        sb.append("count: ").append(orderInfo.getCount()).append("\r\n");
        sb.append("cpOrderId: ").append(orderInfo.getCpOrderID()).append("\r\n");
        sb.append("goodsId: ").append(orderInfo.getGoodsID()).append("\r\n");
        sb.append("goodsName: ").append(orderInfo.getGoodsName()).append("\r\n");
        sb.append("ServerID: ").append(roleInfo.getServerID()).append("\r\n");
        sb.append("ServerName: ").append(roleInfo.getServerName());
        String content = sb.toString();
        this.d.add(content);
    }

    private void a(String str) {
        x.a(this.i, str).show();
    }
}
