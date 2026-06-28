.class final Lcom/bantuxiaomi/apiadapter/channel/check/d$1;
.super Ljava/lang/Object;
.source "ToolBarButton.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/d;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/channel/check/d;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/channel/check/d;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/d;

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "arg0"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 78
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/d;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    invoke-static {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a(Lcom/bantuxiaomi/apiadapter/channel/check/d;I)V

    .line 80
    const/4 v0, 0x1

    return v0
.end method
