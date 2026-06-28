.class public Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;->a(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x1c9

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " go foreground"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MiAntiSDK"

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->a()Lcom/xiaomi/gamecenter/sdk/anti/core/b;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp$1;->a:Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/anti/core/SDKAppStateChangeWatcherImp;->b:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-interface {v0, v3, v1}, Lcom/xiaomi/gamecenter/sdk/anti/core/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
