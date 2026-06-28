.class public Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;
.super Ljava/lang/Object;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private a:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

.field private b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;",
            ">;"
        }
    .end annotation
.end field

.field private c:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;


# direct methods
.method public constructor <init>(Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;Ljava/util/List;Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;",
            "Ljava/util/List<",
            "Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;",
            ">;",
            "Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->a:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->c:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->b:Ljava/util/List;

    return-void
.end method

.method public static a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p0, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v8

    const-class v7, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x1a5

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    return-object p0

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "title"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v2, "button"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "content"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz p0, :cond_3

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_3

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

    invoke-direct {v3, p0}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;-><init>(Lorg/json/JSONObject;)V

    if-eqz v2, :cond_1

    new-instance p0, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

    invoke-direct {p0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;-><init>(Lorg/json/JSONObject;)V

    goto :goto_0

    :cond_1
    move-object p0, v1

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    :goto_1
    if-ge v8, v2, :cond_2

    new-instance v5, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

    invoke-virtual {v0, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_2
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo$1;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo$1;-><init>()V

    invoke-static {v4, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    invoke-direct {v0, v3, v4, p0}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;-><init>(Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;Ljava/util/List;Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    move-object p0, v0

    const-string v0, "AntiMsgInfo"

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-object v1
.end method


# virtual methods
.method public a()Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->a:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

    return-object v0
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->a:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

    return-void
.end method

.method public a(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->b:Ljava/util/List;

    return-void
.end method

.method public b()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->b:Ljava/util/List;

    return-object v0
.end method

.method public b(Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->c:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

    return-void
.end method

.method public c()Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->c:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

    return-object v0
.end method
