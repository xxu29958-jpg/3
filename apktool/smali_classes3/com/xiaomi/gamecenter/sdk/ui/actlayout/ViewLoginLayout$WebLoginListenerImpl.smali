.class public Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/web/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "WebLoginListenerImpl"
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field a:Lcom/xiaomi/gamecenter/sdk/ui/b;

.field b:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

.field c:I

.field final synthetic d:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;


# direct methods
.method public constructor <init>(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;Lcom/xiaomi/gamecenter/sdk/ui/b;Lcom/xiaomi/gamecenter/sdk/utils/AccountType;I)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->d:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->a:Lcom/xiaomi/gamecenter/sdk/ui/b;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->b:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    iput p4, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->c:I

    return-void
.end method


# virtual methods
.method public a()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x54b

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->d:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->a(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->d:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->a(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->d:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->a(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;)Landroid/os/Handler;

    move-result-object v1

    const/16 v3, 0x4e22

    invoke-virtual {v1, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x549

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WebLoginListenerImpl onError:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MiGameSDK"

    invoke-static {v0, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->d:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->a(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;)Landroid/os/Handler;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->d:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->a(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->d:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->a(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;)Landroid/os/Handler;

    move-result-object v0

    const v1, 0x9c40

    const-string v3, "\u7b2c\u4e09\u65b9\u767b\u5f55\u51fa\u73b0\u5f02\u5e38"

    invoke-virtual {v0, v1, v3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_1
    sget-object p1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_QQ:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->b:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    if-ne p1, v0, :cond_2

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0xfb6

    :goto_0
    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    goto :goto_1

    :cond_2
    sget-object p1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_MI:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->b:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    if-ne p1, v0, :cond_3

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0xfb4

    goto :goto_0

    :cond_3
    :goto_1
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->d:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$ActionResult;->ACTION_OK:Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$ActionResult;

    const/16 v1, -0x66

    invoke-static {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->a(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$ActionResult;I)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->d:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->b(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->a(Landroid/content/Context;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 12

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const/4 v4, 0x2

    aput-object p3, v1, v4

    const/4 v5, 0x3

    aput-object p4, v1, v5

    move v6, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v0, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v0, v2

    aput-object v7, v0, v6

    aput-object v7, v0, v4

    aput-object v7, v0, v5

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x54c

    move-object v2, p0

    move-object v6, v0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "MiGameSDK"

    const-string v1, "WebLoginListenerImpl onSuccess"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->d:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->a(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->d:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->a(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->d:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->a(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;)Landroid/os/Handler;

    move-result-object v1

    const/16 v3, 0x4e21

    const-string v4, "\u6b63\u5728\u767b\u5f55..."

    invoke-virtual {v1, v3, v4}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_1
    new-instance v3, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;

    iget v4, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->c:I

    const/4 v10, 0x0

    iget-object v11, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->b:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    const/4 v6, 0x0

    move-object v8, p1

    move-object v9, p2

    move-object v5, p3

    move-object/from16 v7, p4

    invoke-direct/range {v3 .. v11}, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/xiaomi/gamecenter/sdk/utils/AccountType;)V

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_QQ:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    iget-object p2, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->b:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    if-ne p1, p2, :cond_2

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 p2, 0x819

    :goto_0
    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    goto :goto_1

    :cond_2
    sget-object p1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_MI:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    iget-object p2, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->b:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    if-ne p1, p2, :cond_3

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 p2, 0x816

    goto :goto_0

    :cond_3
    :goto_1
    new-instance p1, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;

    iget-object p2, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->d:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object p3, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->a:Lcom/xiaomi/gamecenter/sdk/ui/b;

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->d:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->d(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;)Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    move-result-object v0

    invoke-direct {p1, p2, p3, v3, v0}, Lcom/xiaomi/gamecenter/sdk/milink/LoginForSDK;-><init>(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/ui/b;Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$OAuthResultEvent;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x54a

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WebLoginListenerImpl onCancel:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MiGameSDK"

    invoke-static {v0, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_QQ:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->b:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    if-ne p1, v0, :cond_1

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0xe

    :goto_0
    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    goto :goto_1

    :cond_1
    sget-object p1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_MI:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->b:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    if-ne p1, v0, :cond_2

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0xf

    goto :goto_0

    :cond_2
    :goto_1
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout$WebLoginListenerImpl;->d:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;->c(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewLoginLayout;)V

    return-void
.end method
