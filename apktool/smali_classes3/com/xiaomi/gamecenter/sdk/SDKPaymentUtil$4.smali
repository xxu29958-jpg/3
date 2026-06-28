.class public Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil;->a(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Landroid/app/Activity;

.field final synthetic b:Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

.field final synthetic c:Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$4;->a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$4;->b:Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$4;->c:Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    const-string v0, "EVENT_PAY"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$4;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x163

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v2

    iget-boolean v2, v2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a()Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    move-result-object v2

    const-string v4, "MIUI"

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->name()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "ColorOS"

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, v3, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$4;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->a(Landroid/app/Activity;)Z

    :cond_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v2

    const/16 v4, -0x4653

    :try_start_0
    iget-object v5, v3, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$4;->b:Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;->isValid()Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v2, v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->setTouch(Z)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil;->a()V

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$4;->c:Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;

    invoke-interface {v0, v4}, Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;->finishPayProcess(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v2, v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->setTouch(Z)V

    return-void

    :cond_2
    :try_start_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->b()I

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v2, v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->setTouch(Z)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil;->a()V

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$4;->c:Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;

    invoke-interface {v0, v4}, Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;->finishPayProcess(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v2, v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->setTouch(Z)V

    return-void

    :cond_3
    :try_start_2
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKConnection;->d()Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;

    move-result-object v5

    iget-object v6, v3, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$4;->b:Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getVersion()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    invoke-interface {v5, v6, v7, v8}, Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;->miUniPay(Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v2, v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->setTouch(Z)V

    const/16 v6, -0x4658

    if-ne v5, v6, :cond_4

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->sendToastMsg()V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil;->a()V

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$4;->c:Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;

    invoke-interface {v0, v4}, Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;->finishPayProcess(I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-virtual {v2, v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->setTouch(Z)V

    return-void

    :cond_4
    :try_start_3
    iget-object v6, v3, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$4;->a:Landroid/app/Activity;

    invoke-virtual {v2, v6, v5}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->checkUserChanged(Landroid/app/Activity;I)Z

    move-result v6

    if-nez v6, :cond_6

    if-nez v5, :cond_5

    new-instance v6, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v6}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v7, 0x99

    invoke-virtual {v6, v7}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v6

    invoke-virtual {v6, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->eventType(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v6

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v6

    invoke-static {v6}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    new-instance v6, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v6}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v7, 0xc13

    invoke-virtual {v6, v7}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v6

    invoke-virtual {v6, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->eventType(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->b()V

    goto :goto_0

    :cond_5
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil;->a()V

    :goto_0
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$4;->c:Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;

    invoke-interface {v0, v5}, Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;->finishPayProcess(I)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_6
    invoke-virtual {v2, v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->setTouch(Z)V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    :try_start_4
    invoke-virtual {v2, v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->setTouch(Z)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil;->a()V

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$4;->c:Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;

    invoke-interface {v0, v4}, Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;->finishPayProcess(I)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    :goto_1
    invoke-virtual {v2, v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->setTouch(Z)V

    throw v0

    :catch_1
    :goto_2
    invoke-virtual {v2, v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->setTouch(Z)V

    return-void
.end method
