.class public final Lcom/bantuxiaomi/apiadapter/channel/check/o;
.super Landroid/widget/LinearLayout;
.source "ExitDialogLayout.java"


# instance fields
.field public a:Landroid/widget/TextView;

.field public b:Landroid/widget/Button;

.field public c:Landroid/widget/Button;

.field private d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

.field private e:Landroid/widget/TextView;

.field private f:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 27
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 28
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->f:Landroid/content/Context;

    .line 30
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    .line 31
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/o;->setOrientation(I)V

    .line 33
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/o;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 34
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->f()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/o;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 36
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->f:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v2, -0x1

    const/16 v3, 0x24

    invoke-virtual {v1, v2, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a:Landroid/widget/TextView;

    const-string v1, "QuickSDK\u9000\u51fa"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a:Landroid/widget/TextView;

    const-string v1, "#303030"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a:Landroid/widget/TextView;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/o;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->f:Landroid/content/Context;

    invoke-direct {v7, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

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

    invoke-virtual {p0, v7}, Lcom/bantuxiaomi/apiadapter/channel/check/o;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->f:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->e:Landroid/widget/TextView;

    iget-object v7, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->e:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v3, 0x14

    const/16 v4, 0xa

    const/16 v5, 0x14

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->e:Landroid/widget/TextView;

    const-string v1, "#969696"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->e:Landroid/widget/TextView;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->e:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->e:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/o;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->f:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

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

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/Button;->setPadding(IIII)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    const-string v1, "\u5931\u8d25"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    const-string v1, "#636363"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->h()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->f:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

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

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    const-string v1, "\u6210\u529f"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/Button;->setPadding(IIII)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    const-string v1, "#FFFFFF"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->g()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->f:Landroid/content/Context;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x1

    const/16 v3, 0x14

    const/16 v4, 0xa

    const/16 v5, 0x14

    const/16 v6, 0xa

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p0, v7}, Lcom/bantuxiaomi/apiadapter/channel/check/o;->addView(Landroid/view/View;)V

    .line 37
    return-void
.end method

.method private b()V
    .locals 12

    .prologue
    .line 41
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->f:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a:Landroid/widget/TextView;

    .line 42
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v2, -0x1

    const/16 v3, 0x24

    invoke-virtual {v1, v2, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 43
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 44
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a:Landroid/widget/TextView;

    const-string v1, "QuickSDK\u9000\u51fa"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 45
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a:Landroid/widget/TextView;

    const-string v1, "#303030"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 46
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a:Landroid/widget/TextView;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 47
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 48
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/o;->addView(Landroid/view/View;)V

    .line 51
    new-instance v8, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->f:Landroid/content/Context;

    invoke-direct {v8, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 52
    .local v8, "line":Landroid/widget/ImageView;
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 53
    const-string v0, "#F0F0F0"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v8, v0}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 54
    invoke-virtual {p0, v8}, Lcom/bantuxiaomi/apiadapter/channel/check/o;->addView(Landroid/view/View;)V

    .line 57
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->f:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->e:Landroid/widget/TextView;

    .line 58
    iget-object v11, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->e:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v3, 0x14

    const/16 v4, 0xa

    const/16 v5, 0x14

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 59
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->e:Landroid/widget/TextView;

    const-string v1, "#969696"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 60
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->e:Landroid/widget/TextView;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 61
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->e:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 62
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->e:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/o;->addView(Landroid/view/View;)V

    .line 65
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->f:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    .line 66
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x2

    const/16 v2, 0x1c

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    .line 67
    .local v9, "params1":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v9, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 68
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    invoke-virtual {v0, v9}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/Button;->setPadding(IIII)V

    .line 70
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    const-string v1, "\u5931\u8d25"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 71
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    const-string v1, "#636363"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 72
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 73
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->h()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 76
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->f:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    .line 77
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x2

    const/16 v2, 0x1c

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    .line 78
    .local v10, "params2":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v10, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 79
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    invoke-virtual {v0, v10}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    const-string v1, "\u6210\u529f"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 81
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/Button;->setPadding(IIII)V

    .line 82
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    const-string v1, "#FFFFFF"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 83
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 84
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->g()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 86
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->f:Landroid/content/Context;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 87
    .local v7, "layoutlayout":Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x1

    const/16 v3, 0x14

    const/16 v4, 0xa

    const/16 v5, 0x14

    const/16 v6, 0xa

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 89
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 90
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 91
    invoke-virtual {p0, v7}, Lcom/bantuxiaomi/apiadapter/channel/check/o;->addView(Landroid/view/View;)V

    .line 93
    return-void
.end method

.method private b(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 96
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 97
    return-void
.end method

.method private c()Landroid/widget/Button;
    .locals 1

    .prologue
    .line 112
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    return-object v0
.end method

.method private c(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 100
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 101
    return-void
.end method

.method private d()Landroid/widget/Button;
    .locals 1

    .prologue
    .line 116
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    return-object v0
.end method

.method private d(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 104
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 105
    return-void
.end method


# virtual methods
.method public final a()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .prologue
    .line 121
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/16 v1, 0x104

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public final a(Ljava/lang/String;)V
    .locals 1
    .param p1, "info"    # Ljava/lang/String;

    .prologue
    .line 108
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->e:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 109
    return-void
.end method
