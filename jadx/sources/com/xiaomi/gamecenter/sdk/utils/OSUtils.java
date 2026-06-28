package com.xiaomi.gamecenter.sdk.utils;

import android.text.TextUtils;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.onetrack.util.aa;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes3.dex */
public class OSUtils {
    private static final String A = "android-samsung";
    private static final String B = "ro.sony.irremote.protocol_type";
    private static final String C = "ro.sony.fota.encrypteddata";
    private static final String D = "android-sonyericsson";
    private static final String E = "ro.letv.release.version";
    private static final String F = "ro.letv.release.version_date";
    private static final String G = "ro.product.letv_name";
    private static final String H = "ro.product.letv_model";
    private static final String I = "ro.gn.gnromvernumber";
    private static final String J = "ro.gn.amigo.systemui.support";
    private static final String K = "amigo";
    private static final String L = "android-gionee";
    private static final String M = "ro.yulong.version.release";
    private static final String N = "ro.yulong.version.tag";
    private static final String O = "android-coolpad";
    private static final String P = "htc.build.stage";
    private static final String Q = "ro.htc.bluetooth.sap";
    private static final String R = "android-htc-rev";
    private static final String S = "ro.lge.swversion";
    private static final String T = "ro.lge.swversion_short";
    private static final String U = "ro.lge.factoryversion";
    private static final String V = "ro.lenovo.device";
    private static final String W = "ro.lenovo.platform";
    private static final String X = "ro.lenovo.adb";
    private static final String Y = "android-lenovo";
    private static final String Z = "ro.smartisan.version";
    private static final ROM a = b();
    private static final String aa = "ro.product.rom.name";
    private static final String ab = "ro.product.rom.verision";
    private static final String ac = "ro.build.id";
    private static final String b = "ro.build.display.id";
    private static final String c = "ro.build.version.base_os";
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static final String d = "ro.com.google.clientidbase";
    private static final String e = "ro.build.version.incremental";
    private static final String f = "ro.miui.ui.version.name";
    private static final String g = "ro.miui.ui.version.code";
    private static final String h = "android-xiaomi";
    private static final String i = "ro.build.version.emui";
    private static final String j = "ro.build.hw_emui_api_level";
    private static final String k = "ro.confg.hw_systemversion";
    private static final String l = "ro.flyme.published";
    private static final String m = "ro.meizu.setupwizard.flyme";
    private static final String n = "Flyme";
    private static final String o = "ro.oppo.theme.version";
    private static final String p = "ro.oppo.version";
    private static final String q = "ro.build.version.opporom";
    private static final String r = "OPPO";
    private static final String s = "android-oppo";
    private static final String t = "ro.vivo.board.version";
    private static final String u = "ro.vivo.os.name";
    private static final String v = "ro.vivo.os.version";
    private static final String w = "ro.vivo.os.build.display.id";
    private static final String x = "ro.vivo.rom.version";
    private static final String y = "android-vivo";
    private static final String z = "samsung";

    public enum ROM {
        MIUI,
        Flyme,
        EMUI,
        HarmonyOS,
        ColorOS,
        FuntouchOS,
        SmartisanOS,
        EUI,
        Sense,
        AmigoOS,
        Qiku360OS,
        NubiaUI,
        H2OS,
        YunOS,
        YuLong,
        SamSung,
        Sony,
        Lenovo,
        LG,
        Google,
        JOYUI,
        Other;

        public static ChangeQuickRedirect changeQuickRedirect;
        private int a = -1;
        private String b;

        ROM() {
        }

        public static ROM valueOf(String str) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1913, new Class[]{String.class}, ROM.class);
            return (ROM) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : Enum.valueOf(ROM.class, str));
        }

        /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
        public static ROM[] valuesCustom() {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1912, new Class[0], ROM[].class);
            return (ROM[]) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : values().clone());
        }

        void a(int i) {
            this.a = i;
        }

        void a(String str) {
            this.b = str;
        }

        public int getBaseVersion() {
            return this.a;
        }

        public String getVersion() {
            return this.b;
        }
    }

    private OSUtils() {
    }

    public static ROM a() {
        return a;
    }

    private static String a(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 1910, new Class[]{String.class}, String.class);
        if (patchProxyResultProxy.isSupported) {
            return (String) patchProxyResultProxy.result;
        }
        try {
            return (String) Class.forName("android.os.SystemProperties").getMethod(com.xiaomi.gamecenter.sdk.web.webview.webkit.a.c, String.class).invoke(null, str);
        } catch (Exception unused) {
            return "";
        }
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private static ROM b() {
        ROM rom;
        String strA;
        String str;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 1911, new Class[0], ROM.class);
        if (patchProxyResultProxy.isSupported) {
            return (ROM) patchProxyResultProxy.result;
        }
        ROM rom2 = ROM.Other;
        try {
            if (TextUtils.isEmpty(a(f)) && TextUtils.isEmpty(a(g))) {
                if (TextUtils.isEmpty(a(aa)) && !"joyui".equalsIgnoreCase(a(aa))) {
                    if (TextUtils.isEmpty(a("ro.build.version.emui")) && TextUtils.isEmpty(a(j)) && TextUtils.isEmpty(a(k))) {
                        if (TextUtils.isEmpty(a(m)) && TextUtils.isEmpty(a(l))) {
                            if (TextUtils.isEmpty(a(o)) && TextUtils.isEmpty(a(p)) && TextUtils.isEmpty(a(q))) {
                                if (!TextUtils.isEmpty(a(Z))) {
                                    rom = ROM.SmartisanOS;
                                    strA = a(Z);
                                } else if (!TextUtils.isEmpty(a(u)) || !TextUtils.isEmpty(a(v)) || !TextUtils.isEmpty(a(w))) {
                                    rom = ROM.FuntouchOS;
                                    String strA2 = a(v);
                                    if (TextUtils.isEmpty(strA2) || TextUtils.isEmpty(strA2) || !strA2.matches("[\\d.]+")) {
                                        return rom;
                                    }
                                    rom.a(strA2);
                                    str = strA2.split(aa.a)[0];
                                } else if (TextUtils.isEmpty(a(E)) && TextUtils.isEmpty(a(G)) && TextUtils.isEmpty(a(H))) {
                                    if (TextUtils.isEmpty(a(I)) && TextUtils.isEmpty(a(J))) {
                                        if (TextUtils.isEmpty(a(B)) && TextUtils.isEmpty(a(C))) {
                                            if (TextUtils.isEmpty(a(M)) && TextUtils.isEmpty(a(N))) {
                                                if (TextUtils.isEmpty(a(P)) && TextUtils.isEmpty(a(Q))) {
                                                    if (TextUtils.isEmpty(a(S)) && TextUtils.isEmpty(a(T)) && TextUtils.isEmpty(a(U))) {
                                                        if (TextUtils.isEmpty(a(V)) && TextUtils.isEmpty(a(W)) && TextUtils.isEmpty(a(X))) {
                                                            if (g.d()) {
                                                                rom = ROM.HarmonyOS;
                                                                strA = g.e();
                                                            } else {
                                                                if (TextUtils.isEmpty(a(d))) {
                                                                    if (TextUtils.isEmpty(a(b))) {
                                                                        return (TextUtils.isEmpty(a(c)) || TextUtils.isEmpty(a(c))) ? rom2 : !TextUtils.isEmpty(a(r)) ? ROM.ColorOS : !TextUtils.isEmpty(a(z)) ? ROM.SamSung : rom2;
                                                                    }
                                                                    String strA3 = a(b);
                                                                    return !TextUtils.isEmpty(strA3) ? strA3.contains(n) ? ROM.Flyme : strA3.contains(K) ? ROM.AmigoOS : rom2 : rom2;
                                                                }
                                                                String strA4 = a(d);
                                                                switch (strA4.hashCode()) {
                                                                    case -1297558593:
                                                                        if (!strA4.equals(L)) {
                                                                            return rom2;
                                                                        }
                                                                    case -1158135215:
                                                                        if (!strA4.equals(Y)) {
                                                                            return rom2;
                                                                        }
                                                                        break;
                                                                    case -1037975490:
                                                                        if (!strA4.equals(s)) {
                                                                            return rom2;
                                                                        }
                                                                    case -1037773494:
                                                                        return strA4.equals(y) ? ROM.FuntouchOS : rom2;
                                                                    case -811278887:
                                                                        return strA4.equals(h) ? ROM.MIUI : rom2;
                                                                    case -652932276:
                                                                        if (!strA4.equals(O)) {
                                                                            return rom2;
                                                                        }
                                                                        break;
                                                                    case -380192433:
                                                                        if (!strA4.equals(R)) {
                                                                            return rom2;
                                                                        }
                                                                        break;
                                                                    case -64814069:
                                                                        if (!strA4.equals(D)) {
                                                                            return rom2;
                                                                        }
                                                                        break;
                                                                    case 259783324:
                                                                        if (!strA4.equals(A)) {
                                                                            return rom2;
                                                                        }
                                                                    default:
                                                                        return rom2;
                                                                }
                                                            }
                                                        }
                                                        return ROM.Lenovo;
                                                    }
                                                    return ROM.LG;
                                                }
                                                return ROM.Sense;
                                            }
                                            return ROM.YuLong;
                                        }
                                        return ROM.Sony;
                                    }
                                    rom = ROM.AmigoOS;
                                    String strA5 = a(b);
                                    if (TextUtils.isEmpty(strA5)) {
                                        return rom;
                                    }
                                    Matcher matcher = Pattern.compile("amigo([\\d.]+)[a-zA-Z]*").matcher(strA5);
                                    if (TextUtils.isEmpty(strA5) || !matcher.find()) {
                                        return rom;
                                    }
                                    String strGroup = matcher.group(1);
                                    rom.a(strGroup);
                                    str = strGroup.split(aa.a)[0];
                                } else {
                                    rom = ROM.EUI;
                                    String strA6 = a(E);
                                    if (TextUtils.isEmpty(strA6)) {
                                        return rom;
                                    }
                                    Matcher matcher2 = Pattern.compile("([\\d.]+)[^\\d]*").matcher(strA6);
                                    if (TextUtils.isEmpty(strA6) || !matcher2.find()) {
                                        return rom;
                                    }
                                    String strGroup2 = matcher2.group(1);
                                    rom.a(strGroup2);
                                    str = strGroup2.split(aa.a)[0];
                                }
                            }
                            strA = a(q);
                            rom = ROM.ColorOS;
                            if (TextUtils.isEmpty(strA)) {
                                return rom;
                            }
                            Matcher matcher3 = Pattern.compile("ColorOS([\\d.]+)").matcher(strA);
                            if (matcher3.find()) {
                                String strGroup3 = matcher3.group(1);
                                rom.a(strGroup3);
                                str = strGroup3.split(aa.a)[0];
                            }
                        } else {
                            rom = ROM.Flyme;
                            String strA7 = a(b);
                            if (TextUtils.isEmpty(strA7)) {
                                return rom;
                            }
                            Matcher matcher4 = Pattern.compile("Flyme[^\\d]*([\\d.]+)[^\\d]*").matcher(strA7);
                            if (TextUtils.isEmpty(strA7) || !matcher4.find()) {
                                return rom;
                            }
                            String strGroup4 = matcher4.group(1);
                            rom.a(strGroup4);
                            str = strGroup4.split(aa.a)[0];
                        }
                        rom.a(Integer.parseInt(str));
                        return rom;
                    }
                    rom = ROM.EMUI;
                    if (!g.d()) {
                        String strA8 = a("ro.build.version.emui");
                        if (TextUtils.isEmpty(strA8)) {
                            return rom;
                        }
                        Matcher matcher5 = Pattern.compile("EmotionUI_([\\d.]+)").matcher(strA8);
                        if (TextUtils.isEmpty(strA8) || !matcher5.find()) {
                            return rom;
                        }
                        String strGroup5 = matcher5.group(1);
                        rom.a(strGroup5);
                        str = strGroup5.split(aa.a)[0];
                        rom.a(Integer.parseInt(str));
                        return rom;
                    }
                    rom = ROM.HarmonyOS;
                    strA = g.e();
                }
                ROM rom3 = ROM.JOYUI;
                rom3.a(a(ab));
                a(ac);
                return rom3;
            }
            rom = ROM.MIUI;
            String strA9 = a(f);
            if (!TextUtils.isEmpty(strA9) && !TextUtils.isEmpty(strA9) && strA9.matches("[Vv]\\d+")) {
                try {
                    rom.a(Integer.parseInt(strA9.split("[Vv]")[1]));
                } catch (Exception unused) {
                }
            }
            strA = a(e);
            if (TextUtils.isEmpty(strA) || TextUtils.isEmpty(strA) || !strA.matches("[\\d.]+")) {
                return rom;
            }
            rom.a(strA);
            return rom;
        } catch (Exception unused2) {
            return rom2;
        }
    }
}
