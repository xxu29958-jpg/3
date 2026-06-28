.class public final Lcom/bantuxiaomi/apiadapter/channel/check/c;
.super Landroid/widget/LinearLayout;
.source "ActionBoxListItem.java"


# static fields
.field public static final a:I = 0x3e8

.field public static final b:I = 0x3e9


# instance fields
.field private c:Landroid/content/Context;

.field private d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

.field private e:Landroid/widget/TextView;

.field private f:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 11
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v9, 0x1

    const/4 v8, -0x1

    const/high16 v7, 0x40c00000    # 6.0f

    const/4 v6, 0x0

    .line 26
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 27
    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-direct {v1, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    .line 28
    invoke-virtual {p0, v9}, Lcom/bantuxiaomi/apiadapter/channel/check/c;->setOrientation(I)V

    .line 29
    new-instance v0, Landroid/widget/AbsListView$LayoutParams;

    invoke-direct {v0, v8, v8}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    .line 30
    .local v0, "params":Landroid/widget/AbsListView$LayoutParams;
    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/c;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 31
    const-string v1, "#EAEAEA"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const-string v2, "#F2F2F2"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    new-instance v2, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    new-array v4, v9, [I

    const v5, 0x10100a7

    aput v5, v4, v6

    invoke-virtual {v2, v4, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-array v3, v9, [I

    const v4, -0x101009e

    aput v4, v3, v6

    invoke-virtual {v2, v3, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/c;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 32
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v1, v7}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v1

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v2, v7}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v2

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v3, v7}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v3

    iget-object v4, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v4, v7}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v4

    invoke-virtual {p0, v1, v2, v3, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/c;->setPadding(IIII)V

    .line 33
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->c:Landroid/content/Context;

    .line 34
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->c:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->e:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->e:Landroid/widget/TextView;

    const/16 v2, 0x3e8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setId(I)V

    new-instance v1, Landroid/widget/AbsListView$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v8, v2}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->e:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->e:Landroid/widget/TextView;

    const-string v3, ""

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->e:Landroid/widget/TextView;

    const-string v3, "#1E1E1E"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->e:Landroid/widget/TextView;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->c:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->f:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->f:Landroid/widget/TextView;

    const/16 v3, 0x3e9

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setId(I)V

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->f:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v3, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v3

    invoke-virtual {v2, v6, v3, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->f:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->f:Landroid/widget/TextView;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->f:Landroid/widget/TextView;

    invoke-virtual {v1, v10, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->f:Landroid/widget/TextView;

    const-string v2, "#787878"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->f:Landroid/widget/TextView;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->e:Landroid/widget/TextView;

    invoke-virtual {p0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/c;->addView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->f:Landroid/widget/TextView;

    invoke-virtual {p0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/c;->addView(Landroid/view/View;)V

    .line 35
    return-void
.end method

.method private a()V
    .locals 6

    .prologue
    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    .line 38
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->c:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->e:Landroid/widget/TextView;

    .line 39
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->e:Landroid/widget/TextView;

    const/16 v2, 0x3e8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setId(I)V

    .line 40
    new-instance v0, Landroid/widget/AbsListView$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    .line 41
    .local v0, "params":Landroid/widget/AbsListView$LayoutParams;
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->e:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 42
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->e:Landroid/widget/TextView;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 43
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->e:Landroid/widget/TextView;

    const-string v2, "#1E1E1E"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 44
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->e:Landroid/widget/TextView;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 46
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->c:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->f:Landroid/widget/TextView;

    .line 47
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->f:Landroid/widget/TextView;

    const/16 v2, 0x3e9

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setId(I)V

    .line 48
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->f:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {v2, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v2

    invoke-virtual {v1, v4, v2, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 49
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->f:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 50
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->f:Landroid/widget/TextView;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->f:Landroid/widget/TextView;

    invoke-virtual {v1, v5, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 52
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->f:Landroid/widget/TextView;

    const-string v2, "#787878"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 53
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->f:Landroid/widget/TextView;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 55
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->e:Landroid/widget/TextView;

    invoke-virtual {p0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/c;->addView(Landroid/view/View;)V

    .line 56
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/c;->f:Landroid/widget/TextView;

    invoke-virtual {p0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/c;->addView(Landroid/view/View;)V

    .line 57
    return-void
.end method

.method private static b()Landroid/graphics/drawable/Drawable;
    .locals 9

    .prologue
    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 61
    const-string v5, "#EAEAEA"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    .line 62
    .local v3, "fillColor1":I
    const-string v5, "#F2F2F2"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    .line 64
    .local v4, "fillColor2":I
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 65
    .local v1, "drawable1":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 67
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 68
    .local v2, "drawable2":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 70
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 71
    .local v0, "drawable":Landroid/graphics/drawable/StateListDrawable;
    new-array v5, v8, [I

    const v6, 0x10100a7

    aput v6, v5, v7

    invoke-virtual {v0, v5, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 72
    new-array v5, v8, [I

    const v6, -0x101009e

    aput v6, v5, v7

    invoke-virtual {v0, v5, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 74
    return-object v0
.end method
