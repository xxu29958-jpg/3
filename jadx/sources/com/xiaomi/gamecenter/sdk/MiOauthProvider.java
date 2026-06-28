package com.xiaomi.gamecenter.sdk;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.net.Uri;
import android.util.Log;
import com.xiaomi.gamecenter.sdk.entry.MiAppInfo;
import com.xiaomi.gamecenter.sdk.log.CrashUploader;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.log.d;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.utils.HyUtils;
import com.xiaomi.gamecenter.sdk.utils.IOData;
import com.xiaomi.gamecenter.sdk.utils.MD5;
import java.io.File;
import java.lang.Thread;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Future;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class MiOauthProvider extends ContentProvider {
    public static ChangeQuickRedirect changeQuickRedirect;

    /* JADX INFO: renamed from: com.xiaomi.gamecenter.sdk.MiOauthProvider$2, reason: invalid class name */
    public class AnonymousClass2 implements Thread.UncaughtExceptionHandler {
        public static ChangeQuickRedirect changeQuickRedirect;
        final /* synthetic */ Thread.UncaughtExceptionHandler a;

        AnonymousClass2(Thread.UncaughtExceptionHandler uncaughtExceptionHandler) {
            this.a = uncaughtExceptionHandler;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void a(Throwable th, Thread thread, Thread.UncaughtExceptionHandler uncaughtExceptionHandler) {
            Throwable th2;
            Thread thread2;
            int i;
            String str;
            Map map;
            int iIntValue;
            if (PatchProxy.proxy(new Object[]{th, thread, uncaughtExceptionHandler}, this, changeQuickRedirect, false, 253, new Class[]{Throwable.class, Thread.class, Thread.UncaughtExceptionHandler.class}, Void.TYPE).isSupported) {
                return;
            }
            String stackTraceString = Log.getStackTraceString(th);
            Logger.e("GameCrashLog", stackTraceString);
            String strA = MD5.a(stackTraceString);
            String str2 = MiOauthProvider.this.getContext().getApplicationContext().getCacheDir() + File.separator + "crashTypeCounter";
            String strValueOf = String.valueOf(MiOauthProvider.this.getContext().getApplicationContext().getCacheDir());
            SharedPreferences sharedPreferences = MiOauthProvider.this.getContext().getSharedPreferences("sdk_log", 0);
            try {
                String gameVerName = "";
                MiAppInfo miAppInfo = MiCommplatform.appInfo;
                if (miAppInfo != null) {
                    gameVerName = miAppInfo.getGameVerName();
                    CrashUploader.b = true;
                }
                String str3 = gameVerName;
                if (sharedPreferences.contains("time")) {
                    i = 1;
                    str = "GameCrashLog";
                    if (System.currentTimeMillis() - sharedPreferences.getLong("time", 0L) > 86400000) {
                        new File(str2).delete();
                        SharedPreferences.Editor editorEdit = sharedPreferences.edit();
                        editorEdit.putLong("time", System.currentTimeMillis());
                        editorEdit.apply();
                    }
                    File file = new File(strValueOf + File.separator + "crashLog");
                    if (file.isFile() && file.exists() && file.length() > 51200) {
                        file.delete();
                    }
                } else {
                    i = 1;
                    str = "GameCrashLog";
                    SharedPreferences.Editor editorEdit2 = sharedPreferences.edit();
                    editorEdit2.putLong("time", System.currentTimeMillis());
                    editorEdit2.apply();
                }
                File file2 = new File(str2);
                if (file2.isFile() && file2.exists()) {
                    map = MiOauthProvider.a(MiOauthProvider.this, IOData.a(str2));
                    Integer num = (Integer) map.get(strA);
                    iIntValue = num == null ? i : num.intValue() + i;
                    map.put(strA, Integer.valueOf(iIntValue));
                } else {
                    map = new HashMap();
                    iIntValue = i;
                }
                Map map2 = map;
                map2.put(strA, Integer.valueOf(iIntValue));
                if (iIntValue <= 10) {
                    th2 = th;
                    thread2 = thread;
                    try {
                        new CrashUploader(strValueOf, new SimpleDateFormat("yyyy-MM-dd-HH:mm:ss:SSS", Locale.getDefault()).format(new Date()), str3, thread2, th2).run();
                    } catch (Throwable unused) {
                        if (uncaughtExceptionHandler != null) {
                            uncaughtExceptionHandler.uncaughtException(thread2, th2);
                            return;
                        }
                        return;
                    }
                } else {
                    th2 = th;
                    thread2 = thread;
                }
                IOData.a(str2, MiOauthProvider.a(MiOauthProvider.this, map2), false);
                Logger.d(str, "initCrashReport: crashTime " + map2.get(strA));
                if (uncaughtExceptionHandler != null) {
                    uncaughtExceptionHandler.uncaughtException(thread2, th2);
                }
            } catch (Throwable unused2) {
                th2 = th;
                thread2 = thread;
            }
        }

        @Override // java.lang.Thread.UncaughtExceptionHandler
        public void uncaughtException(final Thread thread, final Throwable th) {
            if (PatchProxy.proxy(new Object[]{thread, th}, this, changeQuickRedirect, false, 252, new Class[]{Thread.class, Throwable.class}, Void.TYPE).isSupported) {
                return;
            }
            if (th instanceof OutOfMemoryError) {
                d.a().d();
            }
            ExecutorService executorServiceA = HyUtils.a();
            final Thread.UncaughtExceptionHandler uncaughtExceptionHandler = this.a;
            Future<?> futureSubmit = executorServiceA.submit(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.MiOauthProvider$2$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.a(th, thread, uncaughtExceptionHandler);
                }
            });
            try {
                Thread.sleep(com.alipay.sdk.m.u.b.a);
                futureSubmit.cancel(true);
                Thread.UncaughtExceptionHandler uncaughtExceptionHandler2 = this.a;
                if (uncaughtExceptionHandler2 != null) {
                    uncaughtExceptionHandler2.uncaughtException(thread, th);
                }
            } catch (InterruptedException e) {
                throw new RuntimeException(e);
            }
        }
    }

    static /* synthetic */ String a(MiOauthProvider miOauthProvider, Map map) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{miOauthProvider, map}, null, changeQuickRedirect, true, 250, new Class[]{MiOauthProvider.class, Map.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : miOauthProvider.a((Map<String, Integer>) map);
    }

    private String a(Map<String, Integer> map) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{map}, this, changeQuickRedirect, false, 248, new Class[]{Map.class}, String.class);
        return patchProxyResultProxy.isSupported ? (String) patchProxyResultProxy.result : new JSONObject(map).toString();
    }

    static /* synthetic */ Map a(MiOauthProvider miOauthProvider, String str) throws JSONException {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{miOauthProvider, str}, null, changeQuickRedirect, true, 249, new Class[]{MiOauthProvider.class, String.class}, Map.class);
        return patchProxyResultProxy.isSupported ? (Map) patchProxyResultProxy.result : miOauthProvider.a(str);
    }

    private Map<String, Integer> a(String str) throws JSONException {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 247, new Class[]{String.class}, Map.class);
        if (patchProxyResultProxy.isSupported) {
            return (Map) patchProxyResultProxy.result;
        }
        JSONObject jSONObject = new JSONObject(str);
        HashMap map = new HashMap();
        Iterator<String> itKeys = jSONObject.keys();
        while (itKeys.hasNext()) {
            String next = itKeys.next();
            map.put(next, Integer.valueOf(jSONObject.getInt(next)));
        }
        return map;
    }

    private void a() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 246, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        Thread.setDefaultUncaughtExceptionHandler(new AnonymousClass2(Thread.getDefaultUncaughtExceptionHandler()));
    }

    @Override // android.content.ContentProvider
    public int delete(Uri uri, String str, String[] strArr) {
        return 0;
    }

    @Override // android.content.ContentProvider
    public String getType(Uri uri) {
        return null;
    }

    @Override // android.content.ContentProvider
    public Uri insert(Uri uri, ContentValues contentValues) {
        return null;
    }

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 245, new Class[0], Boolean.TYPE);
        if (patchProxyResultProxy.isSupported) {
            return ((Boolean) patchProxyResultProxy.result).booleanValue();
        }
        if (getContext() == null) {
            return true;
        }
        a();
        MiCommplatform.setsCheckApplicationTrace(false);
        MiCommplatform.Init(getContext().getApplicationContext(), null, new OnInitProcessListener() { // from class: com.xiaomi.gamecenter.sdk.MiOauthProvider.1
            public static ChangeQuickRedirect changeQuickRedirect;

            @Override // com.xiaomi.gamecenter.sdk.OnInitProcessListener
            public void finishInitProcess(List<String> list, int i) {
                if (PatchProxy.proxy(new Object[]{list, new Integer(i)}, this, changeQuickRedirect, false, 251, new Class[]{List.class, Integer.TYPE}, Void.TYPE).isSupported) {
                    return;
                }
                Log.d("mioauth", "sdk init finished");
            }

            @Override // com.xiaomi.gamecenter.sdk.OnInitProcessListener
            public void onMiSplashEnd() {
            }
        });
        return true;
    }

    @Override // android.content.ContentProvider
    public Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        return null;
    }

    @Override // android.content.ContentProvider
    public int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        return 0;
    }
}
