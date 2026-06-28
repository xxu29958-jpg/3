package com.bantuxiaomi.utility;

import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;
import com.bantuxiaomi.entity.GameRoleInfo;
import com.bantuxiaomi.entity.OrderInfo;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import java.math.BigDecimal;

/* JADX INFO: compiled from: ParamUtils.java */
/* JADX INFO: loaded from: classes.dex */
public final class i {
    private static final String a = "BaseLib.PUs";
    private static final double b = 1.0d;
    private static final String c = "9999";
    private static final String d = "undefine";
    private static final String e = "undefine";
    private static final String f = "1";
    private static final String g = "0";
    private static final String h = "0";
    private static final String i = "0";

    private static void a(OrderInfo orderInfo) {
        double dDoubleValue;
        if (orderInfo != null) {
            String strTrim = orderInfo.getGoodsID().trim();
            String str = new String(Base64.decode(AppConfig.getInstance().getConfigValue(Base64.encodeToString(strTrim.getBytes(), 2)), 2));
            if (TextUtils.isEmpty(str) || SDefine.p.equalsIgnoreCase(str)) {
                str = strTrim;
            }
            orderInfo.setGoodsID(str);
            String goodsDesc = orderInfo.getGoodsDesc();
            String str2 = (orderInfo.getCount() == 1 ? "" : Integer.valueOf(orderInfo.getCount())) + orderInfo.getGoodsName();
            if (goodsDesc != null && !goodsDesc.equalsIgnoreCase(com.bantuxiaomi.a.a.i) && !TextUtils.isEmpty(goodsDesc)) {
                str2 = goodsDesc;
            }
            orderInfo.setGoodsDesc(str2);
            double amount = orderInfo.getAmount();
            int count = orderInfo.getCount();
            if (amount <= 0.0d || count <= 0) {
                dDoubleValue = 1.0d;
            } else {
                dDoubleValue = new BigDecimal(amount / ((double) count)).setScale(2, 4).doubleValue();
                if (dDoubleValue < b) {
                    dDoubleValue = 1.0d;
                }
            }
            orderInfo.setPrice(dDoubleValue);
            return;
        }
        Log.e(a, "=>checkOrderInfo, roleInfo null error");
    }

    public static void a(GameRoleInfo roleInfo) {
        if (roleInfo != null) {
            roleInfo.setServerID(b(roleInfo.getServerID()));
            String serverName = roleInfo.getServerName();
            if (serverName == null || serverName.equalsIgnoreCase(com.bantuxiaomi.a.a.i) || TextUtils.isEmpty(serverName)) {
                serverName = "undefine";
            }
            roleInfo.setServerName(serverName);
            String gameRoleName = roleInfo.getGameRoleName();
            if (gameRoleName == null || gameRoleName.equalsIgnoreCase(com.bantuxiaomi.a.a.i) || TextUtils.isEmpty(gameRoleName)) {
                gameRoleName = "undefine";
            }
            roleInfo.setGameRoleName(gameRoleName);
            String gameRoleID = roleInfo.getGameRoleID();
            if (gameRoleID == null || gameRoleID.equalsIgnoreCase(com.bantuxiaomi.a.a.i) || TextUtils.isEmpty(gameRoleID)) {
                gameRoleID = "1";
            }
            roleInfo.setGameRoleID(gameRoleID);
            roleInfo.setGameBalance(f(roleInfo.getGameBalance()));
            String vipLevel = roleInfo.getVipLevel();
            if (vipLevel == null || vipLevel.equalsIgnoreCase(com.bantuxiaomi.a.a.i) || TextUtils.isEmpty(vipLevel)) {
                vipLevel = SDefine.p;
            }
            roleInfo.setVipLevel(vipLevel);
            String gameRoleLevel = roleInfo.getGameRoleLevel();
            if (gameRoleLevel == null || gameRoleLevel.equalsIgnoreCase(com.bantuxiaomi.a.a.i) || TextUtils.isEmpty(gameRoleLevel)) {
                gameRoleLevel = SDefine.p;
            }
            roleInfo.setGameUserLevel(gameRoleLevel);
            return;
        }
        Log.e(a, "=>checkRoleInfo, roleInfo null error");
    }

    private static String a(String cpGoodsId) {
        String cpGoodsId2 = cpGoodsId.trim();
        String enCpGoodsId = Base64.encodeToString(cpGoodsId2.getBytes(), 2);
        String enChannelGoodsId = AppConfig.getInstance().getConfigValue(enCpGoodsId);
        String channelGoodsId = new String(Base64.decode(enChannelGoodsId, 2));
        return (TextUtils.isEmpty(channelGoodsId) || SDefine.p.equalsIgnoreCase(channelGoodsId)) ? cpGoodsId2 : channelGoodsId;
    }

    private static String b(OrderInfo orderInfo) {
        String goodsDesc = orderInfo.getGoodsDesc();
        String defaultGoodsDesc = (orderInfo.getCount() == 1 ? "" : Integer.valueOf(orderInfo.getCount())) + orderInfo.getGoodsName();
        return (goodsDesc == null || goodsDesc.equalsIgnoreCase(com.bantuxiaomi.a.a.i) || TextUtils.isEmpty(goodsDesc)) ? defaultGoodsDesc : goodsDesc;
    }

    private static double a(double amount, int count) {
        if (amount <= 0.0d || count <= 0) {
            return b;
        }
        double price = new BigDecimal(amount / ((double) count)).setScale(2, 4).doubleValue();
        return price < b ? b : price;
    }

    private static String b(String serverId) {
        int iServerId;
        try {
            iServerId = Integer.parseInt(serverId);
        } catch (Exception e2) {
            iServerId = 0;
        }
        if (serverId == null || serverId.equalsIgnoreCase(com.bantuxiaomi.a.a.i) || TextUtils.isEmpty(serverId) || iServerId <= 0) {
            return c;
        }
        return serverId;
    }

    private static String c(String serverName) {
        if (serverName == null || serverName.equalsIgnoreCase(com.bantuxiaomi.a.a.i) || TextUtils.isEmpty(serverName)) {
            return "undefine";
        }
        return serverName;
    }

    private static String d(String roleName) {
        if (roleName == null || roleName.equalsIgnoreCase(com.bantuxiaomi.a.a.i) || TextUtils.isEmpty(roleName)) {
            return "undefine";
        }
        return roleName;
    }

    private static String e(String roleId) {
        if (roleId == null || roleId.equalsIgnoreCase(com.bantuxiaomi.a.a.i) || TextUtils.isEmpty(roleId)) {
            return "1";
        }
        return roleId;
    }

    private static String f(String roleBalance) {
        int iRoleBalance;
        try {
            iRoleBalance = Integer.parseInt(roleBalance);
        } catch (Exception e2) {
            iRoleBalance = 0;
        }
        if (roleBalance == null || roleBalance.equalsIgnoreCase(com.bantuxiaomi.a.a.i) || TextUtils.isEmpty(roleBalance) || iRoleBalance <= 0) {
            return SDefine.p;
        }
        return roleBalance;
    }

    private static String g(String vipLevel) {
        if (vipLevel == null || vipLevel.equalsIgnoreCase(com.bantuxiaomi.a.a.i) || TextUtils.isEmpty(vipLevel)) {
            return SDefine.p;
        }
        return vipLevel;
    }

    private static String h(String roleLevel) {
        if (roleLevel == null || roleLevel.equalsIgnoreCase(com.bantuxiaomi.a.a.i) || TextUtils.isEmpty(roleLevel)) {
            return SDefine.p;
        }
        return roleLevel;
    }

    public static String a() {
        return String.valueOf(String.valueOf(Integer.parseInt("10") - Integer.parseInt("1"))) + "undefine".substring(2, 3) + String.valueOf(Integer.parseInt("1") * 3) + String.valueOf(Integer.parseInt("1") * 2) + "undefine".substring(7, 8) + String.valueOf(Integer.parseInt("1") * 18) + "undefine".substring(7, 8) + com.bantuxiaomi.a.a.k.substring(1, 2) + String.valueOf(Integer.parseInt("1") * 78) + com.bantuxiaomi.a.a.g.substring(4, 5) + "undefine".substring(4, 5) + String.valueOf(Integer.parseInt("1") * 2) + "undefine".substring(7, 8) + String.valueOf(Integer.parseInt("1") * 5);
    }

    private static String i(String productCode) {
        return (TextUtils.isEmpty(AppConfig.getInstance().getProductCode()) || AppConfig.getInstance().getChannelType() == 0) ? productCode : AppConfig.getInstance().getProductCode();
    }

    private static String j(String productKey) {
        return (TextUtils.isEmpty(AppConfig.getInstance().getProductKey()) || AppConfig.getInstance().getChannelType() == 0) ? productKey : AppConfig.getInstance().getProductKey();
    }
}
