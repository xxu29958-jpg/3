.class public Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;->c:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const-string v0, "ALI\u652f\u4ed8\u7ed3\u679cpayResult = "

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x2ce

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v2

    iget-boolean v2, v2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v2, "com.alipay.sdk.app.PayTask"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Landroid/app/Activity;

    aput-object v6, v5, v1

    invoke-virtual {v2, v5}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    iget-object v6, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;->c:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment;

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment;->getActivity()Landroid/app/Activity;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Object;

    aput-object v6, v7, v1

    invoke-virtual {v5, v7}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const-string v6, "pay"

    const/4 v7, 0x2

    new-array v8, v7, [Ljava/lang/Class;

    const-class v9, Ljava/lang/String;

    aput-object v9, v8, v1

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v4

    invoke-virtual {v2, v6, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iget-object v6, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;->a:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v6, v7, v1

    aput-object v8, v7, v4

    invoke-virtual {v2, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/PayResult;

    invoke-direct {v2, v1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/PayResult;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/PayResult;->a()Ljava/lang/String;

    move-result-object v1

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/PayResult;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "9000"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;->c:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1$1;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1$1;-><init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;)V

    :goto_0
    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_1
    const-string v0, "6001"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;->c:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1$2;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1$2;-><init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;)V

    goto :goto_0

    :cond_2
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;->c:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1$3;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1$3;-><init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "Exception"

    const-string v1, "\u8bf7\u6dfb\u52a0\u652f\u4ed8\u5b9d\u5b98\u65b9SDK\u76f8\u5173\u7684jar\u5305"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
