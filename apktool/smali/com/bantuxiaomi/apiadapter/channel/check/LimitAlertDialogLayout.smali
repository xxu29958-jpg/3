.class public Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;
.super Lcom/bantuxiaomi/apiadapter/channel/check/e;
.source "LimitAlertDialogLayout.java"


# instance fields
.field private bottomButton:Landroid/widget/LinearLayout;

.field private checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

.field private content:Landroid/widget/TextView;

.field private exitButton:Landroid/widget/Button;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 9
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/16 v3, 0x14

    const/16 v8, 0x8

    const/high16 v1, 0x3f800000    # 1.0f

    .line 26
    invoke-direct {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/e;-><init>(Landroid/content/Context;)V

    .line 27
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    .line 28
    const-string v0, "\u63d0\u793a"

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->getTitle(Ljava/lang/String;)Landroid/widget/RelativeLayout;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->addView(Landroid/view/View;)V

    .line 29
    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->getContent(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->content:Landroid/widget/TextView;

    .line 30
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->content:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 31
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->content:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setScrollBarStyle(I)V

    .line 32
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->content:Landroid/widget/TextView;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 33
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->content:Landroid/widget/TextView;

    const-string v1, "#747474"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 34
    iget-object v7, p0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->content:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v4, 0x18

    const/16 v6, 0x22

    move v5, v3

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 36
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->content:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/ScrollingMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 38
    const-string v0, "\u5173\u95ed"

    const-string v1, "\u9000\u51fa\u6e38\u620f"

    invoke-virtual {p0, v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->getLeftRightButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->bottomButton:Landroid/widget/LinearLayout;

    .line 39
    invoke-virtual {p0}, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->getLine()Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 40
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->bottomButton:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 41
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->content:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->addView(Landroid/view/View;)V

    .line 42
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->bottomButton:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->addView(Landroid/view/View;)V

    .line 43
    return-void
.end method

.method private a()Landroid/graphics/drawable/Drawable;
    .locals 5

    .prologue
    .line 107
    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-virtual {v3, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v2

    .line 108
    .local v2, "roundRadius":I
    const-string v3, "#FAFAFA"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 109
    .local v1, "fillColor":I
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 110
    .local v0, "drawable":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 111
    int-to-float v3, v2

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 112
    return-object v0
.end method

.method private a(Z)Landroid/graphics/drawable/Drawable;
    .locals 14
    .param p1, "isRight"    # Z

    .prologue
    const/4 v13, 0x3

    const/4 v12, 0x2

    const/4 v11, 0x1

    const/4 v10, 0x0

    const/4 v9, 0x0

    .line 82
    iget-object v7, p0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/high16 v8, 0x40a00000    # 5.0f

    invoke-virtual {v7, v8}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v6

    .line 84
    .local v6, "roundRadius":I
    const-string v7, "#00ffffff"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    .line 85
    .local v4, "fillColor1":I
    const-string v7, "#EBEBEB"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    .line 87
    .local v5, "fillColor2":I
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 88
    .local v2, "drawable1":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 90
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 91
    .local v3, "drawable2":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 92
    if-eqz p1, :cond_0

    .line 93
    const/16 v7, 0x8

    new-array v0, v7, [F

    aput v9, v0, v10

    aput v9, v0, v11

    aput v9, v0, v12

    aput v9, v0, v13

    const/4 v7, 0x4

    int-to-float v8, v6

    aput v8, v0, v7

    const/4 v7, 0x5

    int-to-float v8, v6

    aput v8, v0, v7

    const/4 v7, 0x6

    aput v9, v0, v7

    const/4 v7, 0x7

    aput v9, v0, v7

    .line 94
    .local v0, "a":[F
    invoke-virtual {v3, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 100
    :goto_0
    new-instance v1, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 101
    .local v1, "drawable":Landroid/graphics/drawable/StateListDrawable;
    new-array v7, v11, [I

    const v8, 0x10100a7

    aput v8, v7, v10

    invoke-virtual {v1, v7, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 102
    new-array v7, v11, [I

    const v8, -0x101009e

    aput v8, v7, v10

    invoke-virtual {v1, v7, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 104
    return-object v1

    .line 96
    .end local v0    # "a":[F
    .end local v1    # "drawable":Landroid/graphics/drawable/StateListDrawable;
    :cond_0
    const/16 v7, 0x8

    new-array v0, v7, [F

    aput v9, v0, v10

    aput v9, v0, v11

    aput v9, v0, v12

    aput v9, v0, v13

    const/4 v7, 0x4

    aput v9, v0, v7

    const/4 v7, 0x5

    aput v9, v0, v7

    const/4 v7, 0x6

    int-to-float v8, v6

    aput v8, v0, v7

    const/4 v7, 0x7

    int-to-float v8, v6

    aput v8, v0, v7

    .line 97
    .restart local v0    # "a":[F
    invoke-virtual {v3, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    goto :goto_0
.end method


# virtual methods
.method public getLeftBtn()Landroid/widget/Button;
    .locals 1

    .prologue
    .line 55
    invoke-virtual {p0}, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->getLeftButton()Landroid/widget/Button;

    move-result-object v0

    return-object v0
.end method

.method public getMyLayoutParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .prologue
    .line 75
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/16 v1, 0x12c

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public getRightBtn()Landroid/widget/Button;
    .locals 1

    .prologue
    .line 52
    invoke-virtual {p0}, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->getRightButton()Landroid/widget/Button;

    move-result-object v0

    return-object v0
.end method

.method public hideExitButton()V
    .locals 2

    .prologue
    .line 78
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->exitButton:Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 79
    return-void
.end method

.method public reSetBackgroundDrawable()V
    .locals 0

    .prologue
    .line 50
    return-void
.end method

.method public setContent(Ljava/lang/String;)V
    .locals 1
    .param p1, "str"    # Ljava/lang/String;

    .prologue
    .line 46
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->content:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 47
    return-void
.end method

.method public setContent(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 62
    .local p1, "problems":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 63
    .local v1, "sb":Ljava/lang/StringBuilder;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 70
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->setContent(Ljava/lang/String;)V

    .line 71
    return-void

    .line 64
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-eq v0, v2, :cond_1

    .line 65
    new-instance v2, Ljava/lang/StringBuilder;

    add-int/lit8 v3, v0, 0x1

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "\u3001"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff1b\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 67
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    add-int/lit8 v3, v0, 0x1

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "\u3001"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u3002"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1
.end method

.method public showBottomBtns()V
    .locals 2

    .prologue
    .line 58
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->bottomButton:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 59
    return-void
.end method
