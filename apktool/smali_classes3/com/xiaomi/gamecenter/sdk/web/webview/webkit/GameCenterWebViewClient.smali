.class public Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;
.super Landroid/webkit/WebViewClient;


# static fields
.field private static final DIALOG_CACEL:I = -0x2

.field private static final DIALOG_OK:I = -0x1

.field public static final DUOBAO_JUMP_URL:Ljava/lang/String; = "db_jmp_rl"

.field private static final INJECTION_TOKEN:Ljava/lang/String; = "**WXAILXAIMOMIinjection**"

.field private static final JSBRIDGE_VERSION:Ljava/lang/String; = "SDK-103"

.field protected static final JS_MESSAGE_PREFIX:Ljava/lang/String; = "migamecenter://private/setresult/SCENE_FETCHQUEUE&"

.field public static final JS_SET_RESULT:Ljava/lang/String; = "migamecenter://private/setresult/"

.field private static final LOCAL_ASSET_PATH:Ljava/lang/String; = "**WXAILXAIMOMIinjection**file:///android_asset/"

.field private static final MAX_JS_FILE:I = 0x1

.field static final MSG_TYPE_CALLBACK:Ljava/lang/String; = "callback"

.field static final MSG_TYPE_EVENT:Ljava/lang/String; = "event"

.field public static final PRIZE_URL_HEADER:Ljava/lang/String; = "miservicesdk://mifloat_web/"

.field public static final SDK_TIME:Ljava/lang/String; = "SDK_TIME"

.field protected static final STACK_TAG:Ljava/lang/String; = "stack"

.field private static final TAG:Ljava/lang/String; = "GameCenterWebViewClient"

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

.field protected static mInfoId:Ljava/lang/String;


# instance fields
.field private appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

.field private clearHistory:Ljava/lang/String;

.field private dialogData:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private dialogSelect:I

.field private editText:Landroid/widget/EditText;

.field private fromPage:Ljava/lang/String;

.field private gcWebView:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

.field private isLoading:Z

.field private itemSelect:I

.field private mAccessHistory:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected mBridgeHandler:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/BridgeHandler;

.field private mCallbackId:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mCurrPageCanGoback:Z

.field private mCurrentNotRecord:Z

.field private mDialogValues:[Ljava/lang/String;

.field private mHasResetHistoryRecord:Z

.field private mMibiEvent:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/b;

.field mProgressDialog:Landroid/app/ProgressDialog;

.field private mWebViewEvent:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;

.field private submitMessage:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/b;Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)V
    .locals 2

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mCurrPageCanGoback:Z

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mAccessHistory:Ljava/util/Stack;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mCurrentNotRecord:Z

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mHasResetHistoryRecord:Z

    const/4 v1, -0x2

    iput v1, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->dialogSelect:I

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->itemSelect:I

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->dialogData:Ljava/util/HashMap;

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mWebViewEvent:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mMibiEvent:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/b;

    iput-object p4, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->gcWebView:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    iput-object p5, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/BridgeHandler;

    invoke-direct {p1, p0}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/BridgeHandler;-><init>(Landroid/webkit/WebViewClient;)V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mBridgeHandler:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/BridgeHandler;

    return-void
.end method

.method public constructor <init>(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/b;Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)V
    .locals 2

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mCurrPageCanGoback:Z

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mAccessHistory:Ljava/util/Stack;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mCurrentNotRecord:Z

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mHasResetHistoryRecord:Z

    const/4 v1, -0x2

    iput v1, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->dialogSelect:I

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->itemSelect:I

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->dialogData:Ljava/util/HashMap;

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mWebViewEvent:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mMibiEvent:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/b;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->gcWebView:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    iput-object p4, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/BridgeHandler;

    invoke-direct {p1, p0}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/BridgeHandler;-><init>(Landroid/webkit/WebViewClient;)V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mBridgeHandler:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/BridgeHandler;

    return-void
.end method

.method static synthetic access$000(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;)I
    .locals 0

    iget p0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->dialogSelect:I

    return p0
.end method

.method static synthetic access$002(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;I)I
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->dialogSelect:I

    return p1
.end method

.method static synthetic access$100(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;)I
    .locals 0

    iget p0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->itemSelect:I

    return p0
.end method

.method static synthetic access$102(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;I)I
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->itemSelect:I

    return p1
.end method

.method static synthetic access$200(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;)Ljava/util/HashMap;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->dialogData:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$300(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;)[Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mDialogValues:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->editText:Landroid/widget/EditText;

    return-object p0
.end method

.method private closeH5Page(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    return-void
.end method

.method private closeProgressDialog()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8c0

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mProgressDialog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    :cond_1
    const/4 v0, 0x0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mProgressDialog:Landroid/app/ProgressDialog;

    :cond_2
    :goto_0
    return-void
.end method

.method private isExternalApplicationUrl(Ljava/lang/String;)Z
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    aput-object v2, v6, v8

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8b1

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object p1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    const-string v1, "migame://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "misubject://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "miaccount://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "mistartgame://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "micharge://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "mihistory://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "migameinstall://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "miservicesdk://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "mihttp://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    return v8

    :cond_2
    :goto_0
    return v0
.end method

.method public static isJavaScripUrl(Ljava/lang/String;)Z
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x8b5

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_0
    const-string v0, "migamecenter://dispatch_message/"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static open_game(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 8

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    const/4 p1, 0x2

    aput-object p2, v1, p1

    const/4 p2, 0x3

    aput-object p3, v1, p2

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v4

    aput-object v0, v6, p1

    const-class p1, Lorg/json/JSONObject;

    aput-object p1, v6, p2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x8b9

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "packageName"

    invoke-virtual {p3, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1

    const-string p0, "wetKit"

    const-string p1, "open_game params error"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_2

    invoke-virtual {p0}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_2

    const/high16 p2, 0x10000000

    :try_start_0
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object p0, v0

    const-string p1, ""

    invoke-static {p1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    :goto_0
    return-void
.end method

.method public static playVideo(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    const/4 v4, 0x2

    aput-object p2, v1, v4

    move v5, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v5

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x8c9

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "playVideo="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GameCenterUtil"

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Landroid/content/Intent;

    const-string v1, "duokan.intent.action.VIDEO_PLAY"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "mediaTitle"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_2
    :try_start_0
    instance-of p1, p0, Landroid/app/Activity;

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :goto_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_1
    return-void
.end method

.method public static webViewLoadJs(Landroid/webkit/WebView;Ljava/lang/String;I)V
    .locals 10

    const-string v0, "javascript:"

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p0, v3, v4

    const/4 v5, 0x1

    aput-object p1, v3, v5

    const/4 v6, 0x2

    aput-object v1, v3, v6

    move v1, v5

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v2, [Ljava/lang/Class;

    const-class v2, Landroid/webkit/WebView;

    aput-object v2, v8, v4

    const-class v2, Ljava/lang/String;

    aput-object v2, v8, v1

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v8, v6

    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/4 v6, 0x1

    const/16 v7, 0x8b4

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "var newscript = document.createElement(\"script\");newscript.src=\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\";"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p2, :cond_1

    const-string p1, "newscript.onload=function(){window.JsBridge._init("

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string p2, "version"

    const-string v2, "SDK-103"

    invoke-virtual {p1, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const-string p1, ");};"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const-string p1, "document.body.appendChild(newscript);"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :try_start_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :goto_0
    return-void
.end method


# virtual methods
.method public clearHistoryAfterLoadPage(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->clearHistory:Ljava/lang/String;

    return-void
.end method

.method public client_loading_over(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 8

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p2, 0x2

    aput-object p3, v1, p2

    const/4 p3, 0x3

    aput-object p4, v1, p3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p4, Landroid/webkit/WebView;

    aput-object p4, v6, v2

    const-class p4, Ljava/lang/String;

    aput-object p4, v6, p1

    aput-object p4, v6, p2

    const-class p1, Lorg/json/JSONObject;

    aput-object p1, v6, p3

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8bd

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->pageLoadingFinish()V

    return-void
.end method

.method public client_log(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 8

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const/4 p2, 0x2

    aput-object p3, v1, p2

    const/4 p3, 0x3

    aput-object p4, v1, p3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v4

    aput-object v0, v6, p2

    const-class p2, Lorg/json/JSONObject;

    aput-object p2, v6, p3

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8be

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p2

    iget-boolean p2, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_2

    if-nez p4, :cond_1

    goto :goto_0

    :cond_1
    if-eqz p4, :cond_2

    const-string p1, "info"

    invoke-virtual {p4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "client_log"

    invoke-static {p2, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public client_method_execute(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 8

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const/4 p2, 0x2

    aput-object p3, v1, p2

    const/4 p3, 0x3

    aput-object p4, v1, p3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v4

    aput-object v0, v6, p2

    const-class p2, Lorg/json/JSONObject;

    aput-object p2, v6, p3

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8bf

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p2

    iget-boolean p2, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p2, :cond_0

    goto/16 :goto_1

    :cond_0
    if-eqz p1, :cond_5

    if-nez p4, :cond_1

    goto/16 :goto_1

    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "parmas="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "client_method_execute"

    invoke-static {p3, p2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "param"

    invoke-virtual {p4, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    const-string p3, "method"

    invoke-virtual {p4, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string v0, "closeCurrentPage"

    invoke-static {p3, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p4, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_2

    const-string p3, "jump"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_2

    new-instance p3, Landroid/content/Intent;

    invoke-direct {p3}, Landroid/content/Intent;-><init>()V

    const-string p4, "db_jmp_rl"

    invoke-virtual {p3, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    :cond_2
    const/4 p3, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p1

    instance-of p2, p1, Landroid/app/Activity;

    if-eqz p2, :cond_5

    check-cast p1, Landroid/app/Activity;

    if-eqz p3, :cond_3

    const/4 p2, -0x1

    invoke-virtual {p1, p2, p3}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    :cond_3
    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    return-void

    :cond_4
    const-string p1, "login_risk_verify"

    invoke-static {p3, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {p4, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mWebViewEvent:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;

    if-eqz p2, :cond_5

    if-eqz p1, :cond_5

    const-string p3, "result"

    invoke-virtual {p1, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;->a(Ljava/lang/String;)V

    :cond_5
    :goto_1
    return-void
.end method

.method public close_back_key(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 9

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v8, 0x1

    aput-object p2, v1, v8

    const/4 p2, 0x2

    aput-object p3, v1, p2

    const/4 p3, 0x3

    aput-object p4, v1, p3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v8

    aput-object v0, v6, p2

    const-class p2, Lorg/json/JSONObject;

    aput-object p2, v6, p3

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8c8

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p2

    iget-boolean p2, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_2

    if-nez p4, :cond_1

    goto :goto_0

    :cond_1
    const-string p1, "webview client:close_back_key"

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->gcWebView:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    if-eqz p1, :cond_2

    instance-of p2, p1, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    if-eqz p2, :cond_2

    invoke-virtual {p1, v8}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->setAnswerKeyBack(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method public copy(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 8

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const/4 p2, 0x2

    aput-object p3, v1, p2

    const/4 v4, 0x3

    aput-object p4, v1, v4

    move v5, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v5

    aput-object v0, v6, p2

    const-class p2, Lorg/json/JSONObject;

    aput-object p2, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8c1

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p2

    iget-boolean p2, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p2, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p1, :cond_2

    const-string p2, "txt"

    invoke-virtual {p4, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p4

    if-nez p4, :cond_1

    invoke-virtual {p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p4

    const-string v0, "clipboard"

    invoke-virtual {p4, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/content/ClipboardManager;

    invoke-virtual {p4, p2}, Landroid/content/ClipboardManager;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string p4, "__msg_type"

    const-string v0, "callback"

    invoke-virtual {p2, p4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p4, "__callback_id"

    invoke-virtual {p2, p4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p3, v0

    const-string p4, ""

    invoke-static {p4, p4, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/a;->a(Landroid/webkit/WebView;Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public currpageCanGoback()Z
    .locals 1

    iget-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mCurrPageCanGoback:Z

    return v0
.end method

.method public getFromPage()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->fromPage:Ljava/lang/String;

    return-object v0
.end method

.method public get_basedata_by_type(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 8

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const/4 p2, 0x2

    aput-object p3, v1, p2

    const/4 v4, 0x3

    aput-object p4, v1, v4

    move v5, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v5

    aput-object v0, v6, p2

    const-class p2, Lorg/json/JSONObject;

    aput-object p2, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8c5

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p2

    iget-boolean p2, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p2, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p1, :cond_2

    if-nez p4, :cond_1

    goto :goto_1

    :cond_1
    const-string p2, "type"

    invoke-virtual {p4, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string p4, "base"

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string p4, "__msg_type"

    const-string v0, "callback"

    invoke-virtual {p2, p4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p4, "__callback_id"

    invoke-virtual {p2, p4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    const-string p4, "__params"

    invoke-virtual {p2, p4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p4, "imei"

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/Client;->c:Ljava/lang/String;

    invoke-virtual {p3, p4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p3, v0

    const-string p4, ""

    invoke-static {p4, p4, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/a;->a(Landroid/webkit/WebView;Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public get_session_data(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    return-void
.end method

.method public gobackHistory()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0x8b2

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    :goto_0
    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    iget-boolean v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mHasResetHistoryRecord:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mAccessHistory:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-object v1

    :cond_1
    iget-boolean v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mCurrentNotRecord:Z

    if-nez v0, :cond_2

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mAccessHistory:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "pop : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "stack"

    invoke-static {v3, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mAccessHistory:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    return-object v1

    :cond_3
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mAccessHistory:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_4
    return-object v1
.end method

.method public history_jumpout_webview(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 9

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p2, 0x2

    aput-object p3, v1, p2

    const/4 p3, 0x3

    aput-object p4, v1, p3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p4, Landroid/webkit/WebView;

    aput-object p4, v6, v8

    const-class p4, Ljava/lang/String;

    aput-object p4, v6, p1

    aput-object p4, v6, p2

    const-class p1, Lorg/json/JSONObject;

    aput-object p1, v6, p3

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8b8

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    const-string p1, "history_jumpout_webview mCurrPageCanGoback = false"

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    iput-boolean v8, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mCurrPageCanGoback:Z

    return-void
.end method

.method public history_not_records(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 8

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p2, 0x2

    aput-object p3, v1, p2

    const/4 p3, 0x3

    aput-object p4, v1, p3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p4, Landroid/webkit/WebView;

    aput-object p4, v6, v2

    const-class p4, Ljava/lang/String;

    aput-object p4, v6, p1

    aput-object p4, v6, p2

    const-class p2, Lorg/json/JSONObject;

    aput-object p2, v6, p3

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8b7

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p2

    iget-boolean p2, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "pop : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mAccessHistory:Ljava/util/Stack;

    invoke-virtual {p3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "stack"

    invoke-static {p3, p2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mAccessHistory:Ljava/util/Stack;

    invoke-virtual {p2}, Ljava/util/Stack;->empty()Z

    move-result p2

    if-nez p2, :cond_1

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mAccessHistory:Ljava/util/Stack;

    invoke-virtual {p2}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    :cond_1
    iput-boolean p1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mCurrentNotRecord:Z

    iget-boolean p2, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mHasResetHistoryRecord:Z

    if-nez p2, :cond_2

    iput-boolean p1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mHasResetHistoryRecord:Z

    :cond_2
    :goto_0
    return-void
.end method

.method public isLoading()Z
    .locals 1

    iget-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->isLoading:Z

    return v0
.end method

.method public jumpMiBiRechargeList(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    return-void
.end method

.method public keyEvent(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 9

    const-string v0, "sys:"

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v4, 0x1

    aput-object p2, v2, v4

    move v5, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Landroid/webkit/WebView;

    aput-object v1, v7, v3

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v5

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x8c6

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    :goto_0
    return-void

    :cond_1
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "__msg_type"

    const-string v2, "event"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "__event_id"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->gcWebView:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object p2

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/a;->a(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public native_request(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    return-void
.end method

.method public notify_back_key(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 9

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    const/4 v2, 0x1

    aput-object p2, v1, v2

    const/4 p2, 0x2

    aput-object p3, v1, p2

    const/4 p3, 0x3

    aput-object p4, v1, p3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v6, v8

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    aput-object v0, v6, p2

    const-class p2, Lorg/json/JSONObject;

    aput-object p2, v6, p3

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8c7

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p2

    iget-boolean p2, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_2

    if-nez p4, :cond_1

    goto :goto_0

    :cond_1
    const-string p1, "webview client:notify_back_key"

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->gcWebView:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    if-eqz p1, :cond_2

    instance-of p2, p1, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    if-eqz p2, :cond_2

    invoke-virtual {p1, v8}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->setAnswerKeyBack(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 10

    const-string v0, "infoId = "

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object p1, v2, v9

    const/4 v3, 0x1

    aput-object p2, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Landroid/webkit/WebView;

    aput-object v1, v7, v9

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v3

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x8ac

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mWebViewEvent:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;

    invoke-interface {v1, p1, p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;->a(Landroid/webkit/WebView;Ljava/lang/String;)V

    iput-boolean v9, v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->isLoading:Z

    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->clearHistory:Ljava/lang/String;

    invoke-static {p2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Landroid/webkit/WebView;->clearHistory()V

    const/4 v1, 0x0

    iput-object v1, v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->clearHistory:Ljava/lang/String;

    :cond_1
    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->gcWebView:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->c()V

    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "loading url="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "GameCenterWebViewClient"

    invoke-static {v2, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v4, "infoid"

    invoke-virtual {v1, v4}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mInfoId:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mInfoId:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/DebugUtils;->b()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    :try_start_1
    const-string v0, "UTF-8"

    invoke-static {p2, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/a;->g(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/a;->e(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    const-string p2, "\u6ce8\u5165JS:file:///android_asset/js/jsBridge-mix.js"

    invoke-static {v2, p2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "**WXAILXAIMOMIinjection**file:///android_asset/js/jsBridge-mix.js"

    invoke-static {p1, p2, v9}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->webViewLoadJs(Landroid/webkit/WebView;Ljava/lang/String;I)V

    goto :goto_0

    :cond_2
    const-string p1, "\u65e0\u987b\u6ce8\u5165 Jsbridget"

    invoke-static {v2, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    move-object p1, v0

    const-string p2, ""

    invoke-static {p2, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3
    :goto_0
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 9

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v8, 0x1

    aput-object p2, v1, v8

    const/4 v3, 0x2

    aput-object p3, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v8

    const-class v0, Landroid/graphics/Bitmap;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8ad

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mWebViewEvent:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;

    invoke-interface {v0, p1, p2, p3}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;->a(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    iput-boolean v8, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->isLoading:Z

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->gcWebView:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    invoke-virtual {v0, p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->b(Ljava/lang/String;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->gcWebView:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->c()V

    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 8

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 p2, 0x4

    new-array v1, p2, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object v0, v1, p1

    const/4 v0, 0x2

    aput-object p3, v1, v0

    const/4 p3, 0x3

    aput-object p4, v1, p3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, p2, [Ljava/lang/Class;

    const-class p2, Landroid/webkit/WebView;

    aput-object p2, v6, v2

    sget-object p2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p2, v6, p1

    const-class p1, Ljava/lang/String;

    aput-object p1, v6, v0

    aput-object p1, v6, p3

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8ae

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->gcWebView:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->d()V

    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 0

    return-void
.end method

.method public openInBrowser(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 8

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const/4 p2, 0x2

    aput-object p3, v1, p2

    const/4 p3, 0x3

    aput-object p4, v1, p3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v4

    aput-object v0, v6, p2

    const-class p2, Lorg/json/JSONObject;

    aput-object p2, v6, p3

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8c3

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p2

    iget-boolean p2, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_3

    if-nez p4, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "url"

    invoke-virtual {p4, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_2

    new-instance p3, Landroid/content/Intent;

    const-string p4, "android.intent.action.VIEW"

    invoke-direct {p3, p4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    :try_start_0
    invoke-virtual {p1, p3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p1, v0

    const-string p2, ""

    invoke-static {p2, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :cond_2
    const-string p1, "url is null"

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public pageLoadingFinish()V
    .locals 0

    return-void
.end method

.method public prevent_swipe_back(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    return-void
.end method

.method public recordAccessHistory(Ljava/lang/String;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    aput-object v2, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8b3

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    iput-boolean v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mCurrPageCanGoback:Z

    iput-boolean v8, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mCurrentNotRecord:Z

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mAccessHistory:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    const-string v1, "push : "

    const-string v3, "stack"

    if-eqz v0, :cond_1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mAccessHistory:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mAccessHistory:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    :goto_1
    return-void

    :cond_2
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mAccessHistory:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public send_request(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    const-string v1, ""

    const/4 v0, 0x3

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v4, 0x1

    aput-object p2, v2, v4

    const/4 v5, 0x2

    aput-object p3, v2, v5

    move v6, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v0, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v7, v3

    const-class v0, Ljava/lang/String;

    aput-object v0, v7, v6

    aput-object v0, v7, v5

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x8c4

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p1, :cond_4

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mCallbackId:Ljava/lang/String;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v0, "__msg_type"

    const-string v4, "callback"

    invoke-virtual {v2, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "__callback_id"

    iget-object v4, v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mCallbackId:Ljava/lang/String;

    invoke-virtual {v2, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "__params"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "imgUrl"

    invoke-virtual {v0, v4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string p3, "txt"

    if-nez p2, :cond_2

    :try_start_1
    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->submitMessage:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_3

    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->submitMessage:Ljava/lang/String;

    :cond_2
    invoke-virtual {v0, p3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_3
    invoke-virtual {v0, p3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p2, v0

    invoke-static {v1, v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/a;->a(Landroid/webkit/WebView;Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-object p1, v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mCallbackId:Ljava/lang/String;

    :cond_4
    :goto_1
    return-void
.end method

.method public setFromPage(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->fromPage:Ljava/lang/String;

    return-void
.end method

.method public setLoading(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->isLoading:Z

    return-void
.end method

.method public share_click()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8bb

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "__msg_type"

    const-string v3, "event"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "__event_id"

    const-string v3, "menu:share:weibo"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->gcWebView:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/a;->a(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v4

    const-class v7, Landroid/webkit/WebResourceResponse;

    const/4 v4, 0x0

    const/16 v5, 0x8af

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Landroid/webkit/WebResourceResponse;

    return-object p1

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    if-eqz p2, :cond_1

    const-string v0, "**WXAILXAIMOMIinjection**"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "**WXAILXAIMOMIinjection**file:///android_asset/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x2f

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p2, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "assetPath="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "BaseWebViewClient"

    invoke-static {v2, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    new-instance v0, Landroid/webkit/WebResourceResponse;

    const-string v2, "application/javascript"

    const-string v3, "UTF8"

    invoke-virtual {p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v0, v2, v3, p1}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    move-object p1, v0

    const-string p2, ""

    invoke-static {p2, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    return-object v1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 10

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    const/4 v9, 0x1

    aput-object p2, v1, v9

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v6, v8

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v9

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8b0

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils;->a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    move-result-object v0

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->isJavaScripUrl(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mBridgeHandler:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/BridgeHandler;

    const/16 v0, 0x100

    invoke-virtual {p2, v0, p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/BridgeHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mBridgeHandler:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/BridgeHandler;

    invoke-virtual {p2, p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/BridgeHandler;->sendMessage(Landroid/os/Message;)Z

    return v9

    :cond_1
    const-string v1, "migamecenter://private/setresult/SCENE_FETCHQUEUE&"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {p2, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x32

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mBridgeHandler:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/BridgeHandler;

    const/16 v3, 0x101

    invoke-virtual {v1, v3, p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/BridgeHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v3, "url"

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, v3, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mBridgeHandler:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/BridgeHandler;

    invoke-virtual {p2, p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/BridgeHandler;->sendMessage(Landroid/os/Message;)Z

    return v9

    :cond_2
    const-string v1, "migamecenter://private/setresult/"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    return v9

    :cond_3
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;->GAMECENTER:Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    if-ne v0, v1, :cond_6

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "action"

    invoke-virtual {v0, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "mibi"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->fromPage:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->fromPage:Ljava/lang/String;

    const-string v1, "payment"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mWebViewEvent:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;

    invoke-interface {v0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;->c(Landroid/webkit/WebView;Ljava/lang/String;)V

    return v9

    :cond_4
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_5

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mWebViewEvent:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;

    invoke-interface {p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;->a()V

    invoke-virtual {p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_5
    invoke-virtual {p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "\u6e38\u620f\u4e2d\u5fc3"

    invoke-static {p1, p2, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    :goto_0
    return v9

    :cond_6
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;->MIBICENTER:Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    if-ne v0, v1, :cond_7

    return v9

    :cond_7
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;->HTTP:Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    if-ne v0, v1, :cond_8

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return v9

    :cond_8
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;->MIGAMESDK:Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    if-ne v0, v1, :cond_d

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    const-string v0, "fullScreenWebUrl"

    invoke-virtual {p2, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v3, "UTF-8"

    if-nez v1, :cond_a

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_9

    :try_start_0
    invoke-static {v0, v3}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    const-string p2, "Full screen web url decode failed!!!"

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    :goto_1
    invoke-virtual {p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "\u6b64"

    invoke-static {p1, v0, p2}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    :cond_9
    return v9

    :cond_a
    const-string p1, "result"

    invoke-virtual {p2, p1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "prizeUrl"

    invoke-virtual {p2, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :try_start_1
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    invoke-static {p2, v3}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_b
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mWebViewEvent:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;

    instance-of v1, v0, Lcom/xiaomi/gamecenter/sdk/web/webview/a;

    if-eqz v1, :cond_c

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mContext:Landroid/content/Context;

    if-eqz v1, :cond_c

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/web/webview/a;

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/web/webview/a;->d()V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mContext:Landroid/content/Context;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "miservicesdk://mifloat_web/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "verify"

    invoke-static {p1, p2, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_2

    :cond_c
    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mWebViewEvent:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;

    invoke-interface {p2, p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;->a(Ljava/lang/String;)V

    :goto_2
    return v9

    :cond_d
    :try_start_2
    invoke-virtual {p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, ""

    invoke-static {p1, p2, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mWebViewEvent:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;->b()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    return v9

    :catch_1
    return v8
.end method

.method public show_dialog(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 21

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    const-string v10, "show:txt"

    const-string v11, "content"

    const-string v12, ""

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v13, 0x0

    aput-object p1, v1, v13

    const/4 v14, 0x1

    aput-object p2, v1, v14

    const/4 v2, 0x2

    aput-object v8, v1, v2

    const/4 v3, 0x3

    aput-object v9, v1, v3

    move v4, v2

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v5, v0, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v5, v13

    const-class v0, Ljava/lang/String;

    aput-object v0, v5, v14

    aput-object v0, v5, v4

    const-class v0, Lorg/json/JSONObject;

    aput-object v0, v5, v3

    sget-object v6, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/16 v4, 0x8c2

    move-object v0, v1

    move-object/from16 v1, p0

    invoke-static/range {v0 .. v6}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_7

    :cond_0
    if-eqz p1, :cond_10

    if-nez v9, :cond_1

    goto/16 :goto_7

    :cond_1
    const/4 v0, -0x2

    :try_start_0
    iput v0, v1, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->dialogSelect:I

    const/4 v0, 0x0

    iput-object v0, v1, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->editText:Landroid/widget/EditText;

    const-string v2, "type"

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "title"

    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "isShowCancelBtn"

    invoke-virtual {v9, v4, v13}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    const-string v5, "cancelBtnTxt"

    invoke-virtual {v9, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "isShowOkBtn"

    invoke-virtual {v9, v6, v13}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    const-string v15, "okBtnTxt"

    invoke-virtual {v9, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v0, "isLazyClose"

    invoke-virtual {v9, v0, v13}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const-string v13, "lazyTime"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move/from16 v17, v6

    const-wide/16 v6, 0x0

    move-object/from16 v18, v12

    :try_start_1
    invoke-virtual {v9, v13, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v12

    invoke-virtual {v10, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v19

    if-eqz v19, :cond_4

    new-instance v9, Landroid/app/AlertDialog$Builder;

    invoke-virtual/range {p1 .. p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v9, v11}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    if-eqz v17, :cond_2

    new-instance v11, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$1;

    invoke-direct {v11, v1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$1;-><init>(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;)V

    invoke-virtual {v9, v15, v11}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :cond_2
    if-eqz v4, :cond_3

    const/4 v4, 0x0

    invoke-virtual {v9, v5, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :cond_3
    move-wide/from16 v19, v6

    move-object v4, v9

    goto/16 :goto_3

    :cond_4
    move-wide/from16 v19, v6

    const-string v6, "submit:input"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_7

    new-instance v6, Landroid/app/AlertDialog$Builder;

    invoke-virtual/range {p1 .. p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    if-eqz v17, :cond_5

    new-instance v7, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$2;

    invoke-direct {v7, v1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$2;-><init>(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;)V

    invoke-virtual {v6, v15, v7}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :cond_5
    if-eqz v4, :cond_6

    const/4 v4, 0x0

    invoke-virtual {v6, v5, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :cond_6
    invoke-virtual/range {p1 .. p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object v4

    new-instance v5, Landroid/widget/EditText;

    invoke-virtual/range {p1 .. p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v5, v7}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v5, v1, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->editText:Landroid/widget/EditText;

    const/16 v7, 0xa

    invoke-virtual {v5, v7}, Landroid/widget/EditText;->setMaxLines(I)V

    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->editText:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const-string v9, "text_font_size_big"

    invoke-static {v4, v9}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->h(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v7, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v5, v4}, Landroid/widget/EditText;->setTextSize(F)V

    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->editText:Landroid/widget/EditText;

    invoke-virtual {v6, v4}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-object v4, v6

    goto/16 :goto_3

    :cond_7
    const-string v6, "submit:select"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_d

    const/4 v6, 0x0

    iput v6, v1, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->itemSelect:I

    new-instance v7, Landroid/app/AlertDialog$Builder;

    invoke-virtual/range {p1 .. p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v7, v6}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    if-eqz v17, :cond_8

    new-instance v6, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$3;

    invoke-direct {v6, v1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$3;-><init>(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;)V

    invoke-virtual {v7, v15, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :cond_8
    if-eqz v4, :cond_9

    const/4 v4, 0x0

    invoke-virtual {v7, v5, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_0

    :cond_9
    const/4 v4, 0x0

    :goto_0
    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->dialogData:Ljava/util/HashMap;

    invoke-virtual {v5}, Ljava/util/HashMap;->clear()V

    iput-object v4, v1, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mDialogValues:[Ljava/lang/String;

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_a

    invoke-virtual {v4}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iget-object v9, v1, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->dialogData:Ljava/util/HashMap;

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v6, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_a
    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->dialogData:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_c

    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->dialogData:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v5

    new-array v5, v5, [Ljava/lang/String;

    iput-object v5, v1, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mDialogValues:[Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/16 v16, 0x0

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iget-object v6, v1, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mDialogValues:[Ljava/lang/String;

    aput-object v5, v6, v16

    add-int/lit8 v16, v16, 0x1

    goto :goto_2

    :cond_b
    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mDialogValues:[Ljava/lang/String;

    new-instance v5, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$4;

    invoke-direct {v5, v1}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$4;-><init>(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;)V

    invoke-virtual {v7, v4, v5}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :cond_c
    move-object v4, v7

    goto :goto_3

    :cond_d
    const/4 v4, 0x0

    :goto_3
    if-eqz v4, :cond_10

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_e

    :goto_4
    invoke-virtual {v4, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto :goto_5

    :cond_e
    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mContext:Landroid/content/Context;

    const-string v5, "app_name"

    invoke-static {v3, v5}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->b(Landroid/content/Context;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    :goto_5
    invoke-virtual {v10, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-static {v14}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_f

    invoke-virtual {v4, v14}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    :cond_f
    const/4 v2, 0x1

    invoke-virtual {v4, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    new-instance v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$5;

    move-object/from16 v7, p1

    invoke-direct {v2, v1, v8, v7}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$5;-><init>(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;Ljava/lang/String;Landroid/webkit/WebView;)V

    invoke-virtual {v4, v2}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v2

    if-eqz v0, :cond_10

    cmp-long v0, v12, v19

    if-lez v0, :cond_10

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/web/webview/MainHandler;->a()Lcom/xiaomi/gamecenter/sdk/web/webview/MainHandler;

    move-result-object v0

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$6;

    invoke-direct {v3, v1, v2}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient$6;-><init>(Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;Landroid/app/Dialog;)V

    invoke-virtual {v0, v3, v12, v13}, Lcom/xiaomi/gamecenter/sdk/web/webview/MainHandler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception v0

    goto :goto_6

    :catch_1
    move-exception v0

    move-object/from16 v18, v12

    :goto_6
    move-object/from16 v2, v18

    invoke-static {v2, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_10
    :goto_7
    return-void
.end method

.method public show_menu()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8bc

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "__msg_type"

    const-string v3, "event"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "__event_id"

    const-string v3, "menu:show"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->gcWebView:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/a;->a(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public video_play(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 10

    const-string v1, "msg"

    const-string v2, ""

    const/4 v0, 0x4

    new-array v3, v0, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 v5, 0x1

    aput-object p2, v3, v5

    const/4 p2, 0x2

    aput-object p3, v3, p2

    const/4 v6, 0x3

    aput-object p4, v3, v6

    move v7, v5

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v0, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v8, v4

    const-class v0, Ljava/lang/String;

    aput-object v0, v8, v7

    aput-object v0, v8, p2

    const-class p2, Lorg/json/JSONObject;

    aput-object p2, v8, v6

    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    const/16 v7, 0x8ba

    move-object v4, p0

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p2

    iget-boolean p2, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p2, :cond_0

    goto :goto_2

    :cond_0
    if-eqz p1, :cond_2

    if-eqz p4, :cond_2

    const-string p2, "url"

    invoke-virtual {p4, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_2

    :cond_1
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    invoke-virtual {p4, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "title"

    invoke-virtual {p4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p2, p4}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->playVideo(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "success"

    invoke-virtual {v3, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p2, v0

    invoke-static {v2, v2, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :try_start_1
    const-string p2, "fail"

    invoke-virtual {v3, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    move-object p2, v0

    invoke-static {v2, v2, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    :try_start_2
    const-string p4, "__msg_type"

    const-string v0, "callback"

    invoke-virtual {p2, p4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p4, "__callback_id"

    invoke-virtual {p2, p4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p3, "__params"

    invoke-virtual {p2, p3, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catch_2
    move-exception v0

    move-object p3, v0

    invoke-static {v2, v2, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/a;->a(Landroid/webkit/WebView;Ljava/lang/String;)V

    :cond_2
    :goto_2
    return-void
.end method

.method public web_go_back(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 8

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const/4 p2, 0x2

    aput-object p3, v1, p2

    const/4 p3, 0x3

    aput-object p4, v1, p3

    move p4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/webkit/WebView;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, p4

    aput-object v0, v6, p2

    const-class p2, Lorg/json/JSONObject;

    aput-object p2, v6, p3

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x8b6

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p2

    iget-boolean p2, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->mWebViewEvent:Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;

    invoke-interface {p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/c;->c()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->gobackHistory()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_2

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/web/webview/webkit/GameCenterWebViewClient;->gcWebView:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;->c(Ljava/lang/String;)V

    return-void

    :cond_2
    invoke-virtual {p1}, Landroid/webkit/WebView;->canGoBack()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-virtual {p1}, Landroid/webkit/WebView;->goBack()V

    return-void

    :cond_3
    invoke-virtual {p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p1

    instance-of p2, p1, Landroid/app/Activity;

    if-eqz p2, :cond_4

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_4
    :goto_0
    return-void
.end method
