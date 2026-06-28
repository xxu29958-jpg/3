.class public Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;
    }
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

.field private static f:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Landroid/view/View;

.field private c:Landroid/widget/FrameLayout;

.field private d:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;

.field private e:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;

.field private g:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/a;


# direct methods
.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->e:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$1;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$1;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->g:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/a;

    return-void
.end method

.method public static a()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x614

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;

    return-object v0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->f:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;

    if-nez v0, :cond_2

    const-class v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->f:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;

    if-nez v0, :cond_1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->f:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;

    :cond_1
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_2
    :goto_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->f:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;

    return-object v0
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x61c

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->d()V

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;

    aput-object v0, v6, v2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x61b

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->b(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;)V

    return-void
.end method

.method static synthetic b(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;)Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->e:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;

    return-object p0
.end method

.method private b(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x619

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->c:Landroid/widget/FrameLayout;

    if-nez v0, :cond_1

    :goto_0
    return-void

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->d:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;

    if-nez v0, :cond_2

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;-><init>(Landroid/content/Context;)V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->d:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->g:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/a;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->setMiMsgListener(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/a;)V

    :cond_2
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->d:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/e;->a(Landroid/view/View;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->c:Landroid/widget/FrameLayout;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->d:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->d:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->setMessagInfo(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;)V

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/report/MiFloatDataReport;->a(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic c(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->a:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic d(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;)Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->d:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;

    return-object p0
.end method

.method private d()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x61a

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->d:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/e;->a(Landroid/view/View;)V

    const/4 v0, 0x0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->d:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;

    return-void
.end method

.method static synthetic e(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;)Landroid/widget/FrameLayout;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->c:Landroid/widget/FrameLayout;

    return-object p0
.end method


# virtual methods
.method public a(Landroid/app/Activity;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/app/Activity;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x615

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->c:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->d:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/e;->a(Landroid/view/View;)V

    :cond_1
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->b:Landroid/view/View;

    const v0, 0x1020002

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->c:Landroid/widget/FrameLayout;

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->d:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;

    if-eqz p1, :cond_2

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->isIsLoggedIn()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->b()V

    :cond_2
    :goto_0
    return-void
.end method

.method public a(Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->a:Landroid/content/Context;

    return-void
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x617

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    :goto_0
    return-void

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->e:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;->removeMessages(I)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->e:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;

    invoke-virtual {v0, v1, p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public b()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x616

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->c:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$2;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$2;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public c()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x618

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager;->e:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;

    const/16 v1, 0x3e9

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgManager$MiMsgHandler;->sendEmptyMessage(I)Z

    return-void
.end method
