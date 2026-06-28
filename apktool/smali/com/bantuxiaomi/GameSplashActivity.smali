.class public abstract Lcom/bantuxiaomi/GameSplashActivity;
.super Landroid/app/Activity;
.source "QuickSdkSplashActivity.java"


# instance fields
.field private a:Landroid/widget/ImageView;

.field private b:Z

.field private c:Landroid/widget/RelativeLayout;

.field private d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 32
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/GameSplashActivity;->d:Ljava/util/List;

    .line 34
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bantuxiaomi/GameSplashActivity;->b:Z

    .line 35
    return-void
.end method

.method static synthetic a(Lcom/bantuxiaomi/GameSplashActivity;)Landroid/widget/RelativeLayout;
    .locals 1

    .prologue
    .line 29
    iget-object v0, p0, Lcom/bantuxiaomi/GameSplashActivity;->c:Landroid/widget/RelativeLayout;

    return-object v0
.end method

.method private a()V
    .locals 5

    .prologue
    const/4 v4, -0x1

    .line 75
    new-instance v2, Landroid/widget/RelativeLayout;

    invoke-direct {v2, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/bantuxiaomi/GameSplashActivity;->c:Landroid/widget/RelativeLayout;

    .line 76
    iget-object v2, p0, Lcom/bantuxiaomi/GameSplashActivity;->c:Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Lcom/bantuxiaomi/GameSplashActivity;->getBackgroundColor()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 77
    iget-object v2, p0, Lcom/bantuxiaomi/GameSplashActivity;->c:Landroid/widget/RelativeLayout;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 78
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 79
    .local v0, "layoutparams":Landroid/widget/RelativeLayout$LayoutParams;
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/bantuxiaomi/GameSplashActivity;->a:Landroid/widget/ImageView;

    .line 80
    iget-object v2, p0, Lcom/bantuxiaomi/GameSplashActivity;->a:Landroid/widget/ImageView;

    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 81
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 82
    .local v1, "layoutparams1":Landroid/widget/RelativeLayout$LayoutParams;
    iget-object v2, p0, Lcom/bantuxiaomi/GameSplashActivity;->c:Landroid/widget/RelativeLayout;

    iget-object v3, p0, Lcom/bantuxiaomi/GameSplashActivity;->a:Landroid/widget/ImageView;

    invoke-virtual {v2, v3, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    iget-object v2, p0, Lcom/bantuxiaomi/GameSplashActivity;->c:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v2, v0}, Lcom/bantuxiaomi/GameSplashActivity;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 84
    return-void
.end method

.method private a(I)V
    .locals 8
    .param p1, "index"    # I

    .prologue
    const-wide/16 v6, 0x1f4

    const/4 v5, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    .line 101
    iget-object v1, p0, Lcom/bantuxiaomi/GameSplashActivity;->d:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-le v1, p1, :cond_1

    .line 102
    iget-boolean v1, p0, Lcom/bantuxiaomi/GameSplashActivity;->b:Z

    if-eqz v1, :cond_0

    .line 134
    :goto_0
    return-void

    .line 105
    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/bantuxiaomi/GameSplashActivity;->b:Z

    .line 106
    iget-object v2, p0, Lcom/bantuxiaomi/GameSplashActivity;->a:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/bantuxiaomi/GameSplashActivity;->d:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 107
    new-instance v1, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v1, v3, v4}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/view/animation/AlphaAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    invoke-virtual {v1, v6, v7}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    new-instance v2, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v2, v4, v3}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    new-instance v3, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v2, v3}, Landroid/view/animation/AlphaAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    const-wide/16 v3, 0x5dc

    invoke-virtual {v2, v3, v4}, Landroid/view/animation/AlphaAnimation;->setStartOffset(J)V

    invoke-virtual {v2, v6, v7}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    new-instance v0, Landroid/view/animation/AnimationSet;

    invoke-direct {v0, v5}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    invoke-virtual {v0, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 108
    .local v0, "animation":Landroid/view/animation/Animation;
    new-instance v1, Lcom/bantuxiaomi/GameSplashActivity$1;

    invoke-direct {v1, p0, p1}, Lcom/bantuxiaomi/GameSplashActivity$1;-><init>(Lcom/bantuxiaomi/GameSplashActivity;I)V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 128
    iget-object v1, p0, Lcom/bantuxiaomi/GameSplashActivity;->c:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 129
    iget-object v1, p0, Lcom/bantuxiaomi/GameSplashActivity;->c:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v5}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_0

    .line 133
    .end local v0    # "animation":Landroid/view/animation/Animation;
    :cond_1
    invoke-virtual {p0}, Lcom/bantuxiaomi/GameSplashActivity;->onSplashStop()V

    goto :goto_0
.end method

.method static synthetic a(Lcom/bantuxiaomi/GameSplashActivity;I)V
    .locals 0

    .prologue
    .line 100
    invoke-direct {p0, p1}, Lcom/bantuxiaomi/GameSplashActivity;->a(I)V

    return-void
.end method

.method private static b()Landroid/view/animation/Animation;
    .locals 8

    .prologue
    const-wide/16 v6, 0x1f4

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    .line 87
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v0, v4, v5}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 88
    .local v0, "animation":Landroid/view/animation/AlphaAnimation;
    new-instance v3, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v3}, Landroid/view/animation/AlphaAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 89
    invoke-virtual {v0, v6, v7}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 90
    new-instance v2, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v2, v5, v4}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 91
    .local v2, "aplhaanimation":Landroid/view/animation/AlphaAnimation;
    new-instance v3, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v2, v3}, Landroid/view/animation/AlphaAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 92
    const-wide/16 v3, 0x5dc

    invoke-virtual {v2, v3, v4}, Landroid/view/animation/AlphaAnimation;->setStartOffset(J)V

    .line 93
    invoke-virtual {v2, v6, v7}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 94
    new-instance v1, Landroid/view/animation/AnimationSet;

    const/4 v3, 0x0

    invoke-direct {v1, v3}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 95
    .local v1, "animationset":Landroid/view/animation/AnimationSet;
    invoke-virtual {v1, v0}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 96
    invoke-virtual {v1, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 97
    return-object v1
.end method

.method static synthetic b(Lcom/bantuxiaomi/GameSplashActivity;)V
    .locals 1

    .prologue
    .line 28
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bantuxiaomi/GameSplashActivity;->b:Z

    return-void
.end method

.method private c()V
    .locals 4

    .prologue
    const/4 v3, -0x1

    .line 153
    new-instance v0, Landroid/widget/RelativeLayout;

    invoke-direct {v0, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/GameSplashActivity;->c:Landroid/widget/RelativeLayout;

    iget-object v0, p0, Lcom/bantuxiaomi/GameSplashActivity;->c:Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Lcom/bantuxiaomi/GameSplashActivity;->getBackgroundColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/GameSplashActivity;->c:Landroid/widget/RelativeLayout;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/bantuxiaomi/GameSplashActivity;->a:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/bantuxiaomi/GameSplashActivity;->a:Landroid/widget/ImageView;

    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget-object v2, p0, Lcom/bantuxiaomi/GameSplashActivity;->c:Landroid/widget/RelativeLayout;

    iget-object v3, p0, Lcom/bantuxiaomi/GameSplashActivity;->a:Landroid/widget/ImageView;

    invoke-virtual {v2, v3, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/bantuxiaomi/GameSplashActivity;->c:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v1, v0}, Lcom/bantuxiaomi/GameSplashActivity;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/bantuxiaomi/GameSplashActivity;->a(I)V

    .line 155
    return-void
.end method


# virtual methods
.method public abstract getBackgroundColor()I
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .prologue
    .line 158
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 159
    invoke-virtual {p0}, Lcom/bantuxiaomi/GameSplashActivity;->startSplash()V

    .line 160
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/16 v1, 0x400

    const/16 v2, 0x78

    .line 38
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 39
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/GameSplashActivity;->requestWindowFeature(I)Z

    .line 40
    invoke-virtual {p0}, Lcom/bantuxiaomi/GameSplashActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 42
    const-string v0, "BaseLib"

    const-string v1, "splashActivity onCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 43
    invoke-static {}, Lcom/bantuxiaomi/Extend;->getInstance()Lcom/bantuxiaomi/Extend;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/bantuxiaomi/Extend;->isFunctionSupported(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 44
    invoke-static {}, Lcom/bantuxiaomi/Extend;->getInstance()Lcom/bantuxiaomi/Extend;

    move-result-object v0

    invoke-virtual {v0, p0, v2}, Lcom/bantuxiaomi/Extend;->callFunction(Landroid/app/Activity;I)Ljava/lang/String;

    .line 48
    :goto_0
    return-void

    .line 46
    :cond_0
    invoke-virtual {p0}, Lcom/bantuxiaomi/GameSplashActivity;->startSplash()V

    goto :goto_0
.end method

.method protected onResume()V
    .locals 0

    .prologue
    .line 149
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 150
    return-void
.end method

.method public abstract onSplashStop()V
.end method

.method public startSplash()V
    .locals 7

    .prologue
    const/4 v6, -0x1

    .line 53
    invoke-virtual {p0}, Lcom/bantuxiaomi/GameSplashActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "splash_img_0"

    const-string v4, "drawable"

    invoke-virtual {p0}, Lcom/bantuxiaomi/GameSplashActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_0

    .line 54
    invoke-virtual {p0}, Lcom/bantuxiaomi/GameSplashActivity;->onSplashStop()V

    .line 63
    :goto_0
    return-void

    .line 57
    :cond_0
    const/4 v0, 0x0

    .line 59
    .local v0, "i":I
    :goto_1
    invoke-virtual {p0}, Lcom/bantuxiaomi/GameSplashActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "splash_img_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "drawable"

    invoke-virtual {p0}, Lcom/bantuxiaomi/GameSplashActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 60
    .local v1, "id":I
    add-int/lit8 v0, v0, 0x1

    .line 61
    if-nez v1, :cond_1

    .line 62
    new-instance v2, Landroid/widget/RelativeLayout;

    invoke-direct {v2, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/bantuxiaomi/GameSplashActivity;->c:Landroid/widget/RelativeLayout;

    iget-object v2, p0, Lcom/bantuxiaomi/GameSplashActivity;->c:Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Lcom/bantuxiaomi/GameSplashActivity;->getBackgroundColor()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    iget-object v2, p0, Lcom/bantuxiaomi/GameSplashActivity;->c:Landroid/widget/RelativeLayout;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/bantuxiaomi/GameSplashActivity;->a:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/bantuxiaomi/GameSplashActivity;->a:Landroid/widget/ImageView;

    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v6, v6}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget-object v4, p0, Lcom/bantuxiaomi/GameSplashActivity;->c:Landroid/widget/RelativeLayout;

    iget-object v5, p0, Lcom/bantuxiaomi/GameSplashActivity;->a:Landroid/widget/ImageView;

    invoke-virtual {v4, v5, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, p0, Lcom/bantuxiaomi/GameSplashActivity;->c:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v3, v2}, Lcom/bantuxiaomi/GameSplashActivity;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/bantuxiaomi/GameSplashActivity;->a(I)V

    goto :goto_0

    .line 65
    :cond_1
    iget-object v2, p0, Lcom/bantuxiaomi/GameSplashActivity;->d:Ljava/util/List;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1
.end method

.method public stopSplash()V
    .locals 0

    .prologue
    .line 71
    invoke-virtual {p0}, Lcom/bantuxiaomi/GameSplashActivity;->onSplashStop()V

    .line 72
    return-void
.end method
