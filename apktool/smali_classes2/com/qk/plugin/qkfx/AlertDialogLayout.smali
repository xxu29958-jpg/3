.class Lcom/qk/plugin/qkfx/AlertDialogLayout;
.super Landroid/widget/LinearLayout;
.source "AlertDialog.java"


# static fields
.field public static final close_btn:I = 0x2714


# instance fields
.field public closeButton:Lcom/qk/plugin/qkfx/CloseButton;

.field private content:Landroid/widget/TextView;

.field public contentTextView:Landroid/widget/TextView;

.field private context:Landroid/content/Context;

.field public titleTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/16 v3, 0x14

    const/4 v1, -0x1

    const/4 v2, -0x2

    .line 89
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 90
    iput-object p1, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->context:Landroid/content/Context;

    .line 91
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->setOrientation(I)V

    .line 92
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    invoke-direct {p0}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->getContentBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 94
    const-string v0, "\u516c\u544a"

    invoke-virtual {p0, v0}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->getTitle(Ljava/lang/String;)Landroid/widget/RelativeLayout;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->addView(Landroid/view/View;)V

    .line 95
    const-string v0, "\u7531\u4e8e\u6e38\u620f\u8fd0\u8425\u8c03\u6574,\u65b0\u89d2\u8272\u6682\u65f6\u65e0\u6cd5\u8fdb\u884c\u6e38\u620f,\u7ed9\u60a8\u5e26\u6765\u4e0d\u4fbf\u656c\u8bf7\u89c1\u8c05\u3002"

    invoke-virtual {p0, v0}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->getContent(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->content:Landroid/widget/TextView;

    .line 96
    iget-object v0, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->content:Landroid/widget/TextView;

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3f99999a    # 1.2f

    invoke-virtual {v0, v4, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 97
    iget-object v7, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->content:Landroid/widget/TextView;

    const/4 v4, 0x6

    const/16 v6, 0x10

    move-object v0, p0

    move v5, v3

    invoke-virtual/range {v0 .. v6}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->createLayoutParams(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    iget-object v0, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->content:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->addView(Landroid/view/View;)V

    .line 99
    return-void
.end method

.method private getContentBackground()Landroid/graphics/drawable/Drawable;
    .locals 4

    .prologue
    .line 163
    const/high16 v3, 0x40a00000    # 5.0f

    invoke-virtual {p0, v3}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->dip2px(F)I

    move-result v2

    .line 164
    .local v2, "roundRadius":I
    const-string v3, "#FFFFFF"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 165
    .local v1, "fillColor":I
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 166
    .local v0, "drawable":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 167
    int-to-float v3, v2

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 168
    return-object v0
.end method


# virtual methods
.method public createLayoutParams(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 5
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "left"    # I
    .param p4, "top"    # I
    .param p5, "right"    # I
    .param p6, "bottom"    # I

    .prologue
    .line 107
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float v1, p1

    invoke-virtual {p0, v1}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->dip2px(F)I

    move-result v1

    int-to-float v2, p2

    invoke-virtual {p0, v2}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->dip2px(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 108
    .local v0, "params":Landroid/widget/LinearLayout$LayoutParams;
    int-to-float v1, p3

    invoke-virtual {p0, v1}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->dip2px(F)I

    move-result v1

    int-to-float v2, p4

    invoke-virtual {p0, v2}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->dip2px(F)I

    move-result v2

    int-to-float v3, p5

    invoke-virtual {p0, v3}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->dip2px(F)I

    move-result v3

    .line 109
    int-to-float v4, p6

    invoke-virtual {p0, v4}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->dip2px(F)I

    move-result v4

    .line 108
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 110
    return-object v0
.end method

.method public dip2px(F)I
    .locals 3
    .param p1, "dpValue"    # F

    .prologue
    .line 114
    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_0

    .line 115
    float-to-int v1, p1

    .line 118
    :goto_0
    return v1

    .line 117
    :cond_0
    iget-object v1, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v0, v1, Landroid/util/DisplayMetrics;->density:F

    .line 118
    .local v0, "scale":F
    mul-float v1, p1, v0

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    float-to-int v1, v1

    goto :goto_0
.end method

.method public getContent(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 8
    .param p1, "content"    # Ljava/lang/String;

    .prologue
    const/16 v3, 0x14

    const/4 v4, 0x0

    .line 153
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->contentTextView:Landroid/widget/TextView;

    .line 154
    iget-object v7, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->contentTextView:Landroid/widget/TextView;

    .line 155
    const/4 v1, -0x1

    const/4 v2, -0x2

    move-object v0, p0

    move v5, v3

    move v6, v4

    invoke-virtual/range {v0 .. v6}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->createLayoutParams(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    iget-object v0, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->contentTextView:Landroid/widget/TextView;

    const-string v1, "#757575"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 157
    iget-object v0, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->contentTextView:Landroid/widget/TextView;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 158
    iget-object v0, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->contentTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 159
    iget-object v0, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->contentTextView:Landroid/widget/TextView;

    return-object v0
.end method

.method public getMyLayoutParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 7

    .prologue
    const/4 v3, 0x0

    .line 102
    const/16 v1, 0x12c

    const/4 v2, -0x2

    move-object v0, p0

    move v4, v3

    move v5, v3

    move v6, v3

    invoke-virtual/range {v0 .. v6}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->createLayoutParams(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public getTitle(Ljava/lang/String;)Landroid/widget/RelativeLayout;
    .locals 10
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    const/4 v9, 0x0

    const/4 v8, -0x1

    const/4 v7, -0x2

    const/high16 v6, 0x41200000    # 10.0f

    const/high16 v5, 0x41a00000    # 20.0f

    .line 123
    new-instance v0, Landroid/widget/RelativeLayout;

    iget-object v3, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->context:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 124
    .local v0, "layout":Landroid/widget/RelativeLayout;
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v8, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->titleTextView:Landroid/widget/TextView;

    .line 127
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v8, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 129
    .local v1, "params1":Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v3, 0xd

    invoke-virtual {v1, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 130
    invoke-virtual {p0, v6}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->dip2px(F)I

    move-result v3

    invoke-virtual {p0, v6}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->dip2px(F)I

    move-result v4

    invoke-virtual {v1, v9, v3, v9, v4}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    .line 131
    iget-object v3, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 132
    iget-object v3, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->titleTextView:Landroid/widget/TextView;

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 133
    iget-object v3, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->titleTextView:Landroid/widget/TextView;

    const-string v4, "#303030"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 134
    iget-object v3, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->titleTextView:Landroid/widget/TextView;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 135
    iget-object v3, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 137
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    .line 138
    invoke-virtual {p0, v5}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->dip2px(F)I

    move-result v3

    invoke-virtual {p0, v5}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->dip2px(F)I

    move-result v4

    .line 137
    invoke-direct {v2, v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 139
    .local v2, "params2":Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v3, 0xb

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 140
    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 141
    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {p0, v3}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->dip2px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 142
    new-instance v3, Lcom/qk/plugin/qkfx/CloseButton;

    iget-object v4, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Lcom/qk/plugin/qkfx/CloseButton;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->closeButton:Lcom/qk/plugin/qkfx/CloseButton;

    .line 143
    iget-object v3, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->closeButton:Lcom/qk/plugin/qkfx/CloseButton;

    invoke-virtual {p0, v5}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->dip2px(F)I

    move-result v4

    invoke-virtual {p0, v5}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->dip2px(F)I

    move-result v5

    invoke-virtual {p0, v6}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->dip2px(F)I

    move-result v6

    invoke-virtual {v3, v4, v5, v6}, Lcom/qk/plugin/qkfx/CloseButton;->init(III)V

    .line 144
    iget-object v3, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->closeButton:Lcom/qk/plugin/qkfx/CloseButton;

    invoke-virtual {v3, v2}, Lcom/qk/plugin/qkfx/CloseButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    iget-object v3, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->closeButton:Lcom/qk/plugin/qkfx/CloseButton;

    const/16 v4, 0x2714

    invoke-virtual {v3, v4}, Lcom/qk/plugin/qkfx/CloseButton;->setId(I)V

    .line 147
    iget-object v3, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 148
    iget-object v3, p0, Lcom/qk/plugin/qkfx/AlertDialogLayout;->closeButton:Lcom/qk/plugin/qkfx/CloseButton;

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 149
    return-object v0
.end method
