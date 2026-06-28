.class public Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MiMsgHandler"
.end annotation


# static fields
.field public static final a:I = 0x3e8

.field public static final b:I = 0x3e9

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic c:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;


# direct methods
.method public constructor <init>(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;->c:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/os/Message;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x620

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x3e8

    const/16 v3, 0x3e9

    if-eq v0, v1, :cond_2

    if-eq v0, v3, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;->c:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;)V

    return-void

    :cond_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v0, :cond_4

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;->c:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;

    invoke-static {v4, p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;)V

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;->getTime()I

    move-result p1

    if-lez p1, :cond_4

    invoke-virtual {p0, v3}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;->removeMessages(I)V

    mul-int/2addr p1, v1

    int-to-long v0, p1

    invoke-virtual {p0, v3, v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;->sendEmptyMessageDelayed(IJ)Z

    :cond_4
    :goto_0
    return-void
.end method
