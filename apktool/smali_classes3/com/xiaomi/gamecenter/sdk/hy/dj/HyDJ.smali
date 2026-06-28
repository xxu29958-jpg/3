.class public Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;
.super Ljava/lang/Object;


# static fields
.field private static volatile c:Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private d:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;->b:Ljava/lang/String;

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;->d:Landroid/content/Context;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/http/RestClient;->a(Landroid/content/Context;)V

    return-void
.end method

.method public static a()Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x2b6

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;

    return-object v0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;->c:Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;->c:Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;

    return-object v0

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "please HyDJ.init() in application before use this method"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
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

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v5

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x2b5

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;->c:Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;

    if-nez v0, :cond_1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;

    invoke-direct {v0, p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;->c:Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public a(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/Purchase;Lcom/xiaomi/gamecenter/sdk/hy/dj/a;)V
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

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/app/Activity;

    aput-object v0, v6, v2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/Purchase;

    aput-object v0, v6, v8

    const-class v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/a;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x2b7

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDjActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;

    invoke-direct {v1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;-><init>()V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;->a:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;->a(Ljava/lang/String;)V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;->b:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;->b(Ljava/lang/String;)V

    invoke-static {p3}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/CallModel;->a(Lcom/xiaomi/gamecenter/sdk/hy/dj/a;)J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;->a(J)V

    invoke-virtual {v1, v8}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;->a(I)V

    new-instance p3, Landroid/os/Bundle;

    invoke-direct {p3}, Landroid/os/Bundle;-><init>()V

    const-string v3, "_appinfo"

    invoke-virtual {p3, v3, v1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    const-string v1, "_purchase"

    invoke-virtual {p3, v1, p2}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    const-string p2, "_bundle"

    invoke-virtual {v0, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public b(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/Purchase;Lcom/xiaomi/gamecenter/sdk/hy/dj/a;)V
    .locals 9

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const/4 v8, 0x2

    aput-object p3, v1, v8

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/app/Activity;

    aput-object v0, v6, v2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/Purchase;

    aput-object v0, v6, v4

    const-class v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/a;

    aput-object v0, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x2b8

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDjActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;

    invoke-direct {v1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;-><init>()V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;->a:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;->a(Ljava/lang/String;)V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;->b:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;->b(Ljava/lang/String;)V

    invoke-static {p3}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/CallModel;->a(Lcom/xiaomi/gamecenter/sdk/hy/dj/a;)J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;->a(J)V

    invoke-virtual {v1, v8}, Lcom/xiaomi/gamecenter/sdk/hy/dj/model/AppInfo;->a(I)V

    new-instance p3, Landroid/os/Bundle;

    invoke-direct {p3}, Landroid/os/Bundle;-><init>()V

    const-string v3, "_appinfo"

    invoke-virtual {p3, v3, v1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    const-string v1, "_purchase"

    invoke-virtual {p3, v1, p2}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    const-string p2, "_bundle"

    invoke-virtual {v0, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
