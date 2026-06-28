.class Lcom/bantuxiaomi/GameSplashActivity$1;
.super Ljava/lang/Object;
.source "QuickSdkSplashActivity.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/GameSplashActivity;->a(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/GameSplashActivity;

.field private final synthetic b:I


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/GameSplashActivity;I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/GameSplashActivity$1;->a:Lcom/bantuxiaomi/GameSplashActivity;

    iput p2, p0, Lcom/bantuxiaomi/GameSplashActivity$1;->b:I

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 2
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 112
    iget-object v0, p0, Lcom/bantuxiaomi/GameSplashActivity$1;->a:Lcom/bantuxiaomi/GameSplashActivity;

    invoke-static {v0}, Lcom/bantuxiaomi/GameSplashActivity;->a(Lcom/bantuxiaomi/GameSplashActivity;)Landroid/widget/RelativeLayout;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 113
    iget-object v0, p0, Lcom/bantuxiaomi/GameSplashActivity$1;->a:Lcom/bantuxiaomi/GameSplashActivity;

    invoke-static {v0}, Lcom/bantuxiaomi/GameSplashActivity;->b(Lcom/bantuxiaomi/GameSplashActivity;)V

    .line 114
    iget-object v0, p0, Lcom/bantuxiaomi/GameSplashActivity$1;->a:Lcom/bantuxiaomi/GameSplashActivity;

    iget v1, p0, Lcom/bantuxiaomi/GameSplashActivity$1;->b:I

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/bantuxiaomi/GameSplashActivity;->a(Lcom/bantuxiaomi/GameSplashActivity;I)V

    .line 115
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 120
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 125
    return-void
.end method
