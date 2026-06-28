.class public Lcom/xiaomi/gamecenter/sdk/anti/core/d$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;->a(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1$1;->b:Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1$1;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1c0

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1$1;->b:Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->c(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)Lcom/xiaomi/gamecenter/sdk/anti/b;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1$1;->a:Ljava/lang/String;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_APP_BACKGROUND:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    new-instance v4, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1$1;->a:Ljava/lang/String;

    invoke-direct {v4, v5}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1, v3, v4}, Lcom/xiaomi/gamecenter/sdk/anti/b;->a(Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;)V

    return-void
.end method
