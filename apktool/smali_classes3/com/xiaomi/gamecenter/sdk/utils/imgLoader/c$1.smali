.class public Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c$1;->b:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x824

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/d;->a()Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/d;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c$1;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c$1;->b:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->f(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/d;->a(Landroid/content/Context;Landroid/os/Handler;)V

    return-void
.end method
