.class final Lcom/bantuxiaomi/apiadapter/channel/check/m;
.super Landroid/graphics/drawable/Drawable;
.source "CloseButton.java"


# instance fields
.field private a:Landroid/graphics/Paint;

.field private b:Landroid/graphics/Canvas;

.field private c:Landroid/graphics/Bitmap;

.field private d:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .prologue
    .line 49
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 50
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/m;->a:Landroid/graphics/Paint;

    .line 51
    const/16 v0, 0x1e0

    const/16 v1, 0x356

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/m;->c:Landroid/graphics/Bitmap;

    .line 52
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0}, Landroid/graphics/Canvas;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/m;->b:Landroid/graphics/Canvas;

    .line 53
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/m;->b:Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/m;->c:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 55
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/m;->c:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/m;->c:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/m;->d:I

    .line 56
    return-void
.end method


# virtual methods
.method public final a(IIILjava/lang/String;)V
    .locals 6
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "size"    # I
    .param p4, "backgroundColor"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x0

    .line 59
    div-int/lit8 p3, p3, 0x2

    .line 60
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/m;->a:Landroid/graphics/Paint;

    invoke-static {p4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 61
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/m;->a:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 62
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/m;->b:Landroid/graphics/Canvas;

    int-to-float v3, p1

    int-to-float v4, p2

    iget-object v5, p0, Lcom/bantuxiaomi/apiadapter/channel/check/m;->a:Landroid/graphics/Paint;

    move v2, v1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 63
    new-instance v5, Landroid/graphics/Paint;

    const/4 v0, 0x4

    invoke-direct {v5, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 64
    .local v5, "linePaint":Landroid/graphics/Paint;
    const-string v0, "#8B8B7A"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 65
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 66
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 67
    const/4 v0, 0x1

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 68
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/m;->b:Landroid/graphics/Canvas;

    div-int/lit8 v1, p1, 0x2

    sub-int/2addr v1, p3

    int-to-float v1, v1

    div-int/lit8 v2, p2, 0x2

    sub-int/2addr v2, p3

    int-to-float v2, v2

    div-int/lit8 v3, p1, 0x2

    add-int/2addr v3, p3

    int-to-float v3, v3

    div-int/lit8 v4, p2, 0x2

    add-int/2addr v4, p3

    int-to-float v4, v4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 69
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/m;->b:Landroid/graphics/Canvas;

    div-int/lit8 v1, p1, 0x2

    sub-int/2addr v1, p3

    int-to-float v1, v1

    div-int/lit8 v2, p2, 0x2

    add-int/2addr v2, p3

    int-to-float v2, v2

    div-int/lit8 v3, p1, 0x2

    add-int/2addr v3, p3

    int-to-float v3, v3

    div-int/lit8 v4, p2, 0x2

    sub-int/2addr v4, p3

    int-to-float v4, v4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 70
    return-void
.end method

.method public final draw(Landroid/graphics/Canvas;)V
    .locals 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    const/4 v2, 0x0

    .line 74
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/m;->c:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 75
    return-void
.end method

.method public final getIntrinsicHeight()I
    .locals 1

    .prologue
    .line 84
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/m;->d:I

    return v0
.end method

.method public final getIntrinsicWidth()I
    .locals 1

    .prologue
    .line 79
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/m;->d:I

    return v0
.end method

.method public final getOpacity()I
    .locals 1

    .prologue
    .line 99
    const/4 v0, -0x3

    return v0
.end method

.method public final setAlpha(I)V
    .locals 1
    .param p1, "alpha"    # I

    .prologue
    .line 89
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/m;->a:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 90
    return-void
.end method

.method public final setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1
    .param p1, "cf"    # Landroid/graphics/ColorFilter;

    .prologue
    .line 94
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/m;->a:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 95
    return-void
.end method
