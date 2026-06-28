.class public final Lcom/bantuxiaomi/apiadapter/channel/check/s;
.super Lcom/bantuxiaomi/apiadapter/channel/check/e;
.source "PayAlertDialogLayout.java"


# instance fields
.field private a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

.field private b:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 12
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/high16 v11, 0x41400000    # 12.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/high16 v9, 0x40800000    # 4.0f

    .line 15
    invoke-direct {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/e;-><init>(Landroid/content/Context;)V

    .line 16
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->b:Landroid/content/Context;

    .line 18
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    .line 19
    const-string v0, "\u63a5\u5165\u8981\u6c42"

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/s;->getTitle(Ljava/lang/String;)Landroid/widget/RelativeLayout;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/s;->addView(Landroid/view/View;)V

    .line 20
    const-string v0, "\u4e3a\u4e86\u4fdd\u8bc1\u6240\u6709\u6e20\u9053\u80fd\u591f\u6b63\u5e38\u7684\u663e\u793a\u652f\u4ed8\u4fe1\u606f\uff0c\u6e38\u620f\u5e94\u4ee5\u5982\u4e0b\u65b9\u5f0f\u4f20\u503c\uff1a"

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/s;->getContent(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    .line 21
    .local v7, "content":Landroid/widget/TextView;
    invoke-virtual {p0, v7}, Lcom/bantuxiaomi/apiadapter/channel/check/s;->addView(Landroid/view/View;)V

    .line 22
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->b:Landroid/content/Context;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/16 v3, 0x14

    const/4 v4, 0x2

    const/16 v5, 0x14

    const/16 v6, 0xa

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v0, v9}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v0

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v3, v9}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v3

    iget-object v4, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v4, v9}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v4

    iget-object v5, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v5, v9}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v5

    invoke-virtual {v8, v0, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->b:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v3, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    iput v10, v3, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "#787878"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v3, "\u94bb\u77f3\u7c7b\n\u5546\u54c1\uff1a60\u94bb\u77f3(6\u5143)\naccout=60\ngoodsName=\u94bb\u77f3\namount=6.0"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->b:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v3, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    iput v10, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "#787878"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v1, "\u6708\u5361\u7c7b\n\u5546\u54c1\uff1a\u6708\u5361(30\u5143)\naccout=1\ngoodsName=\u6708\u5361\namount=30.0"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p0, v8}, Lcom/bantuxiaomi/apiadapter/channel/check/s;->addView(Landroid/view/View;)V

    .line 24
    return-void
.end method

.method private a()Landroid/widget/LinearLayout;
    .locals 15

    .prologue
    const/high16 v14, 0x41400000    # 12.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/high16 v12, 0x40800000    # 4.0f

    .line 27
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->b:Landroid/content/Context;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 28
    .local v9, "layoutlayout":Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/16 v3, 0x14

    const/4 v4, 0x2

    const/16 v5, 0x14

    const/16 v6, 0xa

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 29
    const/4 v0, 0x0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 30
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v0, v12}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v0

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v3, v12}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v3

    iget-object v4, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v4, v12}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v4

    iget-object v5, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v5, v12}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v5

    invoke-virtual {v9, v0, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 32
    new-instance v8, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->b:Landroid/content/Context;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 33
    .local v8, "diamondTextView":Landroid/widget/TextView;
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    .line 34
    .local v10, "params3":Landroid/widget/LinearLayout$LayoutParams;
    iput v13, v10, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 35
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 36
    const-string v0, "#787878"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 37
    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 38
    const-string v0, "\u94bb\u77f3\u7c7b\n\u5546\u54c1\uff1a60\u94bb\u77f3(6\u5143)\naccout=60\ngoodsName=\u94bb\u77f3\namount=6.0"

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 39
    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 41
    new-instance v7, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->b:Landroid/content/Context;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 42
    .local v7, "cardTextView":Landroid/widget/TextView;
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    .line 43
    .local v11, "params4":Landroid/widget/LinearLayout$LayoutParams;
    iput v13, v11, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 44
    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 45
    const-string v0, "#787878"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 46
    invoke-virtual {v7, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 47
    const-string v0, "\u6708\u5361\u7c7b\n\u5546\u54c1\uff1a\u6708\u5361(30\u5143)\naccout=1\ngoodsName=\u6708\u5361\namount=30.0"

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 48
    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 49
    return-object v9
.end method


# virtual methods
.method public final getMyLayoutParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .prologue
    .line 55
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/s;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/16 v1, 0x12c

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method
