.class public Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/anti/core/b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/anti/core/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/anti/core/d;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    const/4 v2, 0x1

    aput-object p2, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v8

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1bf

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    move-result-object v0

    invoke-interface {v0, v8}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;->a(Z)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->b(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    move-result-object v0

    invoke-interface {v0, v8}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;->a(Z)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/a;->a()Lcom/xiaomi/gamecenter/sdk/anti/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/a;->d()V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->d(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1$1;

    invoke-direct {v1, p0, p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1$1;-><init>(Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->b(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    move-result-object p1

    invoke-interface {p1, p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;->a(Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/a;->a()Lcom/xiaomi/gamecenter/sdk/anti/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/anti/a;->c()V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->e(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)Lcom/xiaomi/gamecenter/sdk/anti/core/a;

    move-result-object p1

    invoke-interface {p1, p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/a;->a(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->f(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->f(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;->b()Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->g()I

    move-result p1

    if-lez p1, :cond_2

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->c(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)Lcom/xiaomi/gamecenter/sdk/anti/b;

    move-result-object p1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->f(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;->a()I

    move-result v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->fromInt(I)Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->f(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;->b()Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    move-result-object v1

    invoke-interface {p1, p2, v0, v1}, Lcom/xiaomi/gamecenter/sdk/anti/b;->a(Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;)V

    goto :goto_0

    :cond_2
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;

    move-result-object p1

    invoke-interface {p1, p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/b;->a(Ljava/lang/String;)V

    :goto_0
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->d(Lcom/xiaomi/gamecenter/sdk/anti/core/d;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1$2;

    invoke-direct {v0, p0, p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/d$1$2;-><init>(Lcom/xiaomi/gamecenter/sdk/anti/core/d$1;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_3
    :goto_1
    return-void
.end method
