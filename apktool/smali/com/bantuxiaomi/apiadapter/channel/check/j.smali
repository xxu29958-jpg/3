.class public final Lcom/bantuxiaomi/apiadapter/channel/check/j;
.super Ljava/lang/Object;
.source "CheckUtils.java"


# instance fields
.field private a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a:Landroid/content/Context;

    .line 18
    return-void
.end method


# virtual methods
.method public final a(F)I
    .locals 3
    .param p1, "dpValue"    # F

    .prologue
    .line 21
    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_0

    .line 22
    float-to-int v1, p1

    .line 25
    :goto_0
    return v1

    .line 24
    :cond_0
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v0, v1, Landroid/util/DisplayMetrics;->density:F

    .line 25
    .local v0, "scale":F
    mul-float v1, p1, v0

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    float-to-int v1, v1

    goto :goto_0
.end method

.method public final a(II)Landroid/widget/LinearLayout$LayoutParams;
    .locals 7
    .param p1, "width"    # I
    .param p2, "height"    # I

    .prologue
    const/4 v3, 0x0

    .line 29
    move-object v0, p0

    move v1, p1

    move v2, p2

    move v4, v3

    move v5, v3

    move v6, v3

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public final a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 5
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "left"    # I
    .param p4, "top"    # I
    .param p5, "right"    # I
    .param p6, "bottom"    # I

    .prologue
    .line 36
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float v1, p1

    invoke-virtual {p0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v1

    int-to-float v2, p2

    invoke-virtual {p0, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 37
    .local v0, "params":Landroid/widget/LinearLayout$LayoutParams;
    int-to-float v1, p3

    invoke-virtual {p0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v1

    int-to-float v2, p4

    invoke-virtual {p0, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v2

    int-to-float v3, p5

    invoke-virtual {p0, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v3

    int-to-float v4, p6

    invoke-virtual {p0, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 38
    const/16 v1, 0x11

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 39
    return-object v0
.end method

.method public final a()Ljava/lang/String;
    .locals 3

    .prologue
    .line 56
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a:Landroid/content/Context;

    const-string v1, "userInfo"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 57
    const-string v1, "userName"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final a(Ljava/lang/String;)V
    .locals 4
    .param p1, "value"    # Ljava/lang/String;

    .prologue
    .line 49
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a:Landroid/content/Context;

    const-string v2, "userInfo"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 50
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 51
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v1, "userName"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 52
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 53
    return-void
.end method

.method public final b(II)Landroid/widget/LinearLayout$LayoutParams;
    .locals 7
    .param p1, "width"    # I
    .param p2, "height"    # I

    .prologue
    const/4 v3, 0x0

    .line 32
    move-object v0, p0

    move v1, p1

    move v2, p2

    move v4, v3

    move v5, v3

    move v6, v3

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->b(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public final b(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 5
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "left"    # I
    .param p4, "top"    # I
    .param p5, "right"    # I
    .param p6, "bottom"    # I

    .prologue
    .line 42
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 43
    .local v0, "params":Landroid/widget/LinearLayout$LayoutParams;
    int-to-float v1, p3

    invoke-virtual {p0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v1

    int-to-float v2, p4

    invoke-virtual {p0, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v2

    int-to-float v3, p5

    invoke-virtual {p0, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v3

    int-to-float v4, p6

    invoke-virtual {p0, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 44
    const/16 v1, 0x11

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 45
    return-object v0
.end method

.method public final b()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 61
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a:Landroid/content/Context;

    const-string v2, "userInfo"

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 62
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 63
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v1, "isFirstShowLoginAlert"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 64
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 65
    return-void
.end method

.method public final c()Z
    .locals 3

    .prologue
    .line 68
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a:Landroid/content/Context;

    const-string v1, "userInfo"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 69
    const-string v1, "isFirstShowLoginAlert"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public final d()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 73
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a:Landroid/content/Context;

    const-string v2, "userInfo"

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 74
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 75
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v1, "isFirstShowPayAlert"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 76
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 77
    return-void
.end method

.method public final e()Z
    .locals 3

    .prologue
    .line 80
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a:Landroid/content/Context;

    const-string v1, "userInfo"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 81
    const-string v1, "isFirstShowPayAlert"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public final f()Landroid/graphics/drawable/Drawable;
    .locals 6

    .prologue
    .line 87
    const v5, 0x3f19999a    # 0.6f

    invoke-virtual {p0, v5}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v4

    .line 88
    .local v4, "strokeWidth":I
    const/high16 v5, 0x40a00000    # 5.0f

    invoke-virtual {p0, v5}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v2

    .line 90
    .local v2, "roundRadius":I
    const-string v5, "#D4D4D4"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    .line 91
    .local v3, "strokeColor":I
    const-string v5, "#FFFFFF"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 93
    .local v1, "fillColor":I
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 94
    .local v0, "drawable":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 95
    int-to-float v5, v2

    invoke-virtual {v0, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 96
    invoke-virtual {v0, v4, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 98
    return-object v0
.end method

.method public final g()Landroid/graphics/drawable/Drawable;
    .locals 10

    .prologue
    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 104
    const/high16 v6, 0x40400000    # 3.0f

    invoke-virtual {p0, v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v5

    .line 106
    .local v5, "roundRadius":I
    const-string v6, "#0d9be1"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    .line 107
    .local v4, "pressedColor":I
    const-string v6, "#26adf0"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 109
    .local v1, "nomarlColor":I
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 110
    .local v3, "pressDrawable":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 111
    int-to-float v6, v5

    invoke-virtual {v3, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 113
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 114
    .local v2, "nomarlDrawable":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 115
    int-to-float v6, v5

    invoke-virtual {v2, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 117
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 118
    .local v0, "drawable":Landroid/graphics/drawable/StateListDrawable;
    new-array v6, v9, [I

    const v7, 0x10100a7

    aput v7, v6, v8

    invoke-virtual {v0, v6, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 119
    new-array v6, v9, [I

    const v7, -0x101009e

    aput v7, v6, v8

    invoke-virtual {v0, v6, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 121
    return-object v0
.end method

.method public final h()Landroid/graphics/drawable/Drawable;
    .locals 10

    .prologue
    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 127
    const/high16 v6, 0x40400000    # 3.0f

    invoke-virtual {p0, v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v5

    .line 129
    .local v5, "roundRadius":I
    const-string v6, "#969696"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    .line 130
    .local v4, "pressedColor":I
    const-string v6, "#CCCCCC"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 132
    .local v1, "nomarlColor":I
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 133
    .local v3, "pressDrawable":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 134
    int-to-float v6, v5

    invoke-virtual {v3, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 136
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 137
    .local v2, "nomarlDrawable":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 138
    int-to-float v6, v5

    invoke-virtual {v2, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 140
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 141
    .local v0, "drawable":Landroid/graphics/drawable/StateListDrawable;
    new-array v6, v9, [I

    const v7, 0x10100a7

    aput v7, v6, v8

    invoke-virtual {v0, v6, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 142
    new-array v6, v9, [I

    const v7, -0x101009e

    aput v7, v6, v8

    invoke-virtual {v0, v6, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 144
    return-object v0
.end method

.method public final i()Landroid/graphics/drawable/Drawable;
    .locals 12

    .prologue
    const/4 v11, 0x1

    const/4 v10, 0x0

    .line 149
    const/high16 v8, 0x3f000000    # 0.5f

    invoke-virtual {p0, v8}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v7

    .line 150
    .local v7, "strokeWidth":I
    const/high16 v8, 0x40400000    # 3.0f

    invoke-virtual {p0, v8}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v6

    .line 152
    .local v6, "roundRadius":I
    const-string v8, "#969696"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    .line 153
    .local v2, "focusedStrokeColor":I
    const-string v8, "#CCCCCC"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    .line 155
    .local v5, "normalStrokeColor":I
    const-string v8, "#FFFFFF"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    .line 157
    .local v3, "normalColor":I
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 158
    .local v1, "focusedDrawable":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 159
    int-to-float v8, v6

    invoke-virtual {v1, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 160
    invoke-virtual {v1, v7, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 162
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 163
    .local v4, "normalDrawable":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v4, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 164
    int-to-float v8, v6

    invoke-virtual {v4, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 165
    invoke-virtual {v4, v7, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 167
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 168
    .local v0, "drawable":Landroid/graphics/drawable/StateListDrawable;
    new-array v8, v11, [I

    const v9, 0x101009c

    aput v9, v8, v10

    invoke-virtual {v0, v8, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 169
    new-array v8, v11, [I

    const v9, -0x101009c

    aput v9, v8, v10

    invoke-virtual {v0, v8, v4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 171
    return-object v0
.end method
