.class public final Lcom/bantuxiaomi/apiadapter/channel/check/ab;
.super Lcom/bantuxiaomi/apiadapter/channel/check/e;
.source "WarnAlertDialogLayout.java"


# instance fields
.field private a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

.field private b:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/16 v3, 0x14

    .line 14
    invoke-direct {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/e;-><init>(Landroid/content/Context;)V

    .line 15
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/ab;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    .line 16
    const-string v0, "\u53d1\u73b0\u63a5\u5165\u95ee\u9898"

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/ab;->getTitle(Ljava/lang/String;)Landroid/widget/RelativeLayout;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/ab;->addView(Landroid/view/View;)V

    .line 17
    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/ab;->getContent(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/ab;->b:Landroid/widget/TextView;

    .line 18
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/ab;->b:Landroid/widget/TextView;

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3f99999a    # 1.2f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 19
    iget-object v7, p0, Lcom/bantuxiaomi/apiadapter/channel/check/ab;->b:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/ab;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v4, 0x6

    const/16 v6, 0x10

    move v5, v3

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 20
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/ab;->b:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/ab;->addView(Landroid/view/View;)V

    .line 21
    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 1
    .param p1, "str"    # Ljava/lang/String;

    .prologue
    .line 24
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/ab;->b:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 25
    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;)V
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
    .line 28
    .local p1, "problems":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 29
    .local v1, "sb":Ljava/lang/StringBuilder;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 36
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/ab;->b:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 37
    return-void

    .line 30
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-eq v0, v2, :cond_1

    .line 31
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

    .line 29
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 33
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

.method public final getMyLayoutParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .prologue
    .line 41
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/ab;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/16 v1, 0x12c

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method
