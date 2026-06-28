.class public final Lcom/bantuxiaomi/apiadapter/channel/check/u;
.super Landroid/widget/LinearLayout;
.source "PayDialogLayout.java"


# instance fields
.field public a:Landroid/widget/TextView;

.field public b:Landroid/widget/Button;

.field public c:Landroid/widget/Button;

.field private d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

.field private e:Landroid/widget/TextView;

.field private f:Landroid/widget/TextView;

.field private g:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 29
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 30
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->g:Landroid/content/Context;

    .line 32
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    .line 33
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/u;->setOrientation(I)V

    .line 35
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/u;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 36
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->f()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/u;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 38
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->g:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v2, -0x1

    const/16 v3, 0x24

    invoke-virtual {v1, v2, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a:Landroid/widget/TextView;

    const-string v1, "QuickSDK\u652f\u4ed8"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a:Landroid/widget/TextView;

    const-string v1, "#303030"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a:Landroid/widget/TextView;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/u;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->g:Landroid/content/Context;

    invoke-direct {v7, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "#F0F0F0"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v7, v0}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    invoke-virtual {p0, v7}, Lcom/bantuxiaomi/apiadapter/channel/check/u;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->g:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->f:Landroid/widget/TextView;

    iget-object v7, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->f:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v3, 0x14

    const/16 v4, 0xa

    const/16 v5, 0x14

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->f:Landroid/widget/TextView;

    const-string v1, "#757575"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->f:Landroid/widget/TextView;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->f:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->f:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/u;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->g:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x2

    const/16 v2, 0x1c

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/Button;->setPadding(IIII)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    const-string v1, "\u5931\u8d25"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    const-string v1, "#636363"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->h()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->g:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x2

    const/16 v2, 0x1c

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    const-string v1, "\u6210\u529f"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/Button;->setPadding(IIII)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    const-string v1, "#FFFFFF"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->g()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->g:Landroid/content/Context;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x1

    const/16 v3, 0x14

    const/16 v4, 0xa

    const/16 v5, 0x14

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p0, v7}, Lcom/bantuxiaomi/apiadapter/channel/check/u;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->g:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->e:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/16 v3, 0x14

    const/4 v4, 0x6

    const/16 v5, 0x14

    const/4 v6, 0x6

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    const/4 v1, 0x5

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->e:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->e:Landroid/widget/TextView;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->e:Landroid/widget/TextView;

    const-string v1, "\u63a5\u5165\u8981\u6c42"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->e:Landroid/widget/TextView;

    const-string v1, "#dc5961"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->e:Landroid/widget/TextView;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->e:Landroid/widget/TextView;

    const-string v1, "#00ffffff"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->e:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/u;->addView(Landroid/view/View;)V

    .line 39
    return-void
.end method

.method private b(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 110
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    return-void
.end method

.method private c()V
    .locals 13

    .prologue
    .line 43
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->g:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a:Landroid/widget/TextView;

    .line 44
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v2, -0x1

    const/16 v3, 0x24

    invoke-virtual {v1, v2, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 45
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 46
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a:Landroid/widget/TextView;

    const-string v1, "QuickSDK\u652f\u4ed8"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 47
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a:Landroid/widget/TextView;

    const-string v1, "#303030"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 48
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a:Landroid/widget/TextView;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 49
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 50
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/u;->addView(Landroid/view/View;)V

    .line 53
    new-instance v8, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->g:Landroid/content/Context;

    invoke-direct {v8, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 54
    .local v8, "line":Landroid/widget/ImageView;
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 55
    const-string v0, "#F0F0F0"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v8, v0}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 56
    invoke-virtual {p0, v8}, Lcom/bantuxiaomi/apiadapter/channel/check/u;->addView(Landroid/view/View;)V

    .line 59
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->g:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->f:Landroid/widget/TextView;

    .line 60
    iget-object v12, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->f:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v3, 0x14

    const/16 v4, 0xa

    const/16 v5, 0x14

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 61
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->f:Landroid/widget/TextView;

    const-string v1, "#757575"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 62
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->f:Landroid/widget/TextView;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 63
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->f:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 64
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->f:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/u;->addView(Landroid/view/View;)V

    .line 67
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->g:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    .line 68
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x2

    const/16 v2, 0x1c

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    .line 69
    .local v10, "params1":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v10, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 70
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    invoke-virtual {v0, v10}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/Button;->setPadding(IIII)V

    .line 72
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    const-string v1, "\u5931\u8d25"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 73
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    const-string v1, "#636363"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 74
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 75
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->h()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 78
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->g:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    .line 79
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x2

    const/16 v2, 0x1c

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    .line 80
    .local v11, "params2":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v11, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 81
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    invoke-virtual {v0, v11}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 82
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    const-string v1, "\u6210\u529f"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 83
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/Button;->setPadding(IIII)V

    .line 84
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    const-string v1, "#FFFFFF"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 85
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 86
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->g()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 88
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->g:Landroid/content/Context;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 89
    .local v7, "layoutlayout":Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x1

    const/16 v3, 0x14

    const/16 v4, 0xa

    const/16 v5, 0x14

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 91
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 92
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 93
    invoke-virtual {p0, v7}, Lcom/bantuxiaomi/apiadapter/channel/check/u;->addView(Landroid/view/View;)V

    .line 96
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->g:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->e:Landroid/widget/TextView;

    .line 97
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/16 v3, 0x14

    const/4 v4, 0x6

    const/16 v5, 0x14

    const/4 v6, 0x6

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    .line 98
    .local v9, "params":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v0, 0x5

    iput v0, v9, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 99
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->e:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->e:Landroid/widget/TextView;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 101
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->e:Landroid/widget/TextView;

    const-string v1, "\u63a5\u5165\u8981\u6c42"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->e:Landroid/widget/TextView;

    const-string v1, "#dc5961"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 103
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->e:Landroid/widget/TextView;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 105
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->e:Landroid/widget/TextView;

    const-string v1, "#00ffffff"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 106
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->e:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/u;->addView(Landroid/view/View;)V

    .line 107
    return-void
.end method

.method private c(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 114
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 115
    return-void
.end method

.method private d()Landroid/widget/Button;
    .locals 1

    .prologue
    .line 126
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    return-object v0
.end method

.method private d(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 119
    return-void
.end method

.method private e()Landroid/widget/Button;
    .locals 1

    .prologue
    .line 130
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    return-object v0
.end method


# virtual methods
.method public final a()Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 134
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->e:Landroid/widget/TextView;

    return-object v0
.end method

.method public final a(Ljava/lang/String;)V
    .locals 1
    .param p1, "info"    # Ljava/lang/String;

    .prologue
    .line 122
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->f:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    return-void
.end method

.method public final b()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .prologue
    .line 139
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/16 v1, 0x104

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method
