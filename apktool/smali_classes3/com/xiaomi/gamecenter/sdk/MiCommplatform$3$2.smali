.class public Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;I)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3$2;->b:Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;

    iput p2, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3$2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3$2;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0xc8

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget v1, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3$2;->a:I

    const/16 v3, 0x2711

    if-ne v1, v3, :cond_2

    sput-boolean v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->IS_LOGGED_IN:Z

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->setAccount(Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V

    :cond_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->g()V

    :cond_2
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3$2;->b:Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;->b:Lcom/xiaomi/gamecenter/sdk/OnExitListner;

    iget v1, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3$2;->a:I

    invoke-interface {v0, v1}, Lcom/xiaomi/gamecenter/sdk/OnExitListner;->onExit(I)V

    iget v0, v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3$2;->a:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_3

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->getInstance()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->k()V

    :cond_3
    :goto_0
    return-void
.end method
