.class public abstract Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;
.super Ljava/lang/Object;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field protected a:I

.field protected b:I

.field protected c:Landroid/graphics/Bitmap;

.field protected d:Landroid/graphics/BitmapShader;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;->a:I

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;->b:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;->c:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;->d:Landroid/graphics/BitmapShader;

    return-void
.end method


# virtual methods
.method a(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .locals 12

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p3}, Ljava/lang/Integer;-><init>(I)V

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 v5, 0x1

    aput-object v0, v3, v5

    const/4 v0, 0x2

    aput-object v1, v3, v0

    move v1, v5

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v2, [Ljava/lang/Class;

    const-class v2, Landroid/graphics/Bitmap;

    aput-object v2, v8, v4

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v8, v1

    aput-object v2, v8, v0

    const-class v9, Landroid/graphics/Bitmap;

    const/4 v6, 0x0

    const/16 v7, 0x848

    move-object v4, p0

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1

    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    return-object v0

    :cond_1
    iput-object p1, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;->c:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-le p2, v1, :cond_2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    :cond_2
    iput p2, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;->a:I

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    if-le p3, p2, :cond_3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    :cond_3
    iput p3, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;->b:I

    iget p2, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;->a:I

    int-to-float p2, p2

    const/high16 p3, 0x3f800000    # 1.0f

    mul-float/2addr p2, p3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr p2, v1

    iget v1, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;->b:I

    int-to-float v1, v1

    mul-float/2addr v1, p3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    int-to-float p3, p3

    div-float/2addr v1, p3

    new-instance v10, Landroid/graphics/Matrix;

    invoke-direct {v10}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v10, p2, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    new-instance p2, Landroid/graphics/BitmapShader;

    sget-object p3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v1, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {p2, p1, p3, v1}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object p2, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;->d:Landroid/graphics/BitmapShader;

    invoke-virtual {p2, v10}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    const/4 v11, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v5, p1

    invoke-static/range {v5 .. v11}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    iget p2, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;->a:I

    iget p3, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;->b:I

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p3, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    new-instance p3, Landroid/graphics/Canvas;

    invoke-direct {p3, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, p3, p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;->a(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;)V

    iput-object v0, v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;->c:Landroid/graphics/Bitmap;

    return-object p2
.end method

.method public a()Landroid/graphics/BitmapShader;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;->d:Landroid/graphics/BitmapShader;

    return-object v0
.end method

.method public abstract a(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;)V
.end method

.method public b()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;->c:Landroid/graphics/Bitmap;

    return-object v0
.end method
