.class Lcom/bantu/trgame/HeadImgPickerActivity$2;
.super Ljava/lang/Object;
.source "HeadImgPickerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantu/trgame/HeadImgPickerActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bantu/trgame/HeadImgPickerActivity;


# direct methods
.method constructor <init>(Lcom/bantu/trgame/HeadImgPickerActivity;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/bantu/trgame/HeadImgPickerActivity$2;->this$0:Lcom/bantu/trgame/HeadImgPickerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 58
    iget-object p1, p0, Lcom/bantu/trgame/HeadImgPickerActivity$2;->this$0:Lcom/bantu/trgame/HeadImgPickerActivity;

    iget-object p1, p1, Lcom/bantu/trgame/HeadImgPickerActivity;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->buildDrawingCache()V

    .line 59
    iget-object p1, p0, Lcom/bantu/trgame/HeadImgPickerActivity$2;->this$0:Lcom/bantu/trgame/HeadImgPickerActivity;

    iget-object p1, p1, Lcom/bantu/trgame/HeadImgPickerActivity;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 60
    iget-object v0, p0, Lcom/bantu/trgame/HeadImgPickerActivity$2;->this$0:Lcom/bantu/trgame/HeadImgPickerActivity;

    iget-object v0, v0, Lcom/bantu/trgame/HeadImgPickerActivity;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->destroyDrawingCache()V

    const/16 v0, 0x100

    const/4 v1, 0x1

    .line 61
    invoke-static {p1, v0, v0, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 63
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 64
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x50

    invoke-virtual {p1, v1, v2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 66
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v1, "image_data"

    .line 67
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[B)Landroid/content/Intent;

    .line 68
    iget-object v0, p0, Lcom/bantu/trgame/HeadImgPickerActivity$2;->this$0:Lcom/bantu/trgame/HeadImgPickerActivity;

    const/4 v1, -0x1

    invoke-virtual {v0, v1, p1}, Lcom/bantu/trgame/HeadImgPickerActivity;->setResult(ILandroid/content/Intent;)V

    .line 69
    iget-object p1, p0, Lcom/bantu/trgame/HeadImgPickerActivity$2;->this$0:Lcom/bantu/trgame/HeadImgPickerActivity;

    invoke-virtual {p1}, Lcom/bantu/trgame/HeadImgPickerActivity;->finish()V

    return-void
.end method
