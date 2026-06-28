package com.xiaomi.gamecenter.sdk.hy.dj.config;

import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class ResultCode {
    public static final int A = 185;
    public static final int B = 186;
    public static final int C = 187;
    public static final int D = 188;
    public static final int E = 189;
    public static final int F = 190;
    public static final int G = 191;
    public static final int H = 192;
    public static final int I = 193;
    public static final int J = 195;
    public static final int K = 196;
    public static Map<Integer, String> a = null;
    public static final int b = 3060;
    public static final int c = 3061;
    public static final int d = 3062;
    public static final int e = 3063;
    public static final int f = 3064;
    public static final int g = 3065;
    public static final int h = 3066;
    public static final int i = 3067;
    public static final int j = 168;
    public static final int k = 169;
    public static final int l = 170;
    public static final int m = 171;
    public static final int n = 172;
    public static final int o = 173;
    public static final int p = 174;
    public static final int q = 175;
    public static final int r = 176;
    public static final int s = 177;
    public static final int t = 178;
    public static final int u = 179;
    public static final int v = 180;
    public static final int w = 181;
    public static final int x = 182;
    public static final int y = 183;
    public static final int z = 184;

    static {
        HashMap map = new HashMap();
        a = map;
        map.put(Integer.valueOf(o), "支付成功");
        a.put(Integer.valueOf(p), "取消支付");
        a.put(Integer.valueOf(q), "支付失败");
        a.put(Integer.valueOf(s), "支付成功");
        a.put(Integer.valueOf(t), "取消支付");
        a.put(Integer.valueOf(u), "支付失败");
        a.put(Integer.valueOf(k), "支付成功");
        a.put(Integer.valueOf(l), "取消支付");
        a.put(Integer.valueOf(m), "支付失败");
        a.put(Integer.valueOf(w), "支付成功");
        a.put(Integer.valueOf(x), "取消支付");
        a.put(Integer.valueOf(y), "支付失败");
        a.put(Integer.valueOf(C), "支付成功");
        a.put(Integer.valueOf(D), "取消支付");
        a.put(Integer.valueOf(E), "支付失败");
        a.put(Integer.valueOf(G), "支付成功");
        a.put(Integer.valueOf(H), "取消支付");
        a.put(Integer.valueOf(I), "支付失败");
        a.put(Integer.valueOf(i), "未安装QQ");
        a.put(Integer.valueOf(c), "获取session错误");
        a.put(Integer.valueOf(d), "创建预订单错误");
        Map<Integer, String> map2 = a;
        Integer numValueOf = Integer.valueOf(z);
        map2.put(numValueOf, "创建预订单错误");
        a.put(Integer.valueOf(e), "获取支付信息错误");
        a.put(Integer.valueOf(f), "查询订单错误");
        a.put(numValueOf, "用户已购买");
        a.put(Integer.valueOf(b), "网络错误");
        a.put(Integer.valueOf(g), "实名认证失败");
        a.put(Integer.valueOf(A), "支付取消");
        a.put(Integer.valueOf(J), "支付防沉迷限制");
        a.put(Integer.valueOf(K), "游客模式支付防沉迷限制");
    }
}
