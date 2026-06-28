.class final Lcom/bantuxiaomi/net/Connect$3;
.super Ljava/lang/Object;
.source "Connect.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/net/Connect;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/notifier/h;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/net/Connect;

.field private final synthetic b:Landroid/content/Context;

.field private final synthetic c:Ljava/lang/String;

.field private final synthetic d:Ljava/lang/String;

.field private final synthetic e:Ljava/lang/String;

.field private final synthetic f:Ljava/lang/String;

.field private final synthetic g:Ljava/lang/String;

.field private final synthetic h:Ljava/lang/String;

.field private final synthetic i:Ljava/lang/String;

.field private final synthetic j:Ljava/lang/String;

.field private final synthetic k:Lcom/bantuxiaomi/notifier/h;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/net/Connect;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/notifier/h;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/net/Connect$3;->a:Lcom/bantuxiaomi/net/Connect;

    iput-object p2, p0, Lcom/bantuxiaomi/net/Connect$3;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/bantuxiaomi/net/Connect$3;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/bantuxiaomi/net/Connect$3;->d:Ljava/lang/String;

    iput-object p5, p0, Lcom/bantuxiaomi/net/Connect$3;->e:Ljava/lang/String;

    iput-object p6, p0, Lcom/bantuxiaomi/net/Connect$3;->f:Ljava/lang/String;

    iput-object p7, p0, Lcom/bantuxiaomi/net/Connect$3;->g:Ljava/lang/String;

    iput-object p8, p0, Lcom/bantuxiaomi/net/Connect$3;->h:Ljava/lang/String;

    iput-object p9, p0, Lcom/bantuxiaomi/net/Connect$3;->i:Ljava/lang/String;

    iput-object p10, p0, Lcom/bantuxiaomi/net/Connect$3;->j:Ljava/lang/String;

    iput-object p11, p0, Lcom/bantuxiaomi/net/Connect$3;->k:Lcom/bantuxiaomi/notifier/h;

    .line 967
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 15

    .prologue
    const/16 v14, 0x8

    .line 971
    :try_start_0
    iget-object v3, p0, Lcom/bantuxiaomi/net/Connect$3;->b:Landroid/content/Context;

    iget-object v4, p0, Lcom/bantuxiaomi/net/Connect$3;->c:Ljava/lang/String;

    iget-object v5, p0, Lcom/bantuxiaomi/net/Connect$3;->d:Ljava/lang/String;

    iget-object v6, p0, Lcom/bantuxiaomi/net/Connect$3;->e:Ljava/lang/String;

    iget-object v7, p0, Lcom/bantuxiaomi/net/Connect$3;->f:Ljava/lang/String;

    iget-object v8, p0, Lcom/bantuxiaomi/net/Connect$3;->g:Ljava/lang/String;

    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$3;->h:Ljava/lang/String;

    iget-object v10, p0, Lcom/bantuxiaomi/net/Connect$3;->i:Ljava/lang/String;

    iget-object v11, p0, Lcom/bantuxiaomi/net/Connect$3;->j:Ljava/lang/String;

    new-instance v12, Ljava/util/HashMap;

    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    const-string v13, "uid"

    invoke-virtual {v12, v13, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "username"

    invoke-virtual {v12, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "gameRoleName"

    invoke-virtual {v12, v4, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "gameRoleID"

    invoke-virtual {v12, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "cpuName"

    invoke-static {v3}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bantuxiaomi/utility/f;->j()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "netType"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bantuxiaomi/utility/AppConfig;->getNetType()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "deviceName"

    invoke-static {v3}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bantuxiaomi/utility/f;->b()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "deviceOsVersion"

    invoke-static {v3}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bantuxiaomi/utility/f;->d()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "screenHeight"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bantuxiaomi/utility/f;->o()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "screenWidth"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bantuxiaomi/utility/f;->n()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "batteryLevel"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Lcom/bantuxiaomi/utility/k;->c(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "sdMem"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bantuxiaomi/utility/k;->c()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "sdAvailableMem"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bantuxiaomi/utility/k;->d()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "totalMem"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bantuxiaomi/utility/f;->k()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "crashMem"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/utility/f;->l()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "crashNode"

    invoke-virtual {v12, v3, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "eType"

    invoke-virtual {v12, v3, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "eTrace"

    invoke-virtual {v9}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    invoke-static {v4}, Lcom/bantuxiaomi/utility/d;->a([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "isCrash"

    invoke-virtual {v12, v3, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/bantuxiaomi/net/ApiResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/bantuxiaomi/net/ApiResult;-><init>(Lcom/quickjoy/lib/jkhttp/Response;)V

    .line 973
    .local v2, "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    iget-object v3, p0, Lcom/bantuxiaomi/net/Connect$3;->k:Lcom/bantuxiaomi/notifier/h;

    if-eqz v3, :cond_0

    .line 974
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 975
    .local v0, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v3, "notifier"

    iget-object v4, p0, Lcom/bantuxiaomi/net/Connect$3;->k:Lcom/bantuxiaomi/notifier/h;

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 977
    iget-object v3, p0, Lcom/bantuxiaomi/net/Connect$3;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v3}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    .line 978
    .local v1, "msg":Landroid/os/Message;
    invoke-virtual {v2}, Lcom/bantuxiaomi/net/ApiResult;->getResult()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 979
    const/4 v3, 0x7

    iput v3, v1, Landroid/os/Message;->what:I

    .line 984
    :goto_0
    iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 985
    iget-object v3, p0, Lcom/bantuxiaomi/net/Connect$3;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v3}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 999
    .end local v0    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v1    # "msg":Landroid/os/Message;
    .end local v2    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :cond_0
    :goto_1
    return-void

    .line 981
    .restart local v0    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .restart local v1    # "msg":Landroid/os/Message;
    .restart local v2    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :cond_1
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->d()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "crash failed getError:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/bantuxiaomi/net/ApiResult;->getError()Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 982
    const/16 v3, 0x8

    iput v3, v1, Landroid/os/Message;->what:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 988
    .end local v0    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v1    # "msg":Landroid/os/Message;
    .end local v2    # "result":Lcom/bantuxiaomi/net/ApiResult;, "Lcom/bantuxiaomi/net/ApiResult<Lorg/json/JSONObject;>;"
    :catch_0
    move-exception v3

    invoke-static {v3}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 990
    iget-object v3, p0, Lcom/bantuxiaomi/net/Connect$3;->k:Lcom/bantuxiaomi/notifier/h;

    if-eqz v3, :cond_0

    .line 991
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 992
    .restart local v0    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v3, "notifier"

    iget-object v4, p0, Lcom/bantuxiaomi/net/Connect$3;->k:Lcom/bantuxiaomi/notifier/h;

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 993
    iget-object v3, p0, Lcom/bantuxiaomi/net/Connect$3;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v3}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    .line 994
    .restart local v1    # "msg":Landroid/os/Message;
    iput v14, v1, Landroid/os/Message;->what:I

    .line 995
    iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 996
    iget-object v3, p0, Lcom/bantuxiaomi/net/Connect$3;->a:Lcom/bantuxiaomi/net/Connect;

    invoke-static {v3}, Lcom/bantuxiaomi/net/Connect;->b(Lcom/bantuxiaomi/net/Connect;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_1
.end method
