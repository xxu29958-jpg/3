.class public Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener$a;
    }
.end annotation


# static fields
.field public static final a:I = 0x3e8

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect; = null

.field private static final d:Ljava/lang/String; = "SoftKeyBoardListener"


# instance fields
.field b:I

.field c:I

.field private e:Landroid/view/View;

.field private f:Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener$a;


# direct methods
.method public static synthetic $r8$lambda$3CDHqeQwUGfJM-kx_Zuu_gSHWHY(Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;)V
    .locals 0

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->b()V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->e:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->c:I

    iget-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->e:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener$$ExternalSyntheticLambda0;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method private a()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x503

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->e:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->e:Landroid/view/View;

    invoke-virtual {v3, v1}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onKeyboardLayoutChanged: start "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "  :  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->b:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SoftKeyBoardListener"

    invoke-static {v4, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->b:I

    if-nez v3, :cond_1

    iput v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->b:I

    const-string v0, "rootViewVisibleHeight == 0, returned"

    invoke-static {v4, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    if-ne v3, v1, :cond_2

    const-string v0, "\u89c6\u56fe\u663e\u793a\u9ad8\u5ea6\u6ca1\u6709\u53d8\u5316, returned"

    invoke-static {v4, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    sub-int v5, v3, v1

    const-string v6, "\u5c4f\u5e55\u65b9\u5411\u53d1\u751f\u53d8\u5316, returned"

    const/16 v7, 0x12c

    if-le v5, v7, :cond_5

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->c:I

    if-eq v0, v3, :cond_3

    iput v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->c:I

    iput v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->b:I

    invoke-static {v4, v6}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3
    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->f:Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener$a;

    if-eqz v3, :cond_4

    const-string v3, "keyBoardShow"

    invoke-static {v4, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->f:Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener$a;

    iget v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->b:I

    sub-int/2addr v4, v1

    invoke-interface {v3, v4}, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener$a;->a(I)V

    :cond_4
    iput v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->c:I

    iput v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->b:I

    return-void

    :cond_5
    sub-int v3, v1, v3

    if-le v3, v7, :cond_8

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->c:I

    if-eq v0, v3, :cond_6

    iput v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->c:I

    iput v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->b:I

    invoke-static {v4, v6}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_6
    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->f:Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener$a;

    if-eqz v3, :cond_7

    const-string v3, "keyBoardHide"

    invoke-static {v4, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->f:Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener$a;

    iget v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->b:I

    sub-int v4, v1, v4

    invoke-interface {v3, v4}, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener$a;->b(I)V

    :cond_7
    iput v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->c:I

    iput v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->b:I

    :cond_8
    :goto_0
    return-void
.end method

.method public static a(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener$a;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/app/Activity;

    aput-object v0, v6, v2

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener$a;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x504

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;-><init>(Landroid/app/Activity;)V

    invoke-direct {v0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->a(Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener$a;)V

    return-void
.end method

.method private a(Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener$a;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->f:Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener$a;

    return-void
.end method

.method private synthetic b()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x506

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->a()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/os/Message;

    aput-object v0, v6, v8

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x505

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    if-eqz p1, :cond_1

    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_1

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/SoftKeyBoardListener;->a()V

    :cond_1
    return v8
.end method
