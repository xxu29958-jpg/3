package com.xiaomi.gamecenter.sdk.web.webview.webkit;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.ProgressDialog;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import android.net.http.SslError;
import android.text.TextUtils;
import android.util.Log;
import android.webkit.SslErrorHandler;
import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.EditText;
import com.alipay.sdk.m.x.d;
import com.xiaomi.gamecenter.sdk.ChannelPreference;
import com.xiaomi.gamecenter.sdk.Client;
import com.xiaomi.gamecenter.sdk.entry.MiAppEntry;
import com.xiaomi.gamecenter.sdk.log.DebugUtils;
import com.xiaomi.gamecenter.sdk.log.Logger;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.ui.notice.utils.ResourceUtil;
import com.xiaomi.gamecenter.sdk.web.webview.MainHandler;
import com.xiaomi.gamecenter.sdk.web.webview.SdkWebView;
import com.xiaomi.onetrack.a.a;
import java.net.URLDecoder;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Stack;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class GameCenterWebViewClient extends WebViewClient {
    private static final int DIALOG_CACEL = -2;
    private static final int DIALOG_OK = -1;
    public static final String DUOBAO_JUMP_URL = "db_jmp_rl";
    private static final String INJECTION_TOKEN = "**WXAILXAIMOMIinjection**";
    private static final String JSBRIDGE_VERSION = "SDK-103";
    protected static final String JS_MESSAGE_PREFIX = "migamecenter://private/setresult/SCENE_FETCHQUEUE&";
    public static final String JS_SET_RESULT = "migamecenter://private/setresult/";
    private static final String LOCAL_ASSET_PATH = "**WXAILXAIMOMIinjection**file:///android_asset/";
    private static final int MAX_JS_FILE = 1;
    static final String MSG_TYPE_CALLBACK = "callback";
    static final String MSG_TYPE_EVENT = "event";
    public static final String PRIZE_URL_HEADER = "miservicesdk://mifloat_web/";
    public static final String SDK_TIME = "SDK_TIME";
    protected static final String STACK_TAG = "stack";
    private static final String TAG = "GameCenterWebViewClient";
    public static ChangeQuickRedirect changeQuickRedirect;
    protected static String mInfoId;
    private MiAppEntry appInfo;
    private String clearHistory;
    private EditText editText;
    private String fromPage;
    private SdkWebView gcWebView;
    private boolean isLoading;
    private String mCallbackId;
    private Context mContext;
    private String[] mDialogValues;
    private b mMibiEvent;
    ProgressDialog mProgressDialog;
    private c mWebViewEvent;
    private String submitMessage;
    private boolean mCurrPageCanGoback = true;
    private Stack<String> mAccessHistory = new Stack<>();
    private boolean mCurrentNotRecord = false;
    private boolean mHasResetHistoryRecord = false;
    private int dialogSelect = -2;
    private int itemSelect = 0;
    private HashMap<String, String> dialogData = new HashMap<>();
    protected BridgeHandler mBridgeHandler = new BridgeHandler(this);

    public GameCenterWebViewClient(Context context, c cVar, b bVar, SdkWebView sdkWebView, MiAppEntry miAppEntry) {
        this.mContext = context;
        this.mWebViewEvent = cVar;
        this.mMibiEvent = bVar;
        this.gcWebView = sdkWebView;
        this.appInfo = miAppEntry;
    }

    public GameCenterWebViewClient(c cVar, b bVar, SdkWebView sdkWebView, MiAppEntry miAppEntry) {
        this.mWebViewEvent = cVar;
        this.mMibiEvent = bVar;
        this.gcWebView = sdkWebView;
        this.appInfo = miAppEntry;
    }

    private void closeH5Page(WebView webView, String str, String str2, JSONObject jSONObject) {
    }

    private void closeProgressDialog() {
        ProgressDialog progressDialog;
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2240, new Class[0], Void.TYPE).isSupported || (progressDialog = this.mProgressDialog) == null) {
            return;
        }
        if (progressDialog.isShowing()) {
            this.mProgressDialog.dismiss();
        }
        this.mProgressDialog = null;
    }

    private boolean isExternalApplicationUrl(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 2225, new Class[]{String.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : str.startsWith("migame://") || str.startsWith("misubject://") || str.startsWith("miaccount://") || str.startsWith("mistartgame://") || str.startsWith("micharge://") || str.startsWith("mihistory://") || str.startsWith("migameinstall://") || str.startsWith("miservicesdk://") || str.startsWith("mihttp://");
    }

    public static boolean isJavaScripUrl(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, 2229, new Class[]{String.class}, Boolean.TYPE);
        return patchProxyResultProxy.isSupported ? ((Boolean) patchProxyResultProxy.result).booleanValue() : "migamecenter://dispatch_message/".equalsIgnoreCase(str);
    }

    public static void open_game(WebView webView, String str, String str2, JSONObject jSONObject) {
        if (PatchProxy.proxy(new Object[]{webView, str, str2, jSONObject}, null, changeQuickRedirect, true, 2233, new Class[]{WebView.class, String.class, String.class, JSONObject.class}, Void.TYPE).isSupported) {
            return;
        }
        String strOptString = jSONObject.optString("packageName");
        if (TextUtils.isEmpty(strOptString)) {
            Log.i("wetKit", "open_game params error");
            return;
        }
        if (TextUtils.isEmpty(strOptString)) {
            return;
        }
        Context context = webView.getContext();
        Intent launchIntentForPackage = context.getPackageManager().getLaunchIntentForPackage(strOptString);
        if (launchIntentForPackage != null) {
            try {
                launchIntentForPackage.addFlags(268435456);
                context.startActivity(launchIntentForPackage);
            } catch (Exception e) {
                Log.w("", "", e);
            }
        }
    }

    public static void playVideo(Context context, String str, String str2) {
        if (PatchProxy.proxy(new Object[]{context, str, str2}, null, changeQuickRedirect, true, 2249, new Class[]{Context.class, String.class, String.class}, Void.TYPE).isSupported || TextUtils.isEmpty(str)) {
            return;
        }
        Logger.e("GameCenterUtil", "playVideo=" + str);
        Intent intent = new Intent("duokan.intent.action.VIDEO_PLAY");
        intent.setData(Uri.parse(str));
        if (!TextUtils.isEmpty(str2)) {
            intent.putExtra("mediaTitle", str2);
        }
        try {
            if (!(context instanceof Activity)) {
                intent.addFlags(268435456);
            }
            context.startActivity(intent);
        } catch (Exception unused) {
        }
    }

    public static void webViewLoadJs(WebView webView, String str, int i) {
        if (PatchProxy.proxy(new Object[]{webView, str, new Integer(i)}, null, changeQuickRedirect, true, 2228, new Class[]{WebView.class, String.class, Integer.TYPE}, Void.TYPE).isSupported) {
            return;
        }
        StringBuilder sb = new StringBuilder("var newscript = document.createElement(\"script\");newscript.src=\"");
        sb.append(str);
        sb.append("\";");
        if (i == 0) {
            sb.append("newscript.onload=function(){window.JsBridge._init(");
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("version", JSBRIDGE_VERSION);
                sb.append(jSONObject.toString());
            } catch (JSONException unused) {
            }
            sb.append(");};");
        }
        sb.append("document.body.appendChild(newscript);");
        try {
            webView.loadUrl("javascript:" + sb.toString());
        } catch (Exception unused2) {
        }
    }

    public void clearHistoryAfterLoadPage(String str) {
        this.clearHistory = str;
    }

    public void client_loading_over(WebView webView, String str, String str2, JSONObject jSONObject) {
        if (PatchProxy.proxy(new Object[]{webView, str, str2, jSONObject}, this, changeQuickRedirect, false, 2237, new Class[]{WebView.class, String.class, String.class, JSONObject.class}, Void.TYPE).isSupported) {
            return;
        }
        pageLoadingFinish();
    }

    public void client_log(WebView webView, String str, String str2, JSONObject jSONObject) {
        if (PatchProxy.proxy(new Object[]{webView, str, str2, jSONObject}, this, changeQuickRedirect, false, 2238, new Class[]{WebView.class, String.class, String.class, JSONObject.class}, Void.TYPE).isSupported || webView == null || jSONObject == null || jSONObject == null) {
            return;
        }
        Logger.d("client_log", jSONObject.optString("info", jSONObject.toString()));
    }

    /* JADX WARN: Removed duplicated region for block: B:15:0x007f  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void client_method_execute(android.webkit.WebView r9, java.lang.String r10, java.lang.String r11, org.json.JSONObject r12) {
        /*
            r8 = this;
            r0 = 4
            java.lang.Object[] r1 = new java.lang.Object[r0]
            r2 = 0
            r1[r2] = r9
            r3 = 1
            r1[r3] = r10
            r10 = 2
            r1[r10] = r11
            r11 = 3
            r1[r11] = r12
            r4 = r3
            com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect r3 = com.xiaomi.gamecenter.sdk.web.webview.webkit.GameCenterWebViewClient.changeQuickRedirect
            java.lang.Class[] r6 = new java.lang.Class[r0]
            java.lang.Class<android.webkit.WebView> r0 = android.webkit.WebView.class
            r6[r2] = r0
            java.lang.Class<java.lang.String> r0 = java.lang.String.class
            r6[r4] = r0
            r6[r10] = r0
            java.lang.Class<org.json.JSONObject> r10 = org.json.JSONObject.class
            r6[r11] = r10
            java.lang.Class r7 = java.lang.Void.TYPE
            r4 = 0
            r5 = 2239(0x8bf, float:3.138E-42)
            r2 = r8
            com.xiaomi.gamecenter.sdk.robust.PatchProxyResult r10 = com.xiaomi.gamecenter.sdk.robust.PatchProxy.proxy(r1, r2, r3, r4, r5, r6, r7)
            boolean r10 = r10.isSupported
            if (r10 == 0) goto L32
            goto Laf
        L32:
            if (r9 == 0) goto Laf
            if (r12 != 0) goto L38
            goto Laf
        L38:
            java.lang.StringBuilder r10 = new java.lang.StringBuilder
            java.lang.String r11 = "parmas="
            r10.<init>(r11)
            java.lang.String r11 = r12.toString()
            r10.append(r11)
            java.lang.String r10 = r10.toString()
            java.lang.String r11 = "client_method_execute"
            com.xiaomi.gamecenter.sdk.log.Logger.e(r11, r10)
            java.lang.String r10 = "param"
            r12.optString(r10)
            java.lang.String r11 = "method"
            java.lang.String r11 = r12.optString(r11)
            java.lang.String r0 = "closeCurrentPage"
            boolean r0 = android.text.TextUtils.equals(r11, r0)
            if (r0 == 0) goto L94
            org.json.JSONObject r10 = r12.optJSONObject(r10)
            if (r10 == 0) goto L7f
            java.lang.String r11 = "jump"
            java.lang.String r10 = r10.optString(r11)
            boolean r11 = android.text.TextUtils.isEmpty(r10)
            if (r11 != 0) goto L7f
            android.content.Intent r11 = new android.content.Intent
            r11.<init>()
            java.lang.String r12 = "db_jmp_rl"
            r11.putExtra(r12, r10)
            goto L80
        L7f:
            r11 = 0
        L80:
            android.content.Context r9 = r9.getContext()
            boolean r10 = r9 instanceof android.app.Activity
            if (r10 == 0) goto Laf
            android.app.Activity r9 = (android.app.Activity) r9
            if (r11 == 0) goto L90
            r10 = -1
            r9.setResult(r10, r11)
        L90:
            r9.finish()
            return
        L94:
            java.lang.String r9 = "login_risk_verify"
            boolean r9 = android.text.TextUtils.equals(r11, r9)
            if (r9 == 0) goto Laf
            org.json.JSONObject r9 = r12.optJSONObject(r10)
            com.xiaomi.gamecenter.sdk.web.webview.webkit.c r10 = r2.mWebViewEvent
            if (r10 == 0) goto Laf
            if (r9 == 0) goto Laf
            java.lang.String r11 = "result"
            java.lang.String r9 = r9.optString(r11)
            r10.a(r9)
        Laf:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.web.webview.webkit.GameCenterWebViewClient.client_method_execute(android.webkit.WebView, java.lang.String, java.lang.String, org.json.JSONObject):void");
    }

    public void close_back_key(WebView webView, String str, String str2, JSONObject jSONObject) {
        if (PatchProxy.proxy(new Object[]{webView, str, str2, jSONObject}, this, changeQuickRedirect, false, 2248, new Class[]{WebView.class, String.class, String.class, JSONObject.class}, Void.TYPE).isSupported || webView == null || jSONObject == null) {
            return;
        }
        Logger.e("webview client:close_back_key");
        SdkWebView sdkWebView = this.gcWebView;
        if (sdkWebView == null || !(sdkWebView instanceof SdkWebView)) {
            return;
        }
        sdkWebView.setAnswerKeyBack(true);
    }

    public void copy(WebView webView, String str, String str2, JSONObject jSONObject) {
        if (PatchProxy.proxy(new Object[]{webView, str, str2, jSONObject}, this, changeQuickRedirect, false, 2241, new Class[]{WebView.class, String.class, String.class, JSONObject.class}, Void.TYPE).isSupported || webView == null) {
            return;
        }
        String strOptString = jSONObject.optString("txt");
        if (!TextUtils.isEmpty(strOptString)) {
            ((ClipboardManager) webView.getContext().getApplicationContext().getSystemService("clipboard")).setText(strOptString);
        }
        JSONObject jSONObject2 = new JSONObject();
        try {
            jSONObject2.put(BridgeHandler.c, "callback");
            jSONObject2.put(BridgeHandler.d, str2);
        } catch (JSONException e) {
            Log.w("", "", e);
        }
        a.a(webView, jSONObject2.toString());
    }

    public boolean currpageCanGoback() {
        return this.mCurrPageCanGoback;
    }

    public String getFromPage() {
        return this.fromPage;
    }

    public void get_basedata_by_type(WebView webView, String str, String str2, JSONObject jSONObject) {
        if (PatchProxy.proxy(new Object[]{webView, str, str2, jSONObject}, this, changeQuickRedirect, false, 2245, new Class[]{WebView.class, String.class, String.class, JSONObject.class}, Void.TYPE).isSupported || webView == null || jSONObject == null || !"base".equals(jSONObject.optString("type"))) {
            return;
        }
        JSONObject jSONObject2 = new JSONObject();
        try {
            jSONObject2.put(BridgeHandler.c, "callback");
            jSONObject2.put(BridgeHandler.d, str2);
            JSONObject jSONObject3 = new JSONObject();
            jSONObject2.put(BridgeHandler.k, jSONObject3);
            jSONObject3.put(ChannelPreference.b, Client.c);
        } catch (Exception e) {
            Log.w("", "", e);
        }
        a.a(webView, jSONObject2.toString());
    }

    public void get_session_data(WebView webView, String str, String str2, JSONObject jSONObject) {
    }

    public String gobackHistory() {
        Object objPeek;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2226, new Class[0], String.class);
        if (patchProxyResultProxy.isSupported) {
            objPeek = patchProxyResultProxy.result;
        } else {
            if (!this.mHasResetHistoryRecord || this.mAccessHistory.isEmpty()) {
                return null;
            }
            if (!this.mCurrentNotRecord) {
                Logger.e(STACK_TAG, "pop : " + this.mAccessHistory.pop());
            }
            if (this.mAccessHistory.isEmpty()) {
                return null;
            }
            objPeek = this.mAccessHistory.peek();
        }
        return (String) objPeek;
    }

    public void history_jumpout_webview(WebView webView, String str, String str2, JSONObject jSONObject) {
        if (PatchProxy.proxy(new Object[]{webView, str, str2, jSONObject}, this, changeQuickRedirect, false, 2232, new Class[]{WebView.class, String.class, String.class, JSONObject.class}, Void.TYPE).isSupported) {
            return;
        }
        Logger.e("history_jumpout_webview mCurrPageCanGoback = false");
        this.mCurrPageCanGoback = false;
    }

    public void history_not_records(WebView webView, String str, String str2, JSONObject jSONObject) {
        if (PatchProxy.proxy(new Object[]{webView, str, str2, jSONObject}, this, changeQuickRedirect, false, 2231, new Class[]{WebView.class, String.class, String.class, JSONObject.class}, Void.TYPE).isSupported) {
            return;
        }
        Logger.e(STACK_TAG, "pop : " + this.mAccessHistory.peek());
        if (!this.mAccessHistory.empty()) {
            this.mAccessHistory.pop();
        }
        this.mCurrentNotRecord = true;
        if (this.mHasResetHistoryRecord) {
            return;
        }
        this.mHasResetHistoryRecord = true;
    }

    public boolean isLoading() {
        return this.isLoading;
    }

    public void jumpMiBiRechargeList(WebView webView, String str, String str2, JSONObject jSONObject) {
    }

    public void keyEvent(WebView webView, String str) {
        if (PatchProxy.proxy(new Object[]{webView, str}, this, changeQuickRedirect, false, 2246, new Class[]{WebView.class, String.class}, Void.TYPE).isSupported || webView == null) {
            return;
        }
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(BridgeHandler.c, "event");
            jSONObject.put(BridgeHandler.e, "sys:" + str);
        } catch (Exception unused) {
        }
        a.a(this.gcWebView.getWebView(), jSONObject.toString());
    }

    public void native_request(WebView webView, String str, String str2, JSONObject jSONObject) {
    }

    public void notify_back_key(WebView webView, String str, String str2, JSONObject jSONObject) {
        if (PatchProxy.proxy(new Object[]{webView, str, str2, jSONObject}, this, changeQuickRedirect, false, 2247, new Class[]{WebView.class, String.class, String.class, JSONObject.class}, Void.TYPE).isSupported || webView == null || jSONObject == null) {
            return;
        }
        Logger.e("webview client:notify_back_key");
        SdkWebView sdkWebView = this.gcWebView;
        if (sdkWebView == null || !(sdkWebView instanceof SdkWebView)) {
            return;
        }
        sdkWebView.setAnswerKeyBack(false);
    }

    @Override // android.webkit.WebViewClient
    public void onPageFinished(WebView webView, String str) {
        if (PatchProxy.proxy(new Object[]{webView, str}, this, changeQuickRedirect, false, SDefine.dF, new Class[]{WebView.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        this.mWebViewEvent.a(webView, str);
        this.isLoading = false;
        if (TextUtils.equals(str, this.clearHistory)) {
            webView.clearHistory();
            this.clearHistory = null;
        }
        this.gcWebView.c();
        super.onPageFinished(webView, str);
        Logger.e(TAG, "loading url=" + str);
        try {
            mInfoId = Uri.parse(str).getQueryParameter("infoid");
            Logger.e(TAG, "infoId = " + mInfoId);
        } catch (Exception unused) {
        }
        if (DebugUtils.b() || TextUtils.isEmpty(str)) {
            return;
        }
        try {
            String strDecode = URLDecoder.decode(str, "UTF-8");
            if (a.g(strDecode)) {
                if (a.e(strDecode)) {
                    Logger.e(TAG, "注入JS:file:///android_asset/js/jsBridge-mix.js");
                    webViewLoadJs(webView, "**WXAILXAIMOMIinjection**file:///android_asset/js/jsBridge-mix.js", 0);
                } else {
                    Logger.e(TAG, "无须注入 Jsbridget");
                }
            }
        } catch (Exception e) {
            Log.w("", "", e);
        }
    }

    @Override // android.webkit.WebViewClient
    public void onPageStarted(WebView webView, String str, Bitmap bitmap) {
        if (PatchProxy.proxy(new Object[]{webView, str, bitmap}, this, changeQuickRedirect, false, 2221, new Class[]{WebView.class, String.class, Bitmap.class}, Void.TYPE).isSupported) {
            return;
        }
        this.mWebViewEvent.a(webView, str, bitmap);
        this.isLoading = true;
        this.gcWebView.b(str);
        this.gcWebView.c();
        super.onPageStarted(webView, str, bitmap);
    }

    @Override // android.webkit.WebViewClient
    public void onReceivedError(WebView webView, int i, String str, String str2) {
        if (PatchProxy.proxy(new Object[]{webView, new Integer(i), str, str2}, this, changeQuickRedirect, false, 2222, new Class[]{WebView.class, Integer.TYPE, String.class, String.class}, Void.TYPE).isSupported) {
            return;
        }
        this.gcWebView.d();
    }

    @Override // android.webkit.WebViewClient
    public void onReceivedSslError(WebView webView, SslErrorHandler sslErrorHandler, SslError sslError) {
    }

    public void openInBrowser(WebView webView, String str, String str2, JSONObject jSONObject) {
        if (PatchProxy.proxy(new Object[]{webView, str, str2, jSONObject}, this, changeQuickRedirect, false, 2243, new Class[]{WebView.class, String.class, String.class, JSONObject.class}, Void.TYPE).isSupported || webView == null || jSONObject == null) {
            return;
        }
        Context context = webView.getContext();
        String strOptString = jSONObject.optString(a.C0079a.g);
        if (TextUtils.isEmpty(strOptString)) {
            Logger.e("url is null");
            return;
        }
        Intent intent = new Intent("android.intent.action.VIEW");
        intent.setData(Uri.parse(strOptString));
        try {
            context.startActivity(intent);
        } catch (Exception e) {
            Log.w("", "", e);
        }
    }

    public void pageLoadingFinish() {
    }

    public void prevent_swipe_back(WebView webView, String str, String str2, JSONObject jSONObject) {
    }

    public void recordAccessHistory(String str) {
        if (PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, 2227, new Class[]{String.class}, Void.TYPE).isSupported) {
            return;
        }
        this.mCurrPageCanGoback = true;
        this.mCurrentNotRecord = false;
        if (!this.mAccessHistory.isEmpty() && TextUtils.equals(str, this.mAccessHistory.peek())) {
            return;
        }
        this.mAccessHistory.push(str);
        StringBuilder sb = new StringBuilder("push : ");
        sb.append(str);
        Logger.e(STACK_TAG, sb.toString());
    }

    public void send_request(WebView webView, String str, String str2) {
        if (PatchProxy.proxy(new Object[]{webView, str, str2}, this, changeQuickRedirect, false, 2244, new Class[]{WebView.class, String.class, String.class}, Void.TYPE).isSupported || webView == null || this.mCallbackId == null) {
            return;
        }
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(BridgeHandler.c, "callback");
            jSONObject.put(BridgeHandler.d, this.mCallbackId);
            JSONObject jSONObject2 = new JSONObject();
            jSONObject.put(BridgeHandler.k, jSONObject2);
            jSONObject2.put("imgUrl", str2);
            if (str != null) {
                jSONObject2.put("txt", str);
            } else if (TextUtils.isEmpty(this.submitMessage)) {
                jSONObject2.put("txt", "");
            } else {
                str = this.submitMessage;
                jSONObject2.put("txt", str);
            }
        } catch (Exception e) {
            Log.w("", "", e);
        }
        a.a(webView, jSONObject.toString());
        this.mCallbackId = null;
    }

    public void setFromPage(String str) {
        this.fromPage = str;
    }

    public void setLoading(boolean z) {
        this.isLoading = z;
    }

    public void share_click() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2235, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(BridgeHandler.c, "event");
            jSONObject.put(BridgeHandler.e, "menu:share:weibo");
        } catch (Exception unused) {
        }
        a.a(this.gcWebView.getWebView(), jSONObject.toString());
    }

    @Override // android.webkit.WebViewClient
    public WebResourceResponse shouldInterceptRequest(WebView webView, String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{webView, str}, this, changeQuickRedirect, false, 2223, new Class[]{WebView.class, String.class}, WebResourceResponse.class);
        if (patchProxyResultProxy.isSupported) {
            return (WebResourceResponse) patchProxyResultProxy.result;
        }
        WebResourceResponse webResourceResponseShouldInterceptRequest = super.shouldInterceptRequest(webView, str);
        if (str != null && str.contains(INJECTION_TOKEN) && str.contains(LOCAL_ASSET_PATH)) {
            String strSubstring = str.substring(str.indexOf(LOCAL_ASSET_PATH) + 47, str.length());
            Logger.d("BaseWebViewClient", "assetPath=" + strSubstring);
            try {
                return new WebResourceResponse("application/javascript", "UTF8", webView.getContext().getAssets().open(strSubstring));
            } catch (Exception e) {
                Log.w("", "", e);
            }
        }
        return webResourceResponseShouldInterceptRequest;
    }

    /* JADX WARN: Removed duplicated region for block: B:63:0x015d  */
    @Override // android.webkit.WebViewClient
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public boolean shouldOverrideUrlLoading(android.webkit.WebView r11, java.lang.String r12) {
        /*
            Method dump skipped, instruction units count: 371
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.sdk.web.webview.webkit.GameCenterWebViewClient.shouldOverrideUrlLoading(android.webkit.WebView, java.lang.String):boolean");
    }

    public void show_dialog(final WebView webView, String str, final String str2, JSONObject jSONObject) {
        String str3;
        String string;
        String string2;
        boolean zOptBoolean;
        String strOptString;
        boolean zOptBoolean2;
        String strOptString2;
        String strOptString3;
        boolean zOptBoolean3;
        long j;
        AlertDialog.Builder builder;
        String[] strArr;
        if (PatchProxy.proxy(new Object[]{webView, str, str2, jSONObject}, this, changeQuickRedirect, false, 2242, new Class[]{WebView.class, String.class, String.class, JSONObject.class}, Void.TYPE).isSupported || webView == null || jSONObject == null) {
            return;
        }
        try {
            this.dialogSelect = -2;
            this.editText = null;
            string = jSONObject.getString("type");
            string2 = jSONObject.getString(d.v);
            zOptBoolean = jSONObject.optBoolean("isShowCancelBtn", false);
            strOptString = jSONObject.optString("cancelBtnTxt");
            zOptBoolean2 = jSONObject.optBoolean("isShowOkBtn", false);
            strOptString2 = jSONObject.optString("okBtnTxt");
            strOptString3 = jSONObject.optString("content", "");
            zOptBoolean3 = jSONObject.optBoolean("isLazyClose", false);
            str3 = "";
        } catch (Exception e) {
            e = e;
            str3 = "";
        }
        try {
            long jOptLong = jSONObject.optLong("lazyTime", 0L);
            if ("show:txt".equalsIgnoreCase(string)) {
                AlertDialog.Builder builder2 = new AlertDialog.Builder(webView.getContext());
                if (zOptBoolean2) {
                    builder2.setPositiveButton(strOptString2, new DialogInterface.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.web.webview.webkit.GameCenterWebViewClient.1
                        public static ChangeQuickRedirect changeQuickRedirect;

                        @Override // android.content.DialogInterface.OnClickListener
                        public void onClick(DialogInterface dialogInterface, int i) {
                            if (PatchProxy.proxy(new Object[]{dialogInterface, new Integer(i)}, this, changeQuickRedirect, false, 2250, new Class[]{DialogInterface.class, Integer.TYPE}, Void.TYPE).isSupported) {
                                return;
                            }
                            Logger.e("ok");
                            GameCenterWebViewClient.this.dialogSelect = -1;
                        }
                    });
                }
                if (zOptBoolean) {
                    builder2.setNegativeButton(strOptString, (DialogInterface.OnClickListener) null);
                }
                j = 0;
                builder = builder2;
            } else {
                j = 0;
                if ("submit:input".equalsIgnoreCase(string)) {
                    AlertDialog.Builder builder3 = new AlertDialog.Builder(webView.getContext());
                    if (zOptBoolean2) {
                        builder3.setPositiveButton(strOptString2, new DialogInterface.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.web.webview.webkit.GameCenterWebViewClient.2
                            public static ChangeQuickRedirect changeQuickRedirect;

                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialogInterface, int i) {
                                if (PatchProxy.proxy(new Object[]{dialogInterface, new Integer(i)}, this, changeQuickRedirect, false, 2251, new Class[]{DialogInterface.class, Integer.TYPE}, Void.TYPE).isSupported) {
                                    return;
                                }
                                Logger.e("ok");
                                GameCenterWebViewClient.this.dialogSelect = -1;
                            }
                        });
                    }
                    if (zOptBoolean) {
                        builder3.setNegativeButton(strOptString, (DialogInterface.OnClickListener) null);
                    }
                    Context context = webView.getContext();
                    EditText editText = new EditText(webView.getContext());
                    this.editText = editText;
                    editText.setMaxLines(10);
                    this.editText.setTextSize(context.getResources().getDimensionPixelSize(ResourceUtil.h(context, "text_font_size_big")));
                    builder3.setView(this.editText);
                    builder = builder3;
                } else if ("submit:select".equalsIgnoreCase(string)) {
                    this.itemSelect = 0;
                    AlertDialog.Builder builder4 = new AlertDialog.Builder(webView.getContext());
                    if (zOptBoolean2) {
                        builder4.setPositiveButton(strOptString2, new DialogInterface.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.web.webview.webkit.GameCenterWebViewClient.3
                            public static ChangeQuickRedirect changeQuickRedirect;

                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialogInterface, int i) {
                                if (PatchProxy.proxy(new Object[]{dialogInterface, new Integer(i)}, this, changeQuickRedirect, false, 2252, new Class[]{DialogInterface.class, Integer.TYPE}, Void.TYPE).isSupported) {
                                    return;
                                }
                                GameCenterWebViewClient.this.dialogSelect = -1;
                            }
                        });
                    }
                    if (zOptBoolean) {
                        strArr = null;
                        builder4.setNegativeButton(strOptString, (DialogInterface.OnClickListener) null);
                    } else {
                        strArr = null;
                    }
                    this.dialogData.clear();
                    this.mDialogValues = strArr;
                    JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("content");
                    if (jSONObjectOptJSONObject != null) {
                        Iterator<String> itKeys = jSONObjectOptJSONObject.keys();
                        while (itKeys.hasNext()) {
                            String next = itKeys.next();
                            this.dialogData.put(next, jSONObjectOptJSONObject.getString(next));
                        }
                    }
                    if (!this.dialogData.isEmpty()) {
                        Collection<String> collectionValues = this.dialogData.values();
                        this.mDialogValues = new String[collectionValues.size()];
                        Iterator<String> it = collectionValues.iterator();
                        int i = 0;
                        while (it.hasNext()) {
                            this.mDialogValues[i] = it.next();
                            i++;
                        }
                        builder4.setItems(this.mDialogValues, new DialogInterface.OnClickListener() { // from class: com.xiaomi.gamecenter.sdk.web.webview.webkit.GameCenterWebViewClient.4
                            public static ChangeQuickRedirect changeQuickRedirect;

                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialogInterface, int i2) {
                                if (PatchProxy.proxy(new Object[]{dialogInterface, new Integer(i2)}, this, changeQuickRedirect, false, 2253, new Class[]{DialogInterface.class, Integer.TYPE}, Void.TYPE).isSupported) {
                                    return;
                                }
                                GameCenterWebViewClient.this.dialogSelect = -1;
                                GameCenterWebViewClient.this.itemSelect = i2;
                            }
                        });
                    }
                    builder = builder4;
                } else {
                    builder = null;
                }
            }
            if (builder != null) {
                if (TextUtils.isEmpty(string2)) {
                    Context context2 = this.mContext;
                    string2 = context2.getString(ResourceUtil.b(context2, "app_name"));
                }
                builder.setTitle(string2);
                if ("show:txt".equalsIgnoreCase(string) && !TextUtils.isEmpty(strOptString3)) {
                    builder.setMessage(strOptString3);
                }
                builder.setCancelable(true);
                builder.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.xiaomi.gamecenter.sdk.web.webview.webkit.GameCenterWebViewClient.5
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // android.content.DialogInterface.OnDismissListener
                    public void onDismiss(DialogInterface dialogInterface) {
                        if (PatchProxy.proxy(new Object[]{dialogInterface}, this, changeQuickRedirect, false, 2254, new Class[]{DialogInterface.class}, Void.TYPE).isSupported) {
                            return;
                        }
                        Logger.e("dismiss");
                        JSONObject jSONObject2 = new JSONObject();
                        try {
                            jSONObject2.put(BridgeHandler.c, "callback");
                            jSONObject2.put(BridgeHandler.d, str2);
                            JSONObject jSONObject3 = new JSONObject();
                            jSONObject2.put(BridgeHandler.k, jSONObject3);
                            if (!GameCenterWebViewClient.this.dialogData.isEmpty()) {
                                String str4 = GameCenterWebViewClient.this.mDialogValues[GameCenterWebViewClient.this.itemSelect];
                                String str5 = "";
                                Iterator it2 = GameCenterWebViewClient.this.dialogData.keySet().iterator();
                                while (true) {
                                    if (!it2.hasNext()) {
                                        break;
                                    }
                                    String str6 = (String) it2.next();
                                    if (str4.equals(GameCenterWebViewClient.this.dialogData.get(str6))) {
                                        str5 = str6;
                                        break;
                                    }
                                }
                                JSONObject jSONObject4 = new JSONObject();
                                jSONObject4.put(str5, str4);
                                jSONObject3.put("content", jSONObject4);
                            } else if (GameCenterWebViewClient.this.editText != null) {
                                jSONObject3.put("content", GameCenterWebViewClient.this.editText.getEditableText().toString());
                            }
                            jSONObject3.put("operat", -1 == GameCenterWebViewClient.this.dialogSelect ? "ok" : "cancel");
                        } catch (JSONException unused) {
                        }
                        a.a(webView, jSONObject2.toString());
                    }
                });
                final AlertDialog alertDialogShow = builder.show();
                if (!zOptBoolean3 || jOptLong <= j) {
                    return;
                }
                MainHandler.a().postDelayed(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.web.webview.webkit.GameCenterWebViewClient.6
                    public static ChangeQuickRedirect changeQuickRedirect;

                    @Override // java.lang.Runnable
                    public void run() {
                        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2255, new Class[0], Void.TYPE).isSupported) {
                            return;
                        }
                        alertDialogShow.dismiss();
                    }
                }, jOptLong);
            }
        } catch (Exception e2) {
            e = e2;
            String str4 = str3;
            Log.w(str4, str4, e);
        }
    }

    public void show_menu() {
        if (PatchProxy.proxy(new Object[0], this, changeQuickRedirect, false, 2236, new Class[0], Void.TYPE).isSupported) {
            return;
        }
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(BridgeHandler.c, "event");
            jSONObject.put(BridgeHandler.e, "menu:show");
        } catch (Exception unused) {
        }
        a.a(this.gcWebView.getWebView(), jSONObject.toString());
    }

    public void video_play(WebView webView, String str, String str2, JSONObject jSONObject) {
        if (PatchProxy.proxy(new Object[]{webView, str, str2, jSONObject}, this, changeQuickRedirect, false, 2234, new Class[]{WebView.class, String.class, String.class, JSONObject.class}, Void.TYPE).isSupported || webView == null || jSONObject == null || !jSONObject.has(a.C0079a.g)) {
            return;
        }
        JSONObject jSONObject2 = new JSONObject();
        try {
            playVideo(webView.getContext(), jSONObject.getString(a.C0079a.g), jSONObject.optString(d.v));
            jSONObject2.put("msg", "success");
        } catch (Exception e) {
            Log.w("", "", e);
            try {
                jSONObject2.put("msg", "fail");
            } catch (JSONException e2) {
                Log.w("", "", e2);
            }
        }
        JSONObject jSONObject3 = new JSONObject();
        try {
            jSONObject3.put(BridgeHandler.c, "callback");
            jSONObject3.put(BridgeHandler.d, str2);
            jSONObject3.put(BridgeHandler.k, jSONObject2);
        } catch (JSONException e3) {
            Log.w("", "", e3);
        }
        a.a(webView, jSONObject3.toString());
    }

    public void web_go_back(WebView webView, String str, String str2, JSONObject jSONObject) {
        if (PatchProxy.proxy(new Object[]{webView, str, str2, jSONObject}, this, changeQuickRedirect, false, 2230, new Class[]{WebView.class, String.class, String.class, JSONObject.class}, Void.TYPE).isSupported || webView == null) {
            return;
        }
        if (this.mWebViewEvent.c()) {
            String strGobackHistory = gobackHistory();
            if (!TextUtils.isEmpty(strGobackHistory)) {
                this.gcWebView.c(strGobackHistory);
                return;
            } else if (webView.canGoBack()) {
                webView.goBack();
                return;
            }
        }
        Context context = webView.getContext();
        if (context instanceof Activity) {
            ((Activity) context).finish();
        }
    }
}
