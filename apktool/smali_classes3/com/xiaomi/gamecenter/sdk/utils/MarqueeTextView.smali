.class public Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;
.super Landroid/widget/TextView;


# static fields
.field private static final FIRST_SCROLL_DELAY_DEFAULT:I = 0x3e8

.field private static final ROLLING_INTERVAL_DEFAULT:I = 0x14

.field public static final SCROLL_FOREVER:I = 0x0

.field public static final SCROLL_ONCE:I = 0x1

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private mFirst:Z

.field private mFirstScrollDelay:I

.field private mPaused:Z

.field private mRollingInterval:I

.field private mScrollMode:I

.field private mScroller:Landroid/widget/Scroller;

.field private mXPaused:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mXPaused:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mPaused:Z

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mFirst:Z

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->initView()V

    return-void
.end method

.method static synthetic access$000(Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;)I
    .locals 0

    iget p0, p0, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mXPaused:I

    return p0
.end method

.method static synthetic access$100(Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;)Landroid/widget/Scroller;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mScroller:Landroid/widget/Scroller;

    return-object p0
.end method

.method static synthetic access$202(Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mPaused:Z

    return p1
.end method

.method private calculateScrollingLen()I
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x754

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v1

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v1, v3, v0, v4, v2}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v0

    return v0
.end method

.method private initView()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x74f

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const/16 v1, 0x14

    iput v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mRollingInterval:I

    iput v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mScrollMode:I

    const/16 v0, 0x3e8

    iput v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mFirstScrollDelay:I

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->setSingleLine()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    return-void
.end method


# virtual methods
.method public computeScroll()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x755

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-super {p0}, Landroid/widget/TextView;->computeScroll()V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mScroller:Landroid/widget/Scroller;

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Landroid/widget/Scroller;->isFinished()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-boolean v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mPaused:Z

    if-nez v1, :cond_3

    iget v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mScrollMode:I

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->stopScroll()V

    return-void

    :cond_2
    iput-boolean v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mPaused:Z

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->getWidth()I

    move-result v1

    mul-int/lit8 v1, v1, -0x1

    iput v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mXPaused:I

    iput-boolean v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mFirst:Z

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->resumeScroll()V

    :cond_3
    :goto_0
    return-void
.end method

.method public getRndDuration()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mRollingInterval:I

    return v0
.end method

.method public getScrollFirstDelay()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mFirstScrollDelay:I

    return v0
.end method

.method public getScrollMode()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mScrollMode:I

    return v0
.end method

.method public isPaused()Z
    .locals 1

    iget-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mPaused:Z

    return v0
.end method

.method public pauseScroll()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x752

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mScroller:Landroid/widget/Scroller;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget-boolean v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mPaused:Z

    if-eqz v1, :cond_2

    :goto_0
    return-void

    :cond_2
    const/4 v1, 0x1

    iput-boolean v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mPaused:Z

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v0

    iput v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mXPaused:I

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    return-void
.end method

.method public resumeScroll()V
    .locals 10

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x751

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mPaused:Z

    if-nez v1, :cond_1

    :goto_0
    return-void

    :cond_1
    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->setGravity(I)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->setHorizontallyScrolling(Z)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mScroller:Landroid/widget/Scroller;

    if-nez v1, :cond_2

    new-instance v1, Landroid/widget/Scroller;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->getContext()Landroid/content/Context;

    move-result-object v3

    new-instance v4, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v4}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-direct {v1, v3, v4}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {p0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->setScroller(Landroid/widget/Scroller;)V

    :cond_2
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->calculateScrollingLen()I

    move-result v1

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mXPaused:I

    sub-int v7, v1, v3

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mRollingInterval:I

    mul-int/2addr v3, v1

    int-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->intValue()I

    move-result v9

    iget-boolean v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mFirst:Z

    if-eqz v1, :cond_3

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView$1;

    invoke-direct {v1, p0, v7, v9}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView$1;-><init>(Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;II)V

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mFirstScrollDelay:I

    int-to-long v3, v3

    invoke-virtual {v0, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_3
    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mScroller:Landroid/widget/Scroller;

    iget v5, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mXPaused:I

    const/4 v6, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/widget/Scroller;->startScroll(IIIII)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->invalidate()V

    iput-boolean v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mPaused:Z

    return-void
.end method

.method public setRndDuration(I)V
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mRollingInterval:I

    return-void
.end method

.method public setScrollFirstDelay(I)V
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mFirstScrollDelay:I

    return-void
.end method

.method public setScrollMode(I)V
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mScrollMode:I

    return-void
.end method

.method public startScroll()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x750

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iput v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mXPaused:I

    const/4 v0, 0x1

    iput-boolean v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mPaused:Z

    iput-boolean v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mFirst:Z

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->resumeScroll()V

    return-void
.end method

.method public stopScroll()V
    .locals 9

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x753

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mScroller:Landroid/widget/Scroller;

    if-nez v0, :cond_1

    :goto_0
    return-void

    :cond_1
    const/16 v0, 0x11

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->setGravity(I)V

    const/4 v0, 0x1

    iput-boolean v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mPaused:Z

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->mScroller:Landroid/widget/Scroller;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/widget/Scroller;->startScroll(IIIII)V

    return-void
.end method
