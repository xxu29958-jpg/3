package com.bantuxiaomi.ex;

import android.content.Context;
import android.text.TextUtils;
import android.util.Log;
import com.bantuxiaomi.User;
import com.bantuxiaomi.entity.UserInfo;
import com.bantuxiaomi.net.Connect;
import com.bantuxiaomi.utility.h;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class ExCollector {
    public static final int d = 300000;
    private static final String e = "BaseLib ExC";
    private static Context f = null;
    private static boolean g = false;
    public static long a = 0;
    private static ArrayList<com.bantuxiaomi.entity.a> h = new ArrayList<>();
    private static int i = 0;
    public static String b = "";
    public static String c = "";

    public static void a(Context context) {
        try {
            if (context == null) {
                Log.e(e, "=>ExCollector init context is null");
                return;
            }
            if (!g) {
                f = context;
                b exHandler = b.a(context);
                if (exHandler != null) {
                    exHandler.a();
                } else {
                    Log.e(e, "=>ExCollector init exHandler is null");
                }
                g = true;
            }
        } catch (Exception ex) {
            Log.e(e, "=>ExCollector init Exception = " + ex.getMessage());
            ExUtils.printThrowableInfo(ex);
        }
    }

    public static void reportError(Throwable throwable, ExNode exNode) {
        try {
            h.a(e, "=>reportError");
            if (f == null) {
                h.a(e, "=>reportError...return");
                return;
            }
            String crashNode = exNode.toString();
            UserInfo userInfo = User.getInstance().getUserInfo();
            h.a(e, "=>reportError...crashNode:" + crashNode);
            if (userInfo != null) {
                if (userInfo.getUID() != null && !TextUtils.isEmpty(userInfo.getUID())) {
                    userInfo.getUID();
                }
                if (userInfo.getUserName() != null && !TextUtils.isEmpty(userInfo.getUserName())) {
                    userInfo.getUserName();
                }
            }
            h.a(e, "=>reportError...saveExLog2Internal");
        } catch (Exception ex) {
            Log.e(e, "=>reportError Exception = " + ex.getMessage());
            ExUtils.printThrowableInfo(ex);
        }
    }

    public static void a() {
    }

    static /* synthetic */ void a(com.bantuxiaomi.entity.a aVar) {
        try {
            h.a(e, "=>doExLogUpload");
            if (f == null || aVar == null) {
                h.a(e, "=>doExLogUpload...return");
            } else {
                Connect.getInstance().a(f, aVar.a(), aVar.b(), b, aVar.c(), aVar.d(), aVar.e(), aVar.f(), aVar.g(), new AnonymousClass1());
            }
        } catch (Exception e2) {
            Log.e(e, "=>doExLogUpload Exception = " + e2.getMessage());
            ExUtils.printThrowableInfo(e2);
        }
    }

    private static void b(com.bantuxiaomi.entity.a exInfo) {
        try {
            h.a(e, "=>doExLogUpload");
            if (f == null || exInfo == null) {
                h.a(e, "=>doExLogUpload...return");
            } else {
                Connect.getInstance().a(f, exInfo.a(), exInfo.b(), b, exInfo.c(), exInfo.d(), exInfo.e(), exInfo.f(), exInfo.g(), new AnonymousClass1());
            }
        } catch (Exception ex) {
            Log.e(e, "=>doExLogUpload Exception = " + ex.getMessage());
            ExUtils.printThrowableInfo(ex);
        }
    }

    /* JADX INFO: renamed from: com.bantuxiaomi.ex.ExCollector$1, reason: invalid class name */
    final class AnonymousClass1 implements com.bantuxiaomi.notifier.h {
        AnonymousClass1() {
        }

        @Override // com.bantuxiaomi.notifier.h
        public final void a() {
            Log.d(ExCollector.e, "doExLogUpload...onSuccess");
            int i = ExCollector.i + 1;
            ExCollector.i = i;
            if (i <= ExCollector.h.size() - 1) {
                ExCollector.a((com.bantuxiaomi.entity.a) ExCollector.h.get(ExCollector.i));
            }
        }

        @Override // com.bantuxiaomi.notifier.h
        public final void b() {
            h.a(ExCollector.e, "doExLogUpload...onFailed");
        }
    }
}
