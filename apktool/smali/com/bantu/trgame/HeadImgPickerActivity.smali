.class public Lcom/bantu/trgame/HeadImgPickerActivity;
.super Landroid/app/Activity;
.source "HeadImgPickerActivity.java"


# static fields
.field static i:I


# instance fields
.field button1:Landroid/widget/Button;

.field button2:Landroid/widget/Button;

.field mAttacher:Luk/co/senab/photoview/PhotoViewAttacher;

.field mImageView:Landroid/widget/ImageView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 76
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onActivityResult resultCode:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ContentValues"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    return-void

    :cond_0
    const/16 p2, 0x6f

    if-eq p1, p2, :cond_1

    const/16 p2, 0x7b

    if-eq p1, p2, :cond_1

    goto :goto_0

    .line 92
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onActivityResult:\u76f8\u518c "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    invoke-virtual {p0}, Lcom/bantu/trgame/HeadImgPickerActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    .line 95
    :try_start_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 97
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 99
    iget-object p2, p0, Lcom/bantu/trgame/HeadImgPickerActivity;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 100
    iget-object p1, p0, Lcom/bantu/trgame/HeadImgPickerActivity;->mImageView:Landroid/widget/ImageView;

    sget-object p2, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 102
    iget-object p1, p0, Lcom/bantu/trgame/HeadImgPickerActivity;->mAttacher:Luk/co/senab/photoview/PhotoViewAttacher;

    invoke-virtual {p1}, Luk/co/senab/photoview/PhotoViewAttacher;->update()V

    .line 103
    iget-object p1, p0, Lcom/bantu/trgame/HeadImgPickerActivity;->mAttacher:Luk/co/senab/photoview/PhotoViewAttacher;

    sget-object p2, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, p2}, Luk/co/senab/photoview/PhotoViewAttacher;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 105
    iget-object p1, p0, Lcom/bantu/trgame/HeadImgPickerActivity;->button2:Landroid/widget/Button;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setEnabled(Z)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 110
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 120
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 121
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/4 v1, 0x0

    .line 122
    invoke-virtual {p0, v1, v0}, Lcom/bantu/trgame/HeadImgPickerActivity;->setResult(ILandroid/content/Intent;)V

    .line 123
    invoke-virtual {p0}, Lcom/bantu/trgame/HeadImgPickerActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 39
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 40
    sget p1, Lcom/bantu/trssgshz/R$layout;->activity_header_img_picker:I

    invoke-virtual {p0, p1}, Lcom/bantu/trgame/HeadImgPickerActivity;->setContentView(I)V

    .line 41
    sget p1, Lcom/bantu/trssgshz/R$id;->button:I

    invoke-virtual {p0, p1}, Lcom/bantu/trgame/HeadImgPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/bantu/trgame/HeadImgPickerActivity;->button1:Landroid/widget/Button;

    .line 42
    sget p1, Lcom/bantu/trssgshz/R$id;->button2:I

    invoke-virtual {p0, p1}, Lcom/bantu/trgame/HeadImgPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/bantu/trgame/HeadImgPickerActivity;->button2:Landroid/widget/Button;

    .line 43
    sget p1, Lcom/bantu/trssgshz/R$id;->imageView:I

    invoke-virtual {p0, p1}, Lcom/bantu/trgame/HeadImgPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/bantu/trgame/HeadImgPickerActivity;->mImageView:Landroid/widget/ImageView;

    .line 44
    new-instance p1, Luk/co/senab/photoview/PhotoViewAttacher;

    iget-object v0, p0, Lcom/bantu/trgame/HeadImgPickerActivity;->mImageView:Landroid/widget/ImageView;

    invoke-direct {p1, v0}, Luk/co/senab/photoview/PhotoViewAttacher;-><init>(Landroid/widget/ImageView;)V

    iput-object p1, p0, Lcom/bantu/trgame/HeadImgPickerActivity;->mAttacher:Luk/co/senab/photoview/PhotoViewAttacher;

    .line 46
    iget-object p1, p0, Lcom/bantu/trgame/HeadImgPickerActivity;->button1:Landroid/widget/Button;

    new-instance v0, Lcom/bantu/trgame/HeadImgPickerActivity$1;

    invoke-direct {v0, p0}, Lcom/bantu/trgame/HeadImgPickerActivity$1;-><init>(Lcom/bantu/trgame/HeadImgPickerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 55
    iget-object p1, p0, Lcom/bantu/trgame/HeadImgPickerActivity;->button2:Landroid/widget/Button;

    new-instance v0, Lcom/bantu/trgame/HeadImgPickerActivity$2;

    invoke-direct {v0, p0}, Lcom/bantu/trgame/HeadImgPickerActivity$2;-><init>(Lcom/bantu/trgame/HeadImgPickerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    iget-object p1, p0, Lcom/bantu/trgame/HeadImgPickerActivity;->button2:Landroid/widget/Button;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method
