package com.xiaomi.gamecenter.sdk.notice;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.AsyncTask;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import android.util.SparseArray;
import com.alipay.sdk.app.OpenAuthTask;
import com.xiaomi.gamecenter.sdk.entry.Image;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.protocol.result.NoticeConfig;
import com.xiaomi.gamecenter.sdk.request.MiHttpUtils;
import com.xiaomi.gamecenter.sdk.request.QHttpRequest;
import com.xiaomi.gamecenter.sdk.request.QHttpResponse;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.ui.notice.NoticeActivity;
import com.xiaomi.gamecenter.sdk.ui.notice.dialog.DialogUtils;
import com.xiaomi.gamecenter.sdk.ui.notice.listener.b;
import com.xiaomi.gamecenter.sdk.ui.notice.utils.NoticeHelper;
import com.xiaomi.gamecenter.sdk.utils.RSASignature;
import java.util.LinkedList;
import java.util.Queue;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class NoticeManager {
    private static final String a = Logger.DEF_TAG + ".NoticeManager";
    private static final String b = "gamesdk.config.getinitconfig";
    private static final int c = 1000;
    public static ChangeQuickRedirect changeQuickRedirect = null;
    private static final int d = 1001;
    private static final int e = 1002;
    private static final String f = "current.config";
    private static final SparseArray<String> g;
    private static NoticeManager j;
    private b h = null;
    private NoticeHandler i;
    private RequestListener k;
    private Queue<NoticeConfig> l;
    private Activity m;
    private com.xiaomi.gamecenter.sdk.notice.a n;

    public class NoticeHandler extends Handler {
        public static ChangeQuickRedirect changeQuickRedirect;
        NoticeConfig a;
        Queue<NoticeConfig> b;

        public NoticeHandler(Looper looper) {
            super(looper);
            this.a = null;
            this.b = null;
        }

        public void a(Queue<NoticeConfig> queue) {
            if (PatchProxy.proxy(new Object[]{queue}, this, changeQuickRedirect, false, 995, new Class[]{Queue.class}, Void.TYPE).isSupported) {
                return;
            }
            a(queue, null);
        }

        public void a(Queue<NoticeConfig> queue, NoticeConfig noticeConfig) {
            if (PatchProxy.proxy(new Object[]{queue, noticeConfig}, this, changeQuickRedirect, false, 994, new Class[]{Queue.class, NoticeConfig.class}, Void.TYPE).isSupported) {
                return;
            }
            Logger.d(NoticeManager.a, "postToShowNotice : " + queue);
            Message messageObtainMessage = obtainMessage(1000);
            messageObtainMessage.obj = queue;
            if (noticeConfig != null) {
                messageObtainMessage.getData().putParcelable(NoticeManager.f, noticeConfig);
            }
            messageObtainMessage.sendToTarget();
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            Queue<NoticeConfig> queue;
            if (PatchProxy.proxy(new Object[]{message}, this, changeQuickRedirect, false, 993, new Class[]{Message.class}, Void.TYPE).isSupported) {
                return;
            }
            Logger.d(NoticeManager.a, "currentActivity " + NoticeManager.this.m);
            if (NoticeManager.this.m == null) {
                if (NoticeManager.this.n != null) {
                    NoticeManager.this.n.c();
                }
                return;
            }
            switch (message.what) {
                case 1000:
                    Logger.d(NoticeManager.a, "handler : " + message.obj);
                    if (message.obj != null) {
                        final Queue<NoticeConfig> queue2 = (Queue) message.obj;
                        if (queue2 != null) {
                            NoticeConfig noticeConfigPoll = (NoticeConfig) message.getData().getParcelable(NoticeManager.f);
                            if (noticeConfigPoll == null) {
                                noticeConfigPoll = queue2.poll();
                            }
                            this.a = noticeConfigPoll;
                            this.b = queue2;
                            if (noticeConfigPoll != null) {
                                final String packageName = NoticeManager.this.m.getPackageName();
                                boolean zA = NoticeHelper.a().a(packageName, noticeConfigPoll.a());
                                Logger.d(NoticeManager.a, "show notice queue: " + zA);
                                if (zA) {
                                    DialogUtils.a(NoticeManager.this.m, noticeConfigPoll, NoticeManager.this.h, new com.xiaomi.gamecenter.sdk.ui.notice.listener.a() { // from class: com.xiaomi.gamecenter.sdk.notice.NoticeManager.NoticeHandler.1
                                        public static ChangeQuickRedirect changeQuickRedirect;

                                        @Override // com.xiaomi.gamecenter.sdk.ui.notice.listener.a
                                        public void a(NoticeConfig noticeConfig, boolean z) {
                                            if (PatchProxy.proxy(new Object[]{noticeConfig, new Byte(z ? (byte) 1 : (byte) 0)}, this, changeQuickRedirect, false, 996, new Class[]{NoticeConfig.class, Boolean.TYPE}, Void.TYPE).isSupported) {
                                                return;
                                            }
                                            NoticeHelper.a().a(packageName, noticeConfig.a(), !z);
                                            if (queue2.size() > 0) {
                                                NoticeHandler.this.a(queue2);
                                                if (NoticeManager.this.n != null) {
                                                    NoticeManager.this.n.a();
                                                    return;
                                                }
                                                return;
                                            }
                                            NoticeHandler.this.a = null;
                                            NoticeHandler.this.b = null;
                                            if (NoticeManager.this.n != null) {
                                                NoticeManager.this.n.b();
                                            }
                                            if (NoticeManager.this.k != null) {
                                                NoticeManager.this.k.a();
                                            }
                                        }
                                    });
                                } else if (queue2.size() > 0) {
                                    a(queue2);
                                } else if (NoticeManager.this.n != null) {
                                    NoticeManager.this.n.b();
                                }
                            } else if (NoticeManager.this.n != null) {
                                NoticeManager.this.n.c();
                            }
                        } else if (NoticeManager.this.n != null) {
                            NoticeManager.this.n.c();
                        }
                    } else if (NoticeManager.this.n != null) {
                        NoticeManager.this.n.c();
                    }
                    break;
                case 1001:
                    DialogUtils.a();
                    break;
                case 1002:
                    NoticeConfig noticeConfig = this.a;
                    if (noticeConfig != null && (queue = this.b) != null) {
                        a(queue, noticeConfig);
                        break;
                    }
                    break;
            }
        }
    }

    public class NoticeTask extends AsyncTask<String, Void, a> {
        public static ChangeQuickRedirect changeQuickRedirect;
        private Context b;

        public NoticeTask(Context context) {
            this.b = context;
        }

        public a a(String... strArr) {
            String message;
            JSONArray jSONArrayOptJSONArray;
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{strArr}, this, changeQuickRedirect, false, 997, new Class[]{String[].class}, a.class);
            if (patchProxyResultProxy.isSupported) {
                return (a) patchProxyResultProxy.result;
            }
            String str = strArr != null ? strArr[0] : null;
            a aVar = new a();
            if (TextUtils.isEmpty(str)) {
                message = "milink cmd can not be null.";
            } else {
                try {
                    String strA = Helper.a(this.b);
                    Logger.d(NoticeManager.a, str + " req " + strA);
                    try {
                        QHttpResponse qHttpResponseA = new MiHttpUtils().a(QHttpRequest.a((DebugUtils.b() ? "http://10.38.163.106:13101" : "https://migc.activity.g.mi.com").concat("/gamesdk/config/getinitconfig"), QHttpRequest.RequestMethod.POST, strA.getBytes(RSASignature.c), null, true), false);
                        if (qHttpResponseA != null && qHttpResponseA.a() != null) {
                            JSONObject jSONObject = new JSONObject(new String(qHttpResponseA.a()));
                            Logger.e(NoticeManager.a, "get notice config returned " + jSONObject);
                            int iOptInt = jSONObject.optInt("retCode");
                            if (iOptInt != 0) {
                                Logger.e(NoticeManager.a, "get notice config returned " + iOptInt);
                                return null;
                            }
                            if (jSONObject.optInt("retCode") == 0 && (jSONArrayOptJSONArray = jSONObject.optJSONArray("noticeConfig")) != null) {
                                aVar.a = new LinkedList();
                                for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                                    aVar.a.add(new NoticeConfig(jSONArrayOptJSONArray.getJSONObject(i)));
                                }
                            }
                            return aVar;
                        }
                        Logger.e(NoticeManager.a, "get notice config returned null");
                    } catch (Exception unused) {
                    }
                    return null;
                } catch (Exception e) {
                    Logger.e(NoticeManager.a, "request error." + Logger.getStackTraceString(e));
                    message = e.getMessage();
                }
            }
            aVar.b = message;
            return aVar;
        }

        public void a(a aVar) {
            if (PatchProxy.proxy(new Object[]{aVar}, this, changeQuickRedirect, false, 998, new Class[]{a.class}, Void.TYPE).isSupported) {
                return;
            }
            super.onPostExecute(aVar);
            if (aVar == null) {
                return;
            }
            if (aVar.a != null && aVar.a.size() > 0) {
                NoticeManager.this.l = aVar.a;
                NoticeManager.a(NoticeManager.this, this.b);
            } else if (NoticeManager.this.k != null) {
                NoticeManager.this.k.a(aVar.b);
            }
        }

        /* JADX WARN: Type inference failed for: r9v3, types: [com.xiaomi.gamecenter.sdk.notice.NoticeManager$a, java.lang.Object] */
        @Override // android.os.AsyncTask
        public /* synthetic */ a doInBackground(String[] strArr) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{strArr}, this, changeQuickRedirect, false, 1000, new Class[]{Object[].class}, Object.class);
            if (!patchProxyResultProxy.isSupported) {
                return a(strArr);
            }
            ?? r9 = patchProxyResultProxy.result;
            return r9;
        }

        @Override // android.os.AsyncTask
        public /* synthetic */ void onPostExecute(a aVar) {
            if (PatchProxy.proxy(new Object[]{aVar}, this, changeQuickRedirect, false, 999, new Class[]{Object.class}, Void.TYPE).isSupported) {
                return;
            }
            a(aVar);
        }
    }

    public class NoticeUrlActionListener {
        private NoticeConfig b;

        public NoticeUrlActionListener(NoticeConfig noticeConfig) {
            this.b = noticeConfig;
        }
    }

    public class a {
        public static ChangeQuickRedirect changeQuickRedirect;
        Queue<NoticeConfig> a;
        String b;

        private a() {
        }

        public String toString() {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 1001, new Class[0], String.class);
            if (patchProxyResultProxy.isSupported) {
                return (String) patchProxyResultProxy.result;
            }
            return "Result{configs=" + this.a + ", errorMsg='" + this.b + "'}";
        }
    }

    static {
        SparseArray<String> sparseArray = new SparseArray<>();
        g = sparseArray;
        sparseArray.put(0, "success");
        sparseArray.put(OpenAuthTask.NOT_INSTALLED, "invalid param");
        sparseArray.put(4002, "invalid proto");
        sparseArray.put(4003, "db error");
        sparseArray.put(4004, "server error");
        sparseArray.put(4005, "no match notice");
    }

    private NoticeManager() {
    }

    public static NoticeManager a() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 986, new Class[0], NoticeManager.class);
        if (patchProxyResultProxy.isSupported) {
            return (NoticeManager) patchProxyResultProxy.result;
        }
        if (j == null) {
            synchronized (NoticeManager.class) {
                if (j == null) {
                    j = new NoticeManager();
                }
            }
        }
        return j;
    }

    private void a(Context context) {
        if (PatchProxy.proxy(new Object[]{context}, this, changeQuickRedirect, false, 991, new Class[]{Context.class}, Void.TYPE).isSupported) {
            return;
        }
        Intent intent = new Intent(context, (Class<?>) NoticeActivity.class);
        intent.addFlags(268435456);
        context.startActivity(intent);
    }

    private void a(Context context, RequestListener requestListener, String str) {
        if (PatchProxy.proxy(new Object[]{context, requestListener, str}, this, changeQuickRedirect, false, 989, new Class[]{Context.class, RequestListener.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        try {
            if (this.i.b != null) {
                Logger.i(a, "notice is showing.");
            } else {
                this.k = requestListener;
                new NoticeTask(context).execute(str);
            }
        } catch (Exception unused) {
        }
    }

    static /* synthetic */ void a(NoticeManager noticeManager, Context context) {
        if (PatchProxy.proxy(new Object[]{noticeManager, context}, null, changeQuickRedirect, true, 992, new Class[]{NoticeManager.class, Context.class}, Void.TYPE).isSupported) {
            return;
        }
        noticeManager.a(context);
    }

    public void a(Activity activity, com.xiaomi.gamecenter.sdk.notice.a aVar) {
        if (PatchProxy.proxy(new Object[]{activity, aVar}, this, changeQuickRedirect, false, 990, new Class[]{Activity.class, com.xiaomi.gamecenter.sdk.notice.a.class}, Void.TYPE).isSupported) {
            return;
        }
        this.m = activity;
        this.n = aVar;
        Queue<NoticeConfig> queue = this.l;
        if (queue != null && queue.size() > 0) {
            this.i.a(this.l);
            return;
        }
        com.xiaomi.gamecenter.sdk.notice.a aVar2 = this.n;
        if (aVar2 != null) {
            aVar2.b();
        }
    }

    public void a(Context context, RequestListener requestListener) {
        if (PatchProxy.proxy(new Object[]{context, requestListener}, this, changeQuickRedirect, false, 988, new Class[]{Context.class, RequestListener.class}, Void.TYPE).isSupported) {
            return;
        }
        a(context, requestListener, b);
    }

    public void a(Context context, b bVar) {
        if (PatchProxy.proxy(new Object[]{context, bVar}, this, changeQuickRedirect, false, 987, new Class[]{Context.class, b.class}, Void.TYPE).isSupported) {
            return;
        }
        NoticeHelper.a(context);
        Image.init(context);
        this.i = new NoticeHandler(Looper.getMainLooper());
        this.h = bVar;
    }
}
