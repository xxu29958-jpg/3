.class public Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;
.super Landroid/os/AsyncTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "NoticeTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/Void;",
        "Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$a;",
        ">;"
    }
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

.field private b:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;->a:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;->b:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public varargs a([Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$a;
    .locals 12

    const-string v0, "retCode"

    const-string v1, "get notice config returned "

    const-string v2, "/gamesdk/config/getinitconfig"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v11, 0x0

    aput-object p1, v4, v11

    sget-object v6, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v9, v3, [Ljava/lang/Class;

    const-class v5, [Ljava/lang/String;

    aput-object v5, v9, v11

    const-class v10, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$a;

    const/4 v7, 0x0

    const/16 v8, 0x3e5

    move-object v5, p0

    invoke-static/range {v4 .. v10}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v4

    iget-boolean v6, v4, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v6, :cond_0

    iget-object p1, v4, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$a;

    return-object p1

    :cond_0
    const/4 v4, 0x0

    if-eqz p1, :cond_1

    aget-object p1, p1, v11

    goto :goto_0

    :cond_1
    move-object p1, v4

    :goto_0
    new-instance v6, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$a;

    iget-object v7, v5, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;->a:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-direct {v6, v7, v4}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$a;-><init>(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$1;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_2

    const-string p1, "milink cmd can not be null."

    :goto_1
    iput-object p1, v6, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$a;->b:Ljava/lang/String;

    return-object v6

    :cond_2
    :try_start_0
    iget-object v7, v5, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;->b:Landroid/content/Context;

    invoke-static {v7}, Lcom/xiaomi/gamecenter/sdk/notice/Helper;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " req "

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v8, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/DebugUtils;->b()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "http://127.0.0.1"

    goto :goto_2

    :cond_3
    const-string p1, "http://127.0.0.1"

    :goto_2
    invoke-virtual {p1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;->POST:Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;

    const-string v8, "utf-8"

    invoke-virtual {v7, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v7

    invoke-static {p1, v2, v7, v4, v3}, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->a(Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;[BLjava/lang/String;Z)Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    new-instance v2, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;

    invoke-direct {v2}, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;-><init>()V

    invoke-virtual {v2, p1, v11}, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;->a(Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;Z)Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz p1, :cond_7

    :try_start_2
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;->a()[B

    move-result-object v2

    if-nez v2, :cond_4

    goto :goto_4

    :cond_4
    new-instance v2, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;->a()[B

    move-result-object p1

    invoke-direct {v3, p1}, Ljava/lang/String;-><init>([B)V

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b()Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_5

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v4

    :cond_5
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_6

    const-string p1, "noticeConfig"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_6

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, v6, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$a;->a:Ljava/util/Queue;

    :goto_3
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v11, v0, :cond_6

    invoke-virtual {p1, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    invoke-direct {v1, v0}, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;-><init>(Lorg/json/JSONObject;)V

    iget-object v0, v6, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$a;->a:Ljava/util/Queue;

    invoke-interface {v0, v1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    :cond_6
    return-object v6

    :cond_7
    :goto_4
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b()Ljava/lang/String;

    move-result-object p1

    const-string v0, "get notice config returned null"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_0
    return-object v4

    :catch_1
    move-exception v0

    move-object p1, v0

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "request error."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_1
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$a;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$a;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3e6

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p1, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$a;->a:Ljava/util/Queue;

    if-eqz v0, :cond_2

    iget-object v0, p1, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$a;->a:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->size()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;->a:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$a;->a:Ljava/util/Queue;

    invoke-static {v0, p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->a(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;Ljava/util/Queue;)Ljava/util/Queue;

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;->a:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;->b:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->a(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;Landroid/content/Context;)V

    return-void

    :cond_2
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;->a:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->d(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/RequestListener;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;->a:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->d(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/RequestListener;

    move-result-object v0

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$a;->b:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/notice/RequestListener;->a(Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, [Ljava/lang/Object;

    aput-object v0, v6, v2

    const-class v7, Ljava/lang/Object;

    const/4 v4, 0x0

    const/16 v5, 0x3e8

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/lang/Object;

    return-object p1

    :cond_0
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;->a([Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$a;

    move-result-object p1

    return-object p1
.end method

.method public synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/Object;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3e7

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    check-cast p1, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$a;

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeTask;->a(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$a;)V

    return-void
.end method
