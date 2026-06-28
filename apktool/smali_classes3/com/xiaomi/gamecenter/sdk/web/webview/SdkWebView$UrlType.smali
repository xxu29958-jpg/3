.class public final enum Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "UrlType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic a:[Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

.field public static final enum bbs:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

.field public static final enum customer:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

.field public static final enum gamewebview:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

.field public static final enum http:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

.field public static final enum msg:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

.field public static final enum no_params:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

.field public static final enum promotion:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

.field public static final enum strategy:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

.field public static final enum verifyid:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;


# direct methods
.method static constructor <clinit>()V
    .locals 19

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    const-string v1, "bbs"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;->bbs:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    const-string v3, "strategy"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;->strategy:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    const-string v5, "customer"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;->customer:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    new-instance v5, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    const-string v7, "gamewebview"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;->gamewebview:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    new-instance v7, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    const-string v9, "promotion"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;->promotion:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    new-instance v9, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    const-string v11, "no_params"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;->no_params:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    new-instance v11, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    const-string v13, "http"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;->http:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    new-instance v13, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    const-string v15, "verifyid"

    move/from16 v16, v2

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;->verifyid:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    new-instance v15, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    move/from16 v17, v2

    const-string v2, "msg"

    move/from16 v18, v4

    const/16 v4, 0x8

    invoke-direct {v15, v2, v4}, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;->msg:Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    const/16 v2, 0x9

    new-array v2, v2, [Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    aput-object v0, v2, v16

    aput-object v1, v2, v18

    aput-object v3, v2, v6

    aput-object v5, v2, v8

    aput-object v7, v2, v10

    aput-object v9, v2, v12

    aput-object v11, v2, v14

    aput-object v13, v2, v17

    aput-object v15, v2, v4

    sput-object v2, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;->a:[Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    const-class v7, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x8a3

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    :goto_0
    check-cast p0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    return-object p0

    :cond_0
    const-class v0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    goto :goto_0
.end method

.method public static values()[Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, [Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x8a2

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    :goto_0
    check-cast v0, [Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    return-object v0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;->a:[Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;

    invoke-virtual {v0}, [Lcom/xiaomi/gamecenter/sdk/web/webview/SdkWebView$UrlType;->clone()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0
.end method
