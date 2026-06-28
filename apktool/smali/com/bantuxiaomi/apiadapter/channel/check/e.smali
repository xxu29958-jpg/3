.class public abstract Lcom/bantuxiaomi/apiadapter/channel/check/e;
.super Landroid/widget/LinearLayout;
.source "BaseLinearLayout.java"


# static fields
.field public static final close_btn:I = 0x2714

.field public static final left_btn:I = 0x2712

.field public static final right_btn:I = 0x2713


# instance fields
.field private checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

.field public closeButton:Lcom/bantuxiaomi/apiadapter/channel/check/l;

.field public contentTextView:Landroid/widget/TextView;

.field private context:Landroid/content/Context;

.field public leftButton:Landroid/widget/Button;

.field public line:Landroid/widget/ImageView;

.field public rightButton:Landroid/widget/Button;

.field public titleTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v3, 0x1

    .line 41
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 42
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->context:Landroid/content/Context;

    .line 43
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    .line 44
    invoke-virtual {p0, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/e;->setOrientation(I)V

    .line 45
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/e;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 46
    const-string v0, "#fafafa"

    invoke-direct {p0, v0, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/e;->a(Ljava/lang/String;Z)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/e;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 47
    return-void
.end method

.method private a(Ljava/lang/String;Z)Landroid/graphics/drawable/Drawable;
    .locals 7
    .param p1, "color"    # Ljava/lang/String;
    .param p2, "isFull"    # Z

    .prologue
    const/4 v6, 0x0

    .line 93
    iget-object v4, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-virtual {v4, v5}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v3

    .line 94
    .local v3, "roundRadius":I
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    .line 95
    .local v2, "fillColor":I
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 96
    .local v1, "drawable":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 97
    int-to-float v4, v3

    invoke-virtual {v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 99
    if-eqz p2, :cond_0

    .line 100
    int-to-float v4, v3

    invoke-virtual {v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 107
    :goto_0
    return-object v1

    .line 103
    :cond_0
    const/16 v4, 0x8

    new-array v0, v4, [F

    const/4 v4, 0x0

    int-to-float v5, v3

    aput v5, v0, v4

    const/4 v4, 0x1

    int-to-float v5, v3

    aput v5, v0, v4

    const/4 v4, 0x2

    int-to-float v5, v3

    aput v5, v0, v4

    const/4 v4, 0x3

    int-to-float v5, v3

    aput v5, v0, v4

    const/4 v4, 0x4

    aput v6, v0, v4

    const/4 v4, 0x5

    aput v6, v0, v4

    const/4 v4, 0x6

    aput v6, v0, v4

    const/4 v4, 0x7

    aput v6, v0, v4

    .line 104
    .local v0, "a":[F
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    goto :goto_0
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

    .line 165
    iget-object v7, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/high16 v8, 0x40a00000    # 5.0f

    invoke-virtual {v7, v8}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v6

    .line 167
    .local v6, "roundRadius":I
    const-string v7, "#00ffffff"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    .line 168
    .local v4, "fillColor1":I
    const-string v7, "#EBEBEB"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    .line 170
    .local v5, "fillColor2":I
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 171
    .local v2, "drawable1":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 173
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 174
    .local v3, "drawable2":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 175
    if-eqz p1, :cond_0

    .line 176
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

    .line 177
    .local v0, "a":[F
    invoke-virtual {v3, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 183
    :goto_0
    new-instance v1, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 184
    .local v1, "drawable":Landroid/graphics/drawable/StateListDrawable;
    new-array v7, v11, [I

    const v8, 0x10100a7

    aput v8, v7, v10

    invoke-virtual {v1, v7, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 185
    new-array v7, v11, [I

    const v8, -0x101009e

    aput v8, v7, v10

    invoke-virtual {v1, v7, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 187
    return-object v1

    .line 179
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

    .line 180
    .restart local v0    # "a":[F
    invoke-virtual {v3, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    goto :goto_0
.end method


# virtual methods
.method public getCloseButton()Landroid/widget/Button;
    .locals 1

    .prologue
    .line 89
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->closeButton:Lcom/bantuxiaomi/apiadapter/channel/check/l;

    return-object v0
.end method

.method public getContent(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 8
    .param p1, "content"    # Ljava/lang/String;

    .prologue
    const/16 v3, 0x14

    const/4 v4, 0x0

    .line 76
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->contentTextView:Landroid/widget/TextView;

    .line 77
    iget-object v7, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->contentTextView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    move v5, v3

    move v6, v4

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->contentTextView:Landroid/widget/TextView;

    const-string v1, "#757575"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 79
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->contentTextView:Landroid/widget/TextView;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 80
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->contentTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 81
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->contentTextView:Landroid/widget/TextView;

    return-object v0
.end method

.method public getLeftButton()Landroid/widget/Button;
    .locals 1

    .prologue
    .line 153
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->leftButton:Landroid/widget/Button;

    return-object v0
.end method

.method public getLeftRightButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 13
    .param p1, "leftName"    # Ljava/lang/String;
    .param p2, "rightName"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x1

    const/high16 v12, 0x41400000    # 12.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v2, -0x1

    const/4 v3, 0x0

    .line 119
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->context:Landroid/content/Context;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 120
    .local v7, "buttonLayout":Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v4, -0x2

    invoke-virtual {v0, v2, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 123
    new-instance v0, Landroid/widget/Button;

    iget-object v4, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->context:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->leftButton:Landroid/widget/Button;

    .line 124
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->leftButton:Landroid/widget/Button;

    const/16 v4, 0x2712

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setId(I)V

    .line 125
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/16 v4, 0x24

    invoke-virtual {v0, v2, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    .line 126
    .local v8, "params":Landroid/widget/LinearLayout$LayoutParams;
    iput v11, v8, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 127
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->leftButton:Landroid/widget/Button;

    invoke-virtual {v0, v8}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->leftButton:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 129
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->leftButton:Landroid/widget/Button;

    const-string v4, "#636363"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setTextColor(I)V

    .line 130
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->leftButton:Landroid/widget/Button;

    invoke-virtual {v0, v12}, Landroid/widget/Button;->setTextSize(F)V

    .line 131
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->leftButton:Landroid/widget/Button;

    const-string v4, "#00ffffff"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 132
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->leftButton:Landroid/widget/Button;

    invoke-direct {p0, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/e;->a(Z)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 133
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->leftButton:Landroid/widget/Button;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 135
    new-instance v0, Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->context:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->line:Landroid/widget/ImageView;

    .line 136
    iget-object v10, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->line:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    move v4, v3

    move v5, v3

    move v6, v3

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->line:Landroid/widget/ImageView;

    const-string v3, "#C2C2C2"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 138
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->line:Landroid/widget/ImageView;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    new-instance v0, Landroid/widget/Button;

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->context:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->rightButton:Landroid/widget/Button;

    .line 141
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->rightButton:Landroid/widget/Button;

    const/16 v3, 0x2713

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setId(I)V

    .line 142
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/16 v3, 0x24

    invoke-virtual {v0, v2, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    .line 143
    .local v9, "params2":Landroid/widget/LinearLayout$LayoutParams;
    iput v11, v9, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 144
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->rightButton:Landroid/widget/Button;

    invoke-virtual {v0, v9}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->rightButton:Landroid/widget/Button;

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 146
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->rightButton:Landroid/widget/Button;

    const-string v2, "#fe679a"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 147
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->rightButton:Landroid/widget/Button;

    invoke-virtual {v0, v12}, Landroid/widget/Button;->setTextSize(F)V

    .line 148
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->rightButton:Landroid/widget/Button;

    invoke-direct {p0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/e;->a(Z)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 149
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->rightButton:Landroid/widget/Button;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 150
    return-object v7
.end method

.method public getLine()Landroid/widget/ImageView;
    .locals 1

    .prologue
    .line 160
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->line:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getMyLayoutParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .prologue
    .line 85
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public getPartingLine()Landroid/widget/ImageView;
    .locals 8

    .prologue
    const/4 v3, 0x0

    .line 111
    new-instance v7, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->context:Landroid/content/Context;

    invoke-direct {v7, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 112
    .local v7, "line":Landroid/widget/ImageView;
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, 0x1

    const/16 v4, 0xc

    move v5, v3

    move v6, v3

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    const-string v0, "#C2C2C2"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v7, v0}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 114
    return-object v7
.end method

.method public getRightButton()Landroid/widget/Button;
    .locals 1

    .prologue
    .line 157
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->rightButton:Landroid/widget/Button;

    return-object v0
.end method

.method public getTitle(Ljava/lang/String;)Landroid/widget/RelativeLayout;
    .locals 8
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    const/4 v5, -0x1

    const/high16 v6, 0x41a00000    # 20.0f

    .line 50
    new-instance v0, Landroid/widget/RelativeLayout;

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->context:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 51
    .local v0, "layout":Landroid/widget/RelativeLayout;
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v5, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 52
    const-string v3, "#FFFFFF"

    const/4 v4, 0x0

    invoke-direct {p0, v3, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/e;->a(Ljava/lang/String;Z)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 53
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->titleTextView:Landroid/widget/TextView;

    .line 54
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v3, 0x8c

    invoke-direct {v1, v5, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 55
    .local v1, "params1":Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v3, 0xd

    invoke-virtual {v1, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 56
    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 57
    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->titleTextView:Landroid/widget/TextView;

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 58
    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->titleTextView:Landroid/widget/TextView;

    const-string v4, "#000000"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 59
    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->titleTextView:Landroid/widget/TextView;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 60
    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 62
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v3, v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v3

    iget-object v4, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v4, v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 63
    .local v2, "params2":Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v3, 0xb

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 64
    const/16 v3, 0xf

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 65
    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v3, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 66
    new-instance v3, Lcom/bantuxiaomi/apiadapter/channel/check/l;

    iget-object v4, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/l;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->closeButton:Lcom/bantuxiaomi/apiadapter/channel/check/l;

    .line 67
    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->closeButton:Lcom/bantuxiaomi/apiadapter/channel/check/l;

    iget-object v4, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v4, v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v4

    iget-object v5, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v5, v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v5

    iget-object v6, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->checkUtils:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/high16 v7, 0x41200000    # 10.0f

    invoke-virtual {v6, v7}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v6

    invoke-virtual {v3, v4, v5, v6}, Lcom/bantuxiaomi/apiadapter/channel/check/l;->a(III)V

    .line 68
    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->closeButton:Lcom/bantuxiaomi/apiadapter/channel/check/l;

    invoke-virtual {v3, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/l;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->closeButton:Lcom/bantuxiaomi/apiadapter/channel/check/l;

    const/16 v4, 0x2714

    invoke-virtual {v3, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/l;->setId(I)V

    .line 70
    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 71
    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/e;->closeButton:Lcom/bantuxiaomi/apiadapter/channel/check/l;

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 72
    return-object v0
.end method
