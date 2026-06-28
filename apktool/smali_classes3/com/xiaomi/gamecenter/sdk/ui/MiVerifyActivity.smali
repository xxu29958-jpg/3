.class public Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;
.super Landroid/app/Activity;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private a()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4d3

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;->a()Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;->e()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity$3;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity$3;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x4d4

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->a()V

    return-void
.end method

.method static synthetic b(Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->a:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic c(Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->c:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic d(Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->d:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic e(Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->e:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public onBackPressed()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4d2

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "visitorNoTimeLeft"

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->f:Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->d()Landroid/view/View$OnKeyListener;

    move-result-object v0

    if-eqz v0, :cond_2

    new-instance v0, Landroid/view/KeyEvent;

    const/4 v1, 0x1

    const/4 v3, 0x4

    invoke-direct {v0, v1, v3}, Landroid/view/KeyEvent;-><init>(II)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->f:Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->d()Landroid/view/View$OnKeyListener;

    move-result-object v1

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->f:Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->getView()Landroid/view/View;

    move-result-object v4

    invoke-interface {v1, v4, v3, v0}, Landroid/view/View$OnKeyListener;->onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/os/Bundle;

    aput-object v0, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4d1

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "_bundle_info"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    if-nez p1, :cond_4

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    const-string v0, "MiVerifyActivity\u62c9\u8d77\u53c2\u6570\u9519\u8bef"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->a()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->a()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/OnRealNameVerifyProcessListener;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/xiaomi/gamecenter/sdk/OnRealNameVerifyProcessListener;->onFailure()V

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->b()V

    :cond_3
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->finish()V

    return-void

    :cond_4
    const-string v0, "_actionType"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->a:Ljava/lang/String;

    const-string v0, "from"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->b:Ljava/lang/String;

    const-string v0, "_uId"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->c:Ljava/lang/String;

    const-string v0, "_session"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->d:Ljava/lang/String;

    const-string v0, "_openId"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->e:Ljava/lang/String;

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const-string v1, "verifyTask"

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->b:Ljava/lang/String;

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    const v1, -0xbbbbbc

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const v1, 0x3f19999a    # 0.6f

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    goto :goto_1

    :cond_5
    invoke-virtual {v0, v8}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    :goto_1
    new-instance v1, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity$1;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity$1;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->setContentView(Landroid/view/View;)V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;-><init>()V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->f:Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->setArguments(Landroid/os/Bundle;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->f:Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity$2;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity$2;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;)V

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;->a(Lcom/xiaomi/gamecenter/sdk/web/b;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object p1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/MiVerifyActivity;->f:Lcom/xiaomi/gamecenter/sdk/web/VerifyIDWebFragment;

    const-string v1, "VerifyWebView"

    const v3, 0x1020002

    invoke-virtual {p1, v3, v0, v1}, Landroid/app/FragmentTransaction;->add(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I

    return-void
.end method
