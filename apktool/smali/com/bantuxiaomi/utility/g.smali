.class public final Lcom/bantuxiaomi/utility/g;
.super Ljava/lang/Object;
.source "DialogHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bantuxiaomi/utility/g$a;
    }
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private b(Landroid/content/Context;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 51
    iput-object p1, p0, Lcom/bantuxiaomi/utility/g;->a:Landroid/content/Context;

    .line 52
    :try_start_0
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/bantuxiaomi/utility/g;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/bantuxiaomi/utility/g;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "qk_game_style_loading"

    const-string v4, "style"

    iget-object v5, p0, Lcom/bantuxiaomi/utility/g;->a:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    iget-object v0, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    iget-object v0, p0, Lcom/bantuxiaomi/utility/g;->a:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/utility/g;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "qk_game_view_loading"

    const-string v3, "layout"

    iget-object v4, p0, Lcom/bantuxiaomi/utility/g;->a:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    iget-object v0, p0, Lcom/bantuxiaomi/utility/g;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "qk_img_loading"

    const-string v3, "id"

    iget-object v4, p0, Lcom/bantuxiaomi/utility/g;->a:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    invoke-virtual {v2, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setCancelable(Z)V

    iget-object v1, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    new-instance v2, Lcom/bantuxiaomi/utility/g$1;

    invoke-direct {v2, p0, v0}, Lcom/bantuxiaomi/utility/g$1;-><init>(Lcom/bantuxiaomi/utility/g;Landroid/widget/ImageView;)V

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 53
    :goto_0
    return-void

    .line 52
    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public static c()Lcom/bantuxiaomi/utility/g;
    .locals 1

    .prologue
    .line 100
    invoke-static {}, Lcom/bantuxiaomi/utility/g$a;->a()Lcom/bantuxiaomi/utility/g;

    move-result-object v0

    return-object v0
.end method

.method private d()V
    .locals 8

    .prologue
    .line 24
    :try_start_0
    new-instance v2, Landroid/app/Dialog;

    iget-object v3, p0, Lcom/bantuxiaomi/utility/g;->a:Landroid/content/Context;

    iget-object v4, p0, Lcom/bantuxiaomi/utility/g;->a:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v5, "qk_game_style_loading"

    const-string v6, "style"

    iget-object v7, p0, Lcom/bantuxiaomi/utility/g;->a:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v6, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v2, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    .line 25
    iget-object v2, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 27
    iget-object v2, p0, Lcom/bantuxiaomi/utility/g;->a:Landroid/content/Context;

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    .line 28
    iget-object v3, p0, Lcom/bantuxiaomi/utility/g;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "qk_game_view_loading"

    const-string v5, "layout"

    iget-object v6, p0, Lcom/bantuxiaomi/utility/g;->a:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 29
    const/4 v4, 0x0

    .line 28
    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 30
    .local v1, "loadRootView":Landroid/view/View;
    iget-object v2, p0, Lcom/bantuxiaomi/utility/g;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "qk_img_loading"

    const-string v4, "id"

    .line 31
    iget-object v5, p0, Lcom/bantuxiaomi/utility/g;->a:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 30
    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 33
    .local v0, "imgLoading":Landroid/widget/ImageView;
    iget-object v2, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    invoke-virtual {v2, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 35
    iget-object v2, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 37
    iget-object v2, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    new-instance v3, Lcom/bantuxiaomi/utility/g$1;

    invoke-direct {v3, p0, v0}, Lcom/bantuxiaomi/utility/g$1;-><init>(Lcom/bantuxiaomi/utility/g;Landroid/widget/ImageView;)V

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 48
    .end local v0    # "imgLoading":Landroid/widget/ImageView;
    .end local v1    # "loadRootView":Landroid/view/View;
    :goto_0
    return-void

    .line 46
    :catch_0
    move-exception v2

    invoke-static {v2}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_0
.end method


# virtual methods
.method public final a()V
    .locals 1

    .prologue
    .line 57
    :try_start_0
    iget-object v0, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 58
    iget-object v0, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 60
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    .line 61
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/utility/g;->a:Landroid/content/Context;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 65
    :goto_0
    return-void

    .line 63
    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public final a(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 68
    iget-object v0, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    if-nez v0, :cond_0

    .line 69
    invoke-direct {p0, p1}, Lcom/bantuxiaomi/utility/g;->b(Landroid/content/Context;)V

    .line 71
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/utility/g;->a:Landroid/content/Context;

    if-eq v0, p1, :cond_2

    .line 72
    iget-object v0, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 73
    iget-object v0, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 74
    :cond_1
    invoke-direct {p0, p1}, Lcom/bantuxiaomi/utility/g;->b(Landroid/content/Context;)V

    .line 79
    :cond_2
    iget-object v0, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_3

    .line 81
    :try_start_0
    iget-object v0, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 86
    :cond_3
    :goto_0
    return-void

    .line 83
    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public final b()V
    .locals 1

    .prologue
    .line 89
    iget-object v0, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 90
    iget-object v0, p0, Lcom/bantuxiaomi/utility/g;->b:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 92
    :cond_0
    return-void
.end method
