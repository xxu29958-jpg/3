.class final Lcom/bantuxiaomi/apiadapter/channel/check/y;
.super Landroid/widget/TextView;
.source "QuickToast.java"


# instance fields
.field private a:Lcom/bantuxiaomi/apiadapter/channel/check/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v3, -0x2

    const/high16 v4, 0x40c00000    # 6.0f

    .line 30
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 31
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/y;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    .line 32
    const-string v0, "#545454"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/y;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v1

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v0, v1

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {p0, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/y;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 33
    new-instance v0, Landroid/widget/AbsListView$LayoutParams;

    invoke-direct {v0, v3, v3}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/y;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 34
    const-string v0, "#F8F8FF"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/y;->setTextColor(I)V

    .line 35
    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/y;->setTextSize(F)V

    .line 36
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/y;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v0, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/y;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v1, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v1

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/y;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v2, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v2

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/y;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v3, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v3

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/y;->setPadding(IIII)V

    .line 37
    return-void
.end method

.method private a()Landroid/graphics/drawable/Drawable;
    .locals 5

    .prologue
    .line 40
    const-string v3, "#545454"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 41
    .local v1, "fillColor":I
    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/y;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-virtual {v3, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v2

    .line 42
    .local v2, "roundRadius":I
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 43
    .local v0, "drawable":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 44
    int-to-float v3, v2

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 45
    return-object v0
.end method
