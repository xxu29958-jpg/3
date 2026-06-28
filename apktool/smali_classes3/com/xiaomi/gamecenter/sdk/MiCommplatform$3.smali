.class public Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->miAppExit(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/OnExitListner;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Landroid/app/Activity;

.field final synthetic b:Lcom/xiaomi/gamecenter/sdk/OnExitListner;

.field final synthetic c:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/OnExitListner;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;->c:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;->a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;->b:Lcom/xiaomi/gamecenter/sdk/OnExitListner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const-string v1, "miAppExit error:"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v2, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    const/16 v7, 0xc6

    move-object v4, p0

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a()Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    move-result-object v0

    const-string v3, "MIUI"

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->name()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "ColorOS"

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->a(Landroid/app/Activity;)Z

    :cond_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->b()I

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_3

    iget-object v0, v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;->c:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    iput-boolean v2, v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->mTouch:Z

    sput-boolean v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->IS_LOGGED_IN:Z

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    if-eqz v0, :cond_2

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v0, v3}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->setAccount(Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V

    :cond_2
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->MainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3$1;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3$1;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_3
    :try_start_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->b()I

    move-result v0

    if-nez v0, :cond_4

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->b(Z)Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    move-result-object v0

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;->appExit()I

    move-result v0

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->MainHandler:Landroid/os/Handler;

    new-instance v5, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3$2;

    invoke-direct {v5, p0, v0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3$2;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;I)V

    const-wide/16 v6, 0xc8

    invoke-virtual {v3, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_4
    sput-boolean v2, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->IS_LOGGED_IN:Z

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    if-eqz v0, :cond_5

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v0, v3}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->setAccount(Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V

    :cond_5
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->MainHandler:Landroid/os/Handler;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3$3;

    invoke-direct {v3, p0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3$3;-><init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    iget-object v0, v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;->c:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    iput-boolean v2, v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->mTouch:Z

    return-void

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    :try_start_1
    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v0, v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;->c:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    iput-boolean v2, v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->mTouch:Z

    return-void

    :goto_1
    iget-object v1, v4, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$3;->c:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    iput-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->mTouch:Z

    throw v0
.end method
