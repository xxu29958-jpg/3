.class public final Lcom/bantuxiaomi/apiadapter/channel/check/aa;
.super Lcom/bantuxiaomi/apiadapter/channel/check/d;
.source "ToolBarButton.java"


# instance fields
.field private a:Lcom/bantuxiaomi/apiadapter/channel/check/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/16 v2, 0x28

    const/4 v1, 0x1

    .line 18
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;-><init>(Landroid/content/Context;C)V

    .line 19
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/aa;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    .line 20
    const/4 v0, -0x1

    invoke-super {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->e(I)V

    .line 21
    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/aa;->setTextSize(F)V

    .line 22
    invoke-super {p0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->g(I)V

    .line 23
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-super {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a(Ljava/lang/Boolean;)V

    .line 24
    const-string v0, "#d000C2EB"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-super {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a(I)V

    .line 25
    const-string v0, "#d000677D"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-super {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->b(I)V

    .line 26
    const-string v0, "QUICK"

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/aa;->setText(Ljava/lang/CharSequence;)V

    .line 27
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/aa;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v0, v2, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/aa;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 28
    invoke-virtual {p0}, Lcom/bantuxiaomi/apiadapter/channel/check/aa;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 29
    return-void
.end method


# virtual methods
.method public final bridge synthetic a(F)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a(F)V

    return-void
.end method

.method public final bridge synthetic a(I)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a(I)V

    return-void
.end method

.method public final bridge synthetic a(Ljava/lang/Boolean;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a(Ljava/lang/Boolean;)V

    return-void
.end method

.method public final bridge synthetic a(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public final bridge synthetic b(I)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->b(I)V

    return-void
.end method

.method public final bridge synthetic b(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->b(Ljava/lang/String;)V

    return-void
.end method

.method public final bridge synthetic c(I)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->c(I)V

    return-void
.end method

.method public final bridge synthetic c(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->c(Ljava/lang/String;)V

    return-void
.end method

.method public final bridge synthetic d(I)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->d(I)V

    return-void
.end method

.method public final bridge synthetic d(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->d(Ljava/lang/String;)V

    return-void
.end method

.method public final bridge synthetic e(I)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->e(I)V

    return-void
.end method

.method public final bridge synthetic f(I)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->f(I)V

    return-void
.end method

.method public final bridge synthetic g(I)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->g(I)V

    return-void
.end method
