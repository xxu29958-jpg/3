.class public final Lcom/bantuxiaomi/apiadapter/channel/check/l;
.super Landroid/widget/Button;
.source "CloseButton.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/16 v1, 0x3c

    .line 19
    invoke-direct {p0, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 20
    const/16 v0, 0x1a

    invoke-static {v1, v1, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/l;->b(III)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/l;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 21
    return-void
.end method

.method private static b(III)Landroid/graphics/drawable/Drawable;
    .locals 7
    .param p0, "width"    # I
    .param p1, "height"    # I
    .param p2, "size"    # I

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 29
    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/m;

    invoke-direct {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/m;-><init>()V

    .line 31
    .local v1, "normalDrawable":Lcom/bantuxiaomi/apiadapter/channel/check/m;
    const-string v3, "#FFFFFF"

    invoke-virtual {v1, p0, p1, p2, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/m;->a(IIILjava/lang/String;)V

    .line 32
    new-instance v2, Lcom/bantuxiaomi/apiadapter/channel/check/m;

    invoke-direct {v2}, Lcom/bantuxiaomi/apiadapter/channel/check/m;-><init>()V

    .line 33
    .local v2, "pressedDrawable":Lcom/bantuxiaomi/apiadapter/channel/check/m;
    const-string v3, "#FFFFFF"

    invoke-virtual {v2, p0, p1, p2, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/m;->a(IIILjava/lang/String;)V

    .line 35
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 36
    .local v0, "drawable":Landroid/graphics/drawable/StateListDrawable;
    new-array v3, v6, [I

    const v4, 0x10100a7

    aput v4, v3, v5

    invoke-virtual {v0, v3, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 37
    new-array v3, v6, [I

    const v4, -0x101009e

    aput v4, v3, v5

    invoke-virtual {v0, v3, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 38
    return-object v0
.end method


# virtual methods
.method public final a(III)V
    .locals 1
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "size"    # I

    .prologue
    .line 24
    invoke-static {p1, p2, p3}, Lcom/bantuxiaomi/apiadapter/channel/check/l;->b(III)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/l;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 25
    return-void
.end method
