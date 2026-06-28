.class public Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/entry/Image;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ThumbnailFormat"
.end annotation


# static fields
.field public static final FORMAT_JPEG:I = 0x0

.field public static final FORMAT_PNG:I = 0x1

.field public static final QUALITY_DEFAULT:I = 0x50

.field public static final THUMBNAIL_MAX_HEIGHT:I = 0x2

.field public static final THUMBNAIL_MAX_LENGTH:I = 0x0

.field public static final THUMBNAIL_MAX_WIDTH:I = 0x1

.field public static final THUMBNAIL_MAX_WIDTH_HEIGHT:I = 0x3

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private mImageFormat:I

.field private mImageQuality:I

.field private mMaxHeight:I

.field private mMaxLength:I

.field private mMaxWidth:I

.field private mThumbnailType:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mMaxWidth:I

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mMaxHeight:I

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mMaxLength:I

    const/16 v0, 0x50

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mImageQuality:I

    return-void
.end method

.method public static getMaxHeightThumnail(II)Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;
    .locals 10

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p0}, Ljava/lang/Integer;-><init>(I)V

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v2, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v8, v4

    aput-object v1, v8, v0

    const-class v9, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;

    const/4 v4, 0x0

    const/4 v6, 0x1

    const/16 v7, 0x248

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;

    return-object p0

    :cond_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;-><init>()V

    iput p0, v0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mMaxWidth:I

    iput v2, v0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mThumbnailType:I

    iput p1, v0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mImageFormat:I

    return-object v0
.end method

.method public static getMaxLengthThumnail(II)Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;
    .locals 11

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p0}, Ljava/lang/Integer;-><init>(I)V

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object v0, v3, v10

    const/4 v0, 0x1

    aput-object v1, v3, v0

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v2, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v8, v10

    aput-object v1, v8, v0

    const-class v9, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;

    const/4 v4, 0x0

    const/4 v6, 0x1

    const/16 v7, 0x246

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;

    return-object p0

    :cond_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;-><init>()V

    iput p0, v0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mMaxLength:I

    iput v10, v0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mThumbnailType:I

    iput p1, v0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mImageFormat:I

    return-object v0
.end method

.method public static getMaxWidthHeightThumnail(III)Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;
    .locals 11

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p0}, Ljava/lang/Integer;-><init>(I)V

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p1}, Ljava/lang/Integer;-><init>(I)V

    new-instance v2, Ljava/lang/Integer;

    invoke-direct {v2, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 v3, 0x3

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v1, 0x2

    aput-object v2, v4, v1

    sget-object v6, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v9, v3, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v9, v5

    aput-object v2, v9, v0

    aput-object v2, v9, v1

    const-class v10, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;

    const/4 v5, 0x0

    const/4 v7, 0x1

    const/16 v8, 0x245

    invoke-static/range {v4 .. v10}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;

    return-object p0

    :cond_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;-><init>()V

    iput p0, v0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mMaxWidth:I

    iput p1, v0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mMaxHeight:I

    iput v3, v0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mThumbnailType:I

    iput p2, v0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mImageFormat:I

    return-object v0
.end method

.method public static getMaxWidthThumnail(II)Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;
    .locals 10

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p0}, Ljava/lang/Integer;-><init>(I)V

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v2, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v8, v4

    aput-object v1, v8, v0

    const-class v9, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;

    const/4 v4, 0x0

    const/4 v6, 0x1

    const/16 v7, 0x247

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object p0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;

    return-object p0

    :cond_0
    new-instance v1, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;

    invoke-direct {v1}, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;-><init>()V

    iput p0, v1, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mMaxWidth:I

    iput v0, v1, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mThumbnailType:I

    iput p1, v1, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mImageFormat:I

    return-object v1
.end method


# virtual methods
.method public checkFormat()Z
    .locals 4

    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mImageFormat:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    if-eq v0, v2, :cond_0

    return v1

    :cond_0
    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mThumbnailType:I

    if-nez v0, :cond_1

    iget v3, p0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mMaxLength:I

    if-lez v3, :cond_1

    return v2

    :cond_1
    if-ne v0, v2, :cond_2

    iget v3, p0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mMaxWidth:I

    if-lez v3, :cond_2

    return v2

    :cond_2
    const/4 v3, 0x2

    if-ne v0, v3, :cond_3

    iget v3, p0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mMaxHeight:I

    if-lez v3, :cond_3

    return v2

    :cond_3
    const/4 v3, 0x3

    if-ne v0, v3, :cond_4

    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mMaxWidth:I

    if-lez v0, :cond_4

    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mMaxHeight:I

    if-lez v0, :cond_4

    return v2

    :cond_4
    return v1
.end method

.method getThumbnailFormatProperty()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0x249

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->checkFormat()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    return-object v0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, v2, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mImageFormat:I

    const/4 v3, 0x1

    if-nez v1, :cond_2

    const-string v1, "jpeg"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_2
    if-ne v1, v3, :cond_3

    const-string v1, "png"

    goto :goto_0

    :cond_3
    :goto_1
    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v2, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mThumbnailType:I

    if-nez v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "l"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mMaxLength:I

    :goto_2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    :cond_4
    const-string v4, "w"

    if-ne v1, v3, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mMaxWidth:I

    goto :goto_2

    :cond_5
    const/4 v3, 0x2

    const-string v5, "h"

    if-ne v1, v3, :cond_6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_3
    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mMaxHeight:I

    goto :goto_2

    :cond_6
    const/4 v3, 0x3

    if-ne v1, v3, :cond_7

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mMaxWidth:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :cond_7
    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "q"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mImageQuality:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setImageQuality(I)V
    .locals 1

    const/16 v0, 0x64

    if-gt p1, v0, :cond_0

    if-gez p1, :cond_1

    :cond_0
    const/16 v0, 0x50

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mImageQuality:I

    :cond_1
    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/Image$ThumbnailFormat;->mImageQuality:I

    return-void
.end method
