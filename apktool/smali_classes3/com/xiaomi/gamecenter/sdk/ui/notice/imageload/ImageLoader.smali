.class public Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader$ImgCallback;
    }
.end annotation


# static fields
.field private static final GIF_TAG:Ljava/lang/String; = "download/Wali"

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bindImagePlaceHolder(Landroid/content/Context;Landroid/widget/ImageView;I)V
    .locals 9

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 p0, 0x1

    aput-object p1, v2, p0

    const/4 v4, 0x2

    aput-object v0, v2, v4

    move v0, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Landroid/content/Context;

    aput-object v1, v7, v3

    const-class v1, Landroid/widget/ImageView;

    aput-object v1, v7, p0

    sget-object p0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p0, v7, v0

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x682

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p0

    iget-boolean p0, p0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    :try_start_0
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    :cond_1
    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method public static loadImage(Landroid/content/Context;Landroid/widget/ImageView;Lcom/xiaomi/gamecenter/sdk/entry/Image;)V
    .locals 8

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    const/4 v4, 0x2

    aput-object p2, v1, v4

    move v5, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    const-class v0, Landroid/widget/ImageView;

    aput-object v0, v6, v5

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/Image;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x683

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->loadImage(Landroid/content/Context;Landroid/widget/ImageView;Lcom/xiaomi/gamecenter/sdk/entry/Image;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;)V

    return-void
.end method

.method public static loadImage(Landroid/content/Context;Landroid/widget/ImageView;Lcom/xiaomi/gamecenter/sdk/entry/Image;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, p3

    new-instance v2, Ljava/lang/Integer;

    invoke-direct {v2, v3}, Ljava/lang/Integer;-><init>(I)V

    new-instance v4, Ljava/lang/Integer;

    move/from16 v5, p4

    invoke-direct {v4, v5}, Ljava/lang/Integer;-><init>(I)V

    new-instance v6, Ljava/lang/Integer;

    move/from16 v7, p5

    invoke-direct {v6, v7}, Ljava/lang/Integer;-><init>(I)V

    const/4 v8, 0x7

    new-array v9, v8, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object v0, v9, v10

    const/4 v11, 0x1

    aput-object v1, v9, v11

    const/4 v12, 0x2

    aput-object p2, v9, v12

    const/4 v13, 0x3

    aput-object v2, v9, v13

    const/4 v2, 0x4

    aput-object v4, v9, v2

    const/4 v4, 0x5

    aput-object v6, v9, v4

    const/4 v6, 0x6

    aput-object p6, v9, v6

    move v14, v11

    sget-object v11, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v8, [Ljava/lang/Class;

    const-class v15, Landroid/content/Context;

    aput-object v15, v8, v10

    const-class v10, Landroid/widget/ImageView;

    aput-object v10, v8, v14

    const-class v10, Lcom/xiaomi/gamecenter/sdk/entry/Image;

    aput-object v10, v8, v12

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v8, v13

    aput-object v10, v8, v2

    aput-object v10, v8, v4

    const-class v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;

    aput-object v2, v8, v6

    sget-object v15, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x0

    const/4 v12, 0x1

    const/16 v13, 0x684

    move-object v14, v8

    invoke-static/range {v9 .. v15}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v2

    iget-boolean v2, v2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    return-void

    :cond_0
    if-nez p2, :cond_1

    invoke-static {v0, v1, v3}, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->bindImagePlaceHolder(Landroid/content/Context;Landroid/widget/ImageView;I)V

    return-void

    :cond_1
    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/entry/Image;->getImagePath()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v6, p6

    move v4, v5

    move v5, v7

    invoke-static/range {v0 .. v6}, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->loadImage(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;)V

    return-void
.end method

.method public static loadImage(Landroid/content/Context;Landroid/widget/ImageView;Lcom/xiaomi/gamecenter/sdk/entry/Image;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;ZZ)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, p3

    new-instance v2, Ljava/lang/Integer;

    invoke-direct {v2, v3}, Ljava/lang/Integer;-><init>(I)V

    new-instance v4, Ljava/lang/Integer;

    move/from16 v5, p4

    invoke-direct {v4, v5}, Ljava/lang/Integer;-><init>(I)V

    new-instance v6, Ljava/lang/Integer;

    move/from16 v7, p5

    invoke-direct {v6, v7}, Ljava/lang/Integer;-><init>(I)V

    new-instance v8, Ljava/lang/Byte;

    move/from16 v9, p7

    invoke-direct {v8, v9}, Ljava/lang/Byte;-><init>(B)V

    new-instance v10, Ljava/lang/Byte;

    move/from16 v11, p8

    invoke-direct {v10, v11}, Ljava/lang/Byte;-><init>(B)V

    const/16 v12, 0x9

    new-array v13, v12, [Ljava/lang/Object;

    const/4 v14, 0x0

    aput-object v0, v13, v14

    const/4 v15, 0x1

    aput-object v1, v13, v15

    const/16 v16, 0x2

    aput-object p2, v13, v16

    const/16 v17, 0x3

    aput-object v2, v13, v17

    const/4 v2, 0x4

    aput-object v4, v13, v2

    const/4 v4, 0x5

    aput-object v6, v13, v4

    const/4 v6, 0x6

    aput-object p6, v13, v6

    const/16 v18, 0x7

    aput-object v8, v13, v18

    const/16 v8, 0x8

    aput-object v10, v13, v8

    move v10, v15

    sget-object v15, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v12, v12, [Ljava/lang/Class;

    const-class v19, Landroid/content/Context;

    aput-object v19, v12, v14

    const-class v14, Landroid/widget/ImageView;

    aput-object v14, v12, v10

    const-class v10, Lcom/xiaomi/gamecenter/sdk/entry/Image;

    aput-object v10, v12, v16

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v12, v17

    aput-object v10, v12, v2

    aput-object v10, v12, v4

    const-class v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;

    aput-object v2, v12, v6

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v2, v12, v18

    aput-object v2, v12, v8

    sget-object v19, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v14, 0x0

    const/16 v16, 0x1

    const/16 v17, 0x685

    move-object/from16 v18, v12

    invoke-static/range {v13 .. v19}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v2

    iget-boolean v2, v2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    return-void

    :cond_0
    if-nez p2, :cond_1

    invoke-static {v0, v1, v3}, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->bindImagePlaceHolder(Landroid/content/Context;Landroid/widget/ImageView;I)V

    return-void

    :cond_1
    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/entry/Image;->getImagePath()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v6, p6

    move v4, v5

    move v5, v7

    move v7, v9

    move v8, v11

    invoke-static/range {v0 .. v8}, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->loadImage(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;ZZ)V

    return-void
.end method

.method public static loadImage(Landroid/content/Context;Landroid/widget/ImageView;Lcom/xiaomi/gamecenter/sdk/entry/Image;ILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;)V
    .locals 9

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p3}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x5

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v4, 0x1

    aput-object p1, v2, v4

    const/4 v5, 0x2

    aput-object p2, v2, v5

    const/4 v6, 0x3

    aput-object v0, v2, v6

    const/4 v0, 0x4

    aput-object p4, v2, v0

    move v7, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v1, v1, [Ljava/lang/Class;

    const-class v8, Landroid/content/Context;

    aput-object v8, v1, v3

    const-class v3, Landroid/widget/ImageView;

    aput-object v3, v1, v7

    const-class v3, Lcom/xiaomi/gamecenter/sdk/entry/Image;

    aput-object v3, v1, v5

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v1, v6

    const-class v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;

    aput-object v3, v1, v0

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x687

    move-object v7, v1

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-nez p2, :cond_1

    invoke-static {p0, p1, p3}, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->bindImagePlaceHolder(Landroid/content/Context;Landroid/widget/ImageView;I)V

    return-void

    :cond_1
    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/entry/Image;->getImagePath()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move v4, p3

    move-object v7, p4

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->loadImage(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;)V

    return-void
.end method

.method public static loadImage(Landroid/content/Context;Landroid/widget/ImageView;Lcom/xiaomi/gamecenter/sdk/entry/Image;ILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;ZZ)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, p3

    new-instance v2, Ljava/lang/Integer;

    invoke-direct {v2, v3}, Ljava/lang/Integer;-><init>(I)V

    new-instance v4, Ljava/lang/Byte;

    move/from16 v7, p5

    invoke-direct {v4, v7}, Ljava/lang/Byte;-><init>(B)V

    new-instance v5, Ljava/lang/Byte;

    move/from16 v8, p6

    invoke-direct {v5, v8}, Ljava/lang/Byte;-><init>(B)V

    const/4 v6, 0x7

    new-array v9, v6, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object v0, v9, v10

    const/4 v11, 0x1

    aput-object v1, v9, v11

    const/4 v12, 0x2

    aput-object p2, v9, v12

    const/4 v13, 0x3

    aput-object v2, v9, v13

    const/4 v2, 0x4

    aput-object p4, v9, v2

    const/4 v14, 0x5

    aput-object v4, v9, v14

    const/4 v4, 0x6

    aput-object v5, v9, v4

    move v5, v11

    sget-object v11, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v6, [Ljava/lang/Class;

    const-class v15, Landroid/content/Context;

    aput-object v15, v6, v10

    const-class v10, Landroid/widget/ImageView;

    aput-object v10, v6, v5

    const-class v5, Lcom/xiaomi/gamecenter/sdk/entry/Image;

    aput-object v5, v6, v12

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v6, v13

    const-class v5, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;

    aput-object v5, v6, v2

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v2, v6, v14

    aput-object v2, v6, v4

    sget-object v15, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x0

    const/4 v12, 0x1

    const/16 v13, 0x688

    move-object v14, v6

    invoke-static/range {v9 .. v15}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v2

    iget-boolean v2, v2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    return-void

    :cond_0
    if-nez p2, :cond_1

    invoke-static {v0, v1, v3}, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->bindImagePlaceHolder(Landroid/content/Context;Landroid/widget/ImageView;I)V

    return-void

    :cond_1
    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/entry/Image;->getImagePath()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v6, p4

    invoke-static/range {v0 .. v8}, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->loadImage(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;ZZ)V

    return-void
.end method

.method public static loadImage(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;)V
    .locals 14

    new-instance v0, Ljava/lang/Integer;

    move/from16 v4, p3

    invoke-direct {v0, v4}, Ljava/lang/Integer;-><init>(I)V

    new-instance v1, Ljava/lang/Integer;

    move/from16 v5, p4

    invoke-direct {v1, v5}, Ljava/lang/Integer;-><init>(I)V

    new-instance v2, Ljava/lang/Integer;

    move/from16 v6, p5

    invoke-direct {v2, v6}, Ljava/lang/Integer;-><init>(I)V

    const/4 v3, 0x7

    new-array v7, v3, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p0, v7, v8

    const/4 v9, 0x1

    aput-object p1, v7, v9

    const/4 v10, 0x2

    aput-object p2, v7, v10

    const/4 v11, 0x3

    aput-object v0, v7, v11

    const/4 v0, 0x4

    aput-object v1, v7, v0

    const/4 v1, 0x5

    aput-object v2, v7, v1

    const/4 v2, 0x6

    aput-object p6, v7, v2

    move v12, v9

    sget-object v9, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v3, v3, [Ljava/lang/Class;

    const-class v13, Landroid/content/Context;

    aput-object v13, v3, v8

    const-class v8, Landroid/widget/ImageView;

    aput-object v8, v3, v12

    const-class v8, Ljava/lang/String;

    aput-object v8, v3, v10

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v3, v11

    aput-object v8, v3, v0

    aput-object v8, v3, v1

    const-class v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;

    aput-object v0, v3, v2

    sget-object v13, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x0

    const/4 v10, 0x1

    const/16 v11, 0x689

    move-object v12, v3

    invoke-static/range {v7 .. v13}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v8, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    move-object/from16 v7, p6

    invoke-static/range {v1 .. v8}, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->loadImageWithRotate(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;I)V

    return-void
.end method

.method public static loadImage(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader$ImgCallback;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p7

    new-instance v5, Ljava/lang/Integer;

    invoke-direct {v5, v3}, Ljava/lang/Integer;-><init>(I)V

    new-instance v6, Ljava/lang/Integer;

    move/from16 v7, p4

    invoke-direct {v6, v7}, Ljava/lang/Integer;-><init>(I)V

    new-instance v7, Ljava/lang/Integer;

    move/from16 v8, p5

    invoke-direct {v7, v8}, Ljava/lang/Integer;-><init>(I)V

    const/16 v8, 0x8

    new-array v9, v8, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object v0, v9, v10

    const/4 v11, 0x1

    aput-object v1, v9, v11

    const/4 v12, 0x2

    aput-object v2, v9, v12

    const/4 v13, 0x3

    aput-object v5, v9, v13

    const/4 v5, 0x4

    aput-object v6, v9, v5

    const/4 v6, 0x5

    aput-object v7, v9, v6

    const/4 v7, 0x6

    aput-object p6, v9, v7

    const/4 v14, 0x7

    aput-object v4, v9, v14

    move v15, v11

    sget-object v11, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v8, [Ljava/lang/Class;

    const-class v16, Landroid/content/Context;

    aput-object v16, v8, v10

    const-class v10, Landroid/widget/ImageView;

    aput-object v10, v8, v15

    const-class v10, Ljava/lang/String;

    aput-object v10, v8, v12

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v8, v13

    aput-object v10, v8, v5

    aput-object v10, v8, v6

    const-class v5, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;

    aput-object v5, v8, v7

    const-class v5, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader$ImgCallback;

    aput-object v5, v8, v14

    sget-object v15, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x0

    const/4 v12, 0x1

    const/16 v13, 0x68d

    move-object v14, v8

    invoke-static/range {v9 .. v15}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v5

    iget-boolean v5, v5, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v5, :cond_0

    goto :goto_0

    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "ImageLoader loadUrl="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a()Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    move-result-object v5

    invoke-virtual {v5, v0, v2}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a(Landroid/widget/ImageView;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a(I)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a(Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader$ImgCallback;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method public static loadImage(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;ZZ)V
    .locals 18

    new-instance v0, Ljava/lang/Integer;

    move/from16 v4, p3

    invoke-direct {v0, v4}, Ljava/lang/Integer;-><init>(I)V

    new-instance v1, Ljava/lang/Integer;

    move/from16 v5, p4

    invoke-direct {v1, v5}, Ljava/lang/Integer;-><init>(I)V

    new-instance v2, Ljava/lang/Integer;

    move/from16 v6, p5

    invoke-direct {v2, v6}, Ljava/lang/Integer;-><init>(I)V

    new-instance v3, Ljava/lang/Byte;

    move/from16 v9, p7

    invoke-direct {v3, v9}, Ljava/lang/Byte;-><init>(B)V

    new-instance v7, Ljava/lang/Byte;

    move/from16 v10, p8

    invoke-direct {v7, v10}, Ljava/lang/Byte;-><init>(B)V

    const/16 v8, 0x9

    new-array v11, v8, [Ljava/lang/Object;

    const/4 v12, 0x0

    aput-object p0, v11, v12

    const/4 v13, 0x1

    aput-object p1, v11, v13

    const/4 v14, 0x2

    aput-object p2, v11, v14

    const/4 v15, 0x3

    aput-object v0, v11, v15

    const/4 v0, 0x4

    aput-object v1, v11, v0

    const/4 v1, 0x5

    aput-object v2, v11, v1

    const/4 v2, 0x6

    aput-object p6, v11, v2

    const/16 v16, 0x7

    aput-object v3, v11, v16

    const/16 v3, 0x8

    aput-object v7, v11, v3

    move v7, v13

    sget-object v13, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v8, [Ljava/lang/Class;

    const-class v17, Landroid/content/Context;

    aput-object v17, v8, v12

    const-class v12, Landroid/widget/ImageView;

    aput-object v12, v8, v7

    const-class v7, Ljava/lang/String;

    aput-object v7, v8, v14

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v8, v15

    aput-object v7, v8, v0

    aput-object v7, v8, v1

    const-class v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;

    aput-object v0, v8, v2

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v0, v8, v16

    aput-object v0, v8, v3

    sget-object v17, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v12, 0x0

    const/4 v14, 0x1

    const/16 v15, 0x68a

    move-object/from16 v16, v8

    invoke-static/range {v11 .. v17}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v8, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v7, p6

    invoke-static/range {v1 .. v10}, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->loadImageWithRotate(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;IZZ)V

    return-void
.end method

.method public static loadImage(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;ILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;)V
    .locals 9

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p3}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x5

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v4, 0x1

    aput-object p1, v2, v4

    const/4 v5, 0x2

    aput-object p2, v2, v5

    const/4 v6, 0x3

    aput-object v0, v2, v6

    const/4 v0, 0x4

    aput-object p4, v2, v0

    move v7, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v1, v1, [Ljava/lang/Class;

    const-class v8, Landroid/content/Context;

    aput-object v8, v1, v3

    const-class v3, Landroid/widget/ImageView;

    aput-object v3, v1, v7

    const-class v3, Ljava/lang/String;

    aput-object v3, v1, v5

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v1, v6

    const-class v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;

    aput-object v3, v1, v0

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x686

    move-object v7, v1

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v7, p4

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->loadImage(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;)V

    return-void
.end method

.method public static loadImageWithRotate(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;I)V
    .locals 16

    new-instance v0, Ljava/lang/Integer;

    move/from16 v4, p3

    invoke-direct {v0, v4}, Ljava/lang/Integer;-><init>(I)V

    new-instance v1, Ljava/lang/Integer;

    move/from16 v5, p4

    invoke-direct {v1, v5}, Ljava/lang/Integer;-><init>(I)V

    new-instance v2, Ljava/lang/Integer;

    move/from16 v6, p5

    invoke-direct {v2, v6}, Ljava/lang/Integer;-><init>(I)V

    new-instance v3, Ljava/lang/Integer;

    move/from16 v8, p7

    invoke-direct {v3, v8}, Ljava/lang/Integer;-><init>(I)V

    const/16 v7, 0x8

    new-array v9, v7, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object p0, v9, v10

    const/4 v11, 0x1

    aput-object p1, v9, v11

    const/4 v12, 0x2

    aput-object p2, v9, v12

    const/4 v13, 0x3

    aput-object v0, v9, v13

    const/4 v0, 0x4

    aput-object v1, v9, v0

    const/4 v1, 0x5

    aput-object v2, v9, v1

    const/4 v2, 0x6

    aput-object p6, v9, v2

    const/4 v14, 0x7

    aput-object v3, v9, v14

    move v3, v11

    sget-object v11, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v7, [Ljava/lang/Class;

    const-class v15, Landroid/content/Context;

    aput-object v15, v7, v10

    const-class v10, Landroid/widget/ImageView;

    aput-object v10, v7, v3

    const-class v3, Ljava/lang/String;

    aput-object v3, v7, v12

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v7, v13

    aput-object v3, v7, v0

    aput-object v3, v7, v1

    const-class v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;

    aput-object v0, v7, v2

    aput-object v3, v7, v14

    sget-object v15, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x0

    const/4 v12, 0x1

    const/16 v13, 0x68b

    move-object v14, v7

    invoke-static/range {v9 .. v15}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v9, 0x0

    const/4 v10, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v7, p6

    invoke-static/range {v1 .. v10}, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->loadImageWithRotate(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;IZZ)V

    return-void
.end method

.method public static loadImageWithRotate(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;IZZ)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p6

    new-instance v4, Ljava/lang/Integer;

    move/from16 v5, p3

    invoke-direct {v4, v5}, Ljava/lang/Integer;-><init>(I)V

    new-instance v5, Ljava/lang/Integer;

    move/from16 v6, p4

    invoke-direct {v5, v6}, Ljava/lang/Integer;-><init>(I)V

    new-instance v6, Ljava/lang/Integer;

    move/from16 v7, p5

    invoke-direct {v6, v7}, Ljava/lang/Integer;-><init>(I)V

    new-instance v7, Ljava/lang/Integer;

    move/from16 v8, p7

    invoke-direct {v7, v8}, Ljava/lang/Integer;-><init>(I)V

    new-instance v8, Ljava/lang/Byte;

    move/from16 v9, p8

    invoke-direct {v8, v9}, Ljava/lang/Byte;-><init>(B)V

    new-instance v9, Ljava/lang/Byte;

    move/from16 v10, p9

    invoke-direct {v9, v10}, Ljava/lang/Byte;-><init>(B)V

    const/16 v10, 0xa

    new-array v11, v10, [Ljava/lang/Object;

    const/4 v12, 0x0

    aput-object v0, v11, v12

    const/4 v13, 0x1

    aput-object v1, v11, v13

    const/4 v14, 0x2

    aput-object v2, v11, v14

    const/4 v15, 0x3

    aput-object v4, v11, v15

    const/4 v4, 0x4

    aput-object v5, v11, v4

    const/4 v5, 0x5

    aput-object v6, v11, v5

    const/4 v6, 0x6

    aput-object v3, v11, v6

    const/16 v16, 0x7

    aput-object v7, v11, v16

    const/16 v7, 0x8

    aput-object v8, v11, v7

    const/16 v8, 0x9

    aput-object v9, v11, v8

    move v9, v13

    sget-object v13, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v10, v10, [Ljava/lang/Class;

    const-class v17, Landroid/content/Context;

    aput-object v17, v10, v12

    const-class v12, Landroid/widget/ImageView;

    aput-object v12, v10, v9

    const-class v9, Ljava/lang/String;

    aput-object v9, v10, v14

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v10, v15

    aput-object v9, v10, v4

    aput-object v9, v10, v5

    const-class v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;

    aput-object v4, v10, v6

    aput-object v9, v10, v16

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v4, v10, v7

    aput-object v4, v10, v8

    sget-object v17, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v12, 0x0

    const/4 v14, 0x1

    const/16 v15, 0x68c

    move-object/from16 v16, v10

    invoke-static/range {v11 .. v17}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v4

    iget-boolean v4, v4, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "ImageLoader loadUrl="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a()Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    move-result-object v4

    invoke-virtual {v4, v0, v2}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a(Landroid/widget/ImageView;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method
