.class public Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "NoticeHandler"
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field a:Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

.field b:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;


# direct methods
.method public constructor <init>(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->a:Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->b:Ljava/util/Queue;

    return-void
.end method


# virtual methods
.method public a(Ljava/util/Queue;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Queue<",
            "Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/util/Queue;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3e3

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->a(Ljava/util/Queue;Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;)V

    return-void
.end method

.method public a(Ljava/util/Queue;Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Queue<",
            "Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;",
            ">;",
            "Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/util/Queue;

    aput-object v0, v6, v2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3e2

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "postToShowNotice : "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x3e8

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz p2, :cond_1

    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "current.config"

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    :cond_1
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/os/Message;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3e1

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "currentActivity "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->a(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->a(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/a;

    move-result-object p1

    if-eqz p1, :cond_8

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/notice/a;->c()V

    return-void

    :cond_1
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->a:Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    if-eqz p1, :cond_8

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->b:Ljava/util/Queue;

    if-eqz v0, :cond_8

    invoke-virtual {p0, v0, p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->a(Ljava/util/Queue;Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;)V

    return-void

    :pswitch_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/DialogUtils;->a()V

    return-void

    :pswitch_2
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "handler : "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-nez v0, :cond_2

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/a;

    move-result-object p1

    if-eqz p1, :cond_8

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/notice/a;->c()V

    return-void

    :cond_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/util/Queue;

    if-nez v0, :cond_3

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/a;

    move-result-object p1

    if-eqz p1, :cond_8

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/notice/a;->c()V

    return-void

    :cond_3
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "current.config"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    if-nez p1, :cond_4

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    :cond_4
    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->a:Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->b:Ljava/util/Queue;

    if-nez p1, :cond_5

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/a;

    move-result-object p1

    if-eqz p1, :cond_8

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/notice/a;->c()V

    return-void

    :cond_5
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->a(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/NoticeHelper;->a()Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/NoticeHelper;

    move-result-object v3

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/NoticeHelper;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "show notice queue: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v3, :cond_6

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->a(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Landroid/app/Activity;

    move-result-object v3

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->c(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    move-result-object v4

    new-instance v5, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler$1;

    invoke-direct {v5, p0, v1, v0}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler$1;-><init>(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;Ljava/lang/String;Ljava/util/Queue;)V

    invoke-static {v3, p1, v4, v5}, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/DialogUtils;->a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;)V

    return-void

    :cond_6
    invoke-interface {v0}, Ljava/util/Queue;->size()I

    move-result p1

    if-lez p1, :cond_7

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->a(Ljava/util/Queue;)V

    return-void

    :cond_7
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/a;

    move-result-object p1

    if-eqz p1, :cond_8

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/notice/a;->b()V

    :cond_8
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x3e8
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
