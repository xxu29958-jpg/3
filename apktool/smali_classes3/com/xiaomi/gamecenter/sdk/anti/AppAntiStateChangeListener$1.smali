.class public Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    return-void

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x186

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;)Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$a;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a()Lcom/xiaomi/gamecenter/sdk/anti/core/d;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/d;->a(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportLimitCache;)V

    return-void

    :cond_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->g()V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method
