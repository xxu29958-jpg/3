.class public Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;
.super Ljava/lang/Object;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private a:Landroid/widget/ImageView;

.field private b:I

.field private final c:I

.field private d:Z

.field private e:Ljava/lang/String;

.field private f:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;

.field private g:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader$ImgCallback;",
            ">;"
        }
    .end annotation
.end field

.field private h:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(ILjava/lang/String;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/b;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->b:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->d:Z

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->e:Ljava/lang/String;

    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->h:Ljava/lang/ref/WeakReference;

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->c:I

    return-void
.end method


# virtual methods
.method public a()Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->d:Z

    return-object p0
.end method

.method public a(I)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->b:I

    return-object p0
.end method

.method public a(Landroid/widget/ImageView;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/widget/ImageView;

    aput-object v0, v6, v2

    const-class v7, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    const/4 v4, 0x0

    const/16 v5, 0x83c

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    return-object p1

    :cond_0
    if-nez p1, :cond_1

    const/4 p1, 0x0

    return-object p1

    :cond_1
    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a:Landroid/widget/ImageView;

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->h:Ljava/lang/ref/WeakReference;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->h:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/b;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->c()I

    move-result v0

    invoke-interface {p1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/b;->a(I)V

    :cond_2
    return-object v2
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader$ImgCallback;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader$ImgCallback;

    aput-object v0, v6, v2

    const-class v7, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    const/4 v4, 0x0

    const/16 v5, 0x83b

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    return-object p1

    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->g:Ljava/lang/ref/WeakReference;

    return-object v2
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->f:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;

    return-object p0
.end method

.method a(Landroid/graphics/Bitmap;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v4, Landroid/graphics/Bitmap;

    aput-object v4, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x83e

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "ImageLoader loadImg"

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->g:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->g:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader$ImgCallback;

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->e:Ljava/lang/String;

    invoke-interface {v1, v0, v3}, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader$ImgCallback;->onLoad(ZLjava/lang/String;)V

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a:Landroid/widget/ImageView;

    if-nez v0, :cond_2

    :goto_0
    return-void

    :cond_2
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->postInvalidate()V

    return-void
.end method

.method public b()V
    .locals 10

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x83d

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->h:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getHeight()I

    move-result v1

    if-gtz v0, :cond_2

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getMeasuredWidth()I

    move-result v0

    :cond_2
    move v5, v0

    if-gtz v1, :cond_3

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getMeasuredHeight()I

    move-result v1

    :cond_3
    move v6, v1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->h:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/b;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->e:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->c()I

    move-result v7

    iget-object v8, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->f:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;

    iget-boolean v9, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->d:Z

    invoke-direct/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;-><init>(Ljava/lang/String;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;Z)V

    invoke-interface {v0, v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/b;->a(Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;)V

    :cond_4
    :goto_0
    return-void
.end method

.method c()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->c:I

    return v0
.end method

.method d()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a:Landroid/widget/ImageView;

    return-void
.end method

.method e()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x83f

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "ImageLoader loadDefaultImg"

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->g:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->g:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader$ImgCallback;

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->e:Ljava/lang/String;

    invoke-interface {v1, v0, v3}, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader$ImgCallback;->onLoad(ZLjava/lang/String;)V

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    iget v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->b:I

    const/4 v3, -0x1

    if-ne v1, v3, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->invalidate()V

    :cond_3
    :goto_0
    return-void
.end method

.method f()Landroid/widget/ImageView;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a:Landroid/widget/ImageView;

    return-object v0
.end method
