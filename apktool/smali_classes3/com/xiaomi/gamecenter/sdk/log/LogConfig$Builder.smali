.class public Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/log/LogConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# static fields
.field private static a:Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;->a:Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    const-class v7, Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x37d

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;

    return-object p0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/log/LogConfig;->a:Landroid/content/Context;

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/xiaomi/gamecenter/sdk/log/LogConfig;->f:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    sget-object p0, Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;->a:Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;

    return-object p0
.end method


# virtual methods
.method public a(Ljava/lang/Long;)Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;
    .locals 0

    sput-object p1, Lcom/xiaomi/gamecenter/sdk/log/LogConfig;->d:Ljava/lang/Long;

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;->a:Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;

    return-object p1
.end method

.method public a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;
    .locals 0

    sput-object p1, Lcom/xiaomi/gamecenter/sdk/log/LogConfig;->b:Ljava/lang/String;

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;->a:Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;

    return-object p1
.end method

.method public b(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;
    .locals 0

    sput-object p1, Lcom/xiaomi/gamecenter/sdk/log/LogConfig;->c:Ljava/lang/String;

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;->a:Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;

    return-object p1
.end method

.method public c(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;
    .locals 0

    sput-object p1, Lcom/xiaomi/gamecenter/sdk/log/LogConfig;->e:Ljava/lang/String;

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;->a:Lcom/xiaomi/gamecenter/sdk/log/LogConfig$Builder;

    return-object p1
.end method
