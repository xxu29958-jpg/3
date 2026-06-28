.class public final Lcom/bantuxiaomi/apiadapter/channel/check/r;
.super Landroid/widget/LinearLayout;
.source "LoginDialogLayout.java"


# static fields
.field public static final g:I = 0x2711

.field public static final h:I = 0x2712

.field public static final i:I = 0x2713


# instance fields
.field public a:Landroid/widget/TextView;

.field public b:Landroid/widget/TextView;

.field public c:Landroid/widget/Button;

.field public d:Landroid/widget/Button;

.field public e:Landroid/widget/EditText;

.field public f:Landroid/widget/EditText;

.field private j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

.field private k:Landroid/widget/TextView;

.field private l:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 39
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 40
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->l:Landroid/content/Context;

    .line 42
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    .line 43
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/r;->setOrientation(I)V

    .line 44
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x2

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/r;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 45
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->f()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/r;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 46
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->l:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->a:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v2, -0x1

    const/16 v3, 0x24

    invoke-virtual {v1, v2, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->a:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->a:Landroid/widget/TextView;

    const-string v1, "QuickSDK\u767b\u5f55"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->a:Landroid/widget/TextView;

    const-string v1, "#303030"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->a:Landroid/widget/TextView;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->a:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->a:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/r;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->l:Landroid/content/Context;

    invoke-direct {v7, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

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

    invoke-virtual {p0, v7}, Lcom/bantuxiaomi/apiadapter/channel/check/r;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->l:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->b:Landroid/widget/TextView;

    iget-object v7, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->b:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v3, 0x14

    const/16 v4, 0xa

    const/16 v5, 0x14

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->b:Landroid/widget/TextView;

    const-string v1, "\u63d0\u793a\uff1a\u4f7f\u7528\u540e\u53f0\u914d\u7f6e\u7684\u8d26\u53f7\uff0c\u6d4b\u8bd5\u652f\u4ed8\u3002"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->b:Landroid/widget/TextView;

    const-string v1, "#757575"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->b:Landroid/widget/TextView;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->b:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/r;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->l:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    const/16 v1, 0x2711

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setId(I)V

    iget-object v7, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/16 v2, 0x1c

    const/16 v3, 0x14

    const/4 v4, 0x4

    const/16 v5, 0x14

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    const-string v1, "\u8d26\u53f7"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    const-string v1, "#757575"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {v3, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    const-string v1, "#2B2B2B"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->i()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/r;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->l:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    iget-object v7, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/16 v2, 0x1c

    const/16 v3, 0x14

    const/16 v4, 0x8

    const/16 v5, 0x14

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    const-string v1, "\u9ed8\u8ba4\u5bc6\u7801"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {v3, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    const-string v1, "#BDC7D8"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFocusable(Z)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->i()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/r;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->l:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    const/16 v1, 0x2712

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setId(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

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

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/Button;->setPadding(IIII)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    const-string v1, "\u5931\u8d25"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    const-string v1, "#636363"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->h()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->l:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    const/16 v1, 0x2713

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setId(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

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

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    const-string v1, "\u6210\u529f"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/Button;->setPadding(IIII)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    const-string v1, "#FFFFFF"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->g()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->l:Landroid/content/Context;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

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

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p0, v7}, Lcom/bantuxiaomi/apiadapter/channel/check/r;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->l:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->k:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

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

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->k:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->k:Landroid/widget/TextView;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->k:Landroid/widget/TextView;

    const-string v1, "\u63a5\u5165\u8981\u6c42"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->k:Landroid/widget/TextView;

    const-string v1, "#dc5961"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->k:Landroid/widget/TextView;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->k:Landroid/widget/TextView;

    const-string v1, "#00ffffff"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->k:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/r;->addView(Landroid/view/View;)V

    .line 47
    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 148
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->a:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    return-void
.end method

.method private b(Ljava/lang/String;)V
    .locals 1
    .param p1, "content"    # Ljava/lang/String;

    .prologue
    .line 152
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->b:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 153
    return-void
.end method

.method private c()V
    .locals 14

    .prologue
    .line 51
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->l:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->a:Landroid/widget/TextView;

    .line 52
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v2, -0x1

    const/16 v3, 0x24

    invoke-virtual {v1, v2, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 53
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->a:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 54
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->a:Landroid/widget/TextView;

    const-string v1, "QuickSDK\u767b\u5f55"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 55
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->a:Landroid/widget/TextView;

    const-string v1, "#303030"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 56
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->a:Landroid/widget/TextView;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 57
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->a:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 58
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->a:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/r;->addView(Landroid/view/View;)V

    .line 60
    new-instance v8, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->l:Landroid/content/Context;

    invoke-direct {v8, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 61
    .local v8, "line":Landroid/widget/ImageView;
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    const-string v0, "#F0F0F0"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v8, v0}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 63
    invoke-virtual {p0, v8}, Lcom/bantuxiaomi/apiadapter/channel/check/r;->addView(Landroid/view/View;)V

    .line 66
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->l:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->b:Landroid/widget/TextView;

    .line 67
    iget-object v13, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->b:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v3, 0x14

    const/16 v4, 0xa

    const/16 v5, 0x14

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 68
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->b:Landroid/widget/TextView;

    const-string v1, "\u63d0\u793a\uff1a\u4f7f\u7528\u540e\u53f0\u914d\u7f6e\u7684\u8d26\u53f7\uff0c\u6d4b\u8bd5\u652f\u4ed8\u3002"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->b:Landroid/widget/TextView;

    const-string v1, "#757575"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 70
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->b:Landroid/widget/TextView;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 71
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->b:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/r;->addView(Landroid/view/View;)V

    .line 74
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->l:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    .line 75
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    const/16 v1, 0x2711

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setId(I)V

    .line 76
    iget-object v13, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/16 v2, 0x1c

    const/16 v3, 0x14

    const/4 v4, 0x4

    const/16 v5, 0x14

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    const-string v1, "\u8d26\u53f7"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 78
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    const-string v1, "#757575"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 79
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 80
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {v3, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 81
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 82
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    const-string v1, "#2B2B2B"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 83
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 84
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->i()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 85
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a()Ljava/lang/String;

    move-result-object v12

    .line 86
    .local v12, "userName":Ljava/lang/String;
    const-string v0, ""

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 87
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    invoke-virtual {v0, v12}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 89
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/r;->addView(Landroid/view/View;)V

    .line 92
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->l:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    .line 93
    iget-object v13, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/16 v2, 0x1c

    const/16 v3, 0x14

    const/16 v4, 0x8

    const/16 v5, 0x14

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    const-string v1, "\u9ed8\u8ba4\u5bc6\u7801"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 95
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 96
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {v3, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 97
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 98
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    const-string v1, "#BDC7D8"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 99
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 100
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 101
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->i()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 102
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->f:Landroid/widget/EditText;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/r;->addView(Landroid/view/View;)V

    .line 105
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->l:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    .line 106
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    const/16 v1, 0x2712

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setId(I)V

    .line 107
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x2

    const/16 v2, 0x1c

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    .line 108
    .local v9, "params":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v9, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 109
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    invoke-virtual {v0, v9}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 110
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/Button;->setPadding(IIII)V

    .line 111
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    const-string v1, "\u5931\u8d25"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 112
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    const-string v1, "#636363"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 113
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 114
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->h()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 116
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->l:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    .line 117
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    const/16 v1, 0x2713

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setId(I)V

    .line 118
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x2

    const/16 v2, 0x1c

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    .line 119
    .local v10, "params2":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v10, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 120
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    invoke-virtual {v0, v10}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    const-string v1, "\u6210\u529f"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 122
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/Button;->setPadding(IIII)V

    .line 123
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    const-string v1, "#FFFFFF"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 124
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 125
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->g()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 126
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->l:Landroid/content/Context;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 127
    .local v7, "layoutlayout":Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x1

    const/16 v3, 0x14

    const/16 v4, 0xa

    const/16 v5, 0x14

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 129
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 130
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 131
    invoke-virtual {p0, v7}, Lcom/bantuxiaomi/apiadapter/channel/check/r;->addView(Landroid/view/View;)V

    .line 134
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->l:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->k:Landroid/widget/TextView;

    .line 135
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/16 v3, 0x14

    const/4 v4, 0x6

    const/16 v5, 0x14

    const/4 v6, 0x6

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    .line 136
    .local v11, "params3":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v0, 0x5

    iput v0, v11, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 137
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->k:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->k:Landroid/widget/TextView;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 139
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->k:Landroid/widget/TextView;

    const-string v1, "\u63a5\u5165\u8981\u6c42"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 140
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->k:Landroid/widget/TextView;

    const-string v1, "#dc5961"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 141
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->k:Landroid/widget/TextView;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 143
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->k:Landroid/widget/TextView;

    const-string v1, "#00ffffff"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 144
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->k:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/r;->addView(Landroid/view/View;)V

    .line 145
    return-void
.end method

.method private c(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 156
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 157
    return-void
.end method

.method private d()Landroid/widget/Button;
    .locals 1

    .prologue
    .line 164
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    return-object v0
.end method

.method private d(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 160
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 161
    return-void
.end method

.method private e()Landroid/widget/Button;
    .locals 1

    .prologue
    .line 168
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    return-object v0
.end method

.method private f()Ljava/lang/String;
    .locals 1

    .prologue
    .line 176
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final a()Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 172
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->k:Landroid/widget/TextView;

    return-object v0
.end method

.method public final b()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .prologue
    .line 180
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->j:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/16 v1, 0x104

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method
