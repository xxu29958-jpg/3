.class public Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->d(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/LoginType;Ljava/lang/String;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Landroid/app/Activity;

.field final synthetic b:Lcom/xiaomi/gamecenter/sdk/entry/LoginType;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:J

.field final synthetic e:Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/LoginType;Ljava/lang/String;J)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->e:Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->b:Lcom/xiaomi/gamecenter/sdk/entry/LoginType;

    iput-object p4, p0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->c:Ljava/lang/String;

    iput-wide p5, p0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->d:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 9

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x11e

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->e:Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->a:Landroid/app/Activity;

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->b:Lcom/xiaomi/gamecenter/sdk/entry/LoginType;

    iget-object v6, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->c:Ljava/lang/String;

    iget-wide v7, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->d:J

    invoke-static/range {v3 .. v8}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->a(Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/LoginType;Ljava/lang/String;J)V

    return-void
.end method

.method public b()V
    .locals 9

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x11f

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->e:Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->a:Landroid/app/Activity;

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->b:Lcom/xiaomi/gamecenter/sdk/entry/LoginType;

    iget-object v6, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->c:Ljava/lang/String;

    iget-wide v7, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->d:J

    invoke-static/range {v3 .. v8}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->a(Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/LoginType;Ljava/lang/String;J)V

    return-void
.end method

.method public c()V
    .locals 9

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x120

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->e:Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->a:Landroid/app/Activity;

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->b:Lcom/xiaomi/gamecenter/sdk/entry/LoginType;

    iget-object v6, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->c:Ljava/lang/String;

    iget-wide v7, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->d:J

    invoke-static/range {v3 .. v8}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->a(Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/LoginType;Ljava/lang/String;J)V

    return-void
.end method

.method public d()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x121

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/16 v0, -0x66

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->finishLoginProcess(ILcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V

    return-void
.end method
