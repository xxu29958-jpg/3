.class final Lcom/bantuxiaomi/apiadapter/channel/check/z$1;
.super Ljava/lang/Object;
.source "ToolBar.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/z;->d()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field a:F

.field b:F

.field final synthetic c:Lcom/bantuxiaomi/apiadapter/channel/check/z;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/channel/check/z;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$1;->c:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 95
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$1;->c:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iput v1, v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->a:F

    .line 96
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$1;->c:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    const/high16 v2, 0x41c80000    # 25.0f

    sub-float/2addr v1, v2

    iput v1, v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->b:F

    .line 97
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 113
    :goto_0
    const/4 v0, 0x0

    return v0

    .line 100
    :pswitch_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$1;->a:F

    .line 101
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$1;->b:F

    goto :goto_0

    .line 105
    :pswitch_1
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$1;->c:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->a(Lcom/bantuxiaomi/apiadapter/channel/check/z;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$1;->c:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    iget v1, v1, Lcom/bantuxiaomi/apiadapter/channel/check/z;->a:F

    iget v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$1;->a:F

    sub-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 106
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$1;->c:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->a(Lcom/bantuxiaomi/apiadapter/channel/check/z;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$1;->c:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    iget v1, v1, Lcom/bantuxiaomi/apiadapter/channel/check/z;->b:F

    iget v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$1;->b:F

    sub-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 107
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$1;->c:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->b(Lcom/bantuxiaomi/apiadapter/channel/check/z;)Landroid/view/WindowManager;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$1;->c:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->c(Lcom/bantuxiaomi/apiadapter/channel/check/z;)Landroid/widget/LinearLayout;

    move-result-object v1

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$1;->c:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    invoke-static {v2}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->a(Lcom/bantuxiaomi/apiadapter/channel/check/z;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 110
    :pswitch_2
    const/4 v0, 0x0

    iput v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$1;->b:F

    iput v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$1;->a:F

    goto :goto_0

    .line 97
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
