.class final Lcom/bantuxiaomi/apiadapter/channel/check/w$a;
.super Landroid/text/style/UnderlineSpan;
.source "PrivaceDialogLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/w;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/channel/check/w;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/channel/check/w;)V
    .locals 0

    .prologue
    .line 379
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w$a;->a:Lcom/bantuxiaomi/apiadapter/channel/check/w;

    invoke-direct {p0}, Landroid/text/style/UnderlineSpan;-><init>()V

    return-void
.end method


# virtual methods
.method public final updateDrawState(Landroid/text/TextPaint;)V
    .locals 1
    .param p1, "ds"    # Landroid/text/TextPaint;

    .prologue
    .line 385
    iget v0, p1, Landroid/text/TextPaint;->linkColor:I

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 387
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    .line 389
    return-void
.end method
