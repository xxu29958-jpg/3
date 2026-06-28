.class public Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private a:Ljava/lang/String;

.field private b:I

.field private c:I

.field private d:I

.field private final e:I

.field private f:Z

.field private g:Z

.field private h:Landroid/os/Handler;

.field private i:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;


# direct methods
.method constructor <init>(Ljava/lang/String;III)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;-><init>(Ljava/lang/String;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;)V
    .locals 7

    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;-><init>(Ljava/lang/String;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;Z)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;Z)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->b:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->f:Z

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->a:Ljava/lang/String;

    iput p2, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->c:I

    iput p3, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->d:I

    iput p4, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->e:I

    iput-object p5, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->i:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;

    iput-boolean p6, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->g:Z

    return-void
.end method

.method private a(Landroid/graphics/BitmapFactory$Options;II)I
    .locals 3

    iget v0, p1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget p1, p1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    const/4 v1, 0x1

    if-gt v0, p3, :cond_1

    if-le p1, p2, :cond_0

    goto :goto_0

    :cond_0
    return v1

    :cond_1
    :goto_0
    div-int/lit8 v0, v0, 0x2

    div-int/lit8 p1, p1, 0x2

    :goto_1
    div-int v2, v0, v1

    if-lt v2, p3, :cond_2

    div-int v2, p1, v1

    if-lt v2, p2, :cond_2

    mul-int/lit8 v1, v1, 0x2

    goto :goto_1

    :cond_2
    return v1
.end method

.method private a(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 10

    const-string v0, "ImgUrl:"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object p1, v2, v9

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v9

    const-class v8, Landroid/graphics/Bitmap;

    const/4 v5, 0x0

    const/16 v6, 0x841

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object p1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    const-string v4, "MiGameImgLoader"

    if-eqz v1, :cond_1

    const-string p1, "Request url is null!!!"

    invoke-static {v4, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :cond_1
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    const-string v0, "GET"

    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    invoke-virtual {p1, v9}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_7

    :try_start_1
    iget-boolean v0, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->f:Z

    if-eqz v0, :cond_2

    const-string v0, "Load from network only"

    :goto_0
    invoke-static {v4, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const-string v0, "Load from network"

    goto :goto_0

    :goto_1
    iget v0, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->c:I

    if-eqz v0, :cond_5

    iget v0, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->d:I

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/IOUtils;->a(Ljava/io/InputStream;)[B

    move-result-object v0

    iget v1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->c:I

    iget v4, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->d:I

    invoke-direct {p0, v0, v1, v4}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->a([BII)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p1, :cond_4

    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :cond_4
    return-object v0

    :cond_5
    :goto_2
    :try_start_3
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    iput v1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->d:I

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iput v1, v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->c:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz p1, :cond_6

    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    :cond_6
    return-object v0

    :cond_7
    if-eqz p1, :cond_8

    :goto_3
    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_4

    :catchall_0
    move-object p1, v2

    :catchall_1
    if-eqz p1, :cond_8

    goto :goto_3

    :catch_2
    :cond_8
    :goto_4
    return-object v2
.end method

.method private a([BII)Landroid/graphics/Bitmap;
    .locals 12

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p3}, Ljava/lang/Integer;-><init>(I)V

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object p1, v3, v10

    const/4 v11, 0x1

    aput-object v0, v3, v11

    const/4 v0, 0x2

    aput-object v1, v3, v0

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v2, [Ljava/lang/Class;

    const-class v1, [B

    aput-object v1, v8, v10

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v8, v11

    aput-object v1, v8, v0

    const-class v9, Landroid/graphics/Bitmap;

    const/4 v6, 0x0

    const/16 v7, 0x843

    move-object v4, p0

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1

    :cond_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-boolean v11, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    if-eqz p2, :cond_1

    if-nez p3, :cond_2

    :cond_1
    iget p2, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget p3, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    :cond_2
    invoke-direct {p0, v0, p2, p3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->a(Landroid/graphics/BitmapFactory$Options;II)I

    move-result p2

    iput p2, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    iput-boolean v10, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    array-length p2, p1

    invoke-static {p1, v10, p2, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method private a(Landroid/graphics/Bitmap;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v4, Landroid/graphics/Bitmap;

    aput-object v4, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x844

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    new-instance v1, Landroid/os/Message;

    invoke-direct {v1}, Landroid/os/Message;-><init>()V

    iput v0, v1, Landroid/os/Message;->what:I

    iget v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->e:I

    iput v0, v1, Landroid/os/Message;->arg1:I

    iput-object p1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->h:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method private b(Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    aput-object v2, v6, v8

    const-class v7, Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0x842

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object p1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p1, 0x0

    return-object p1

    :cond_1
    :try_start_0
    const-string v1, "MD5"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/security/MessageDigest;->update([B)V

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    array-length v3, v1

    :goto_0
    if-ge v8, v3, :cond_3

    aget-byte v4, v1, v8

    and-int/lit16 v4, v4, 0xff

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-ne v5, v0, :cond_2

    const/16 v5, 0x30

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :cond_2
    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private b()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x845

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x2

    iput v1, v0, Landroid/os/Message;->what:I

    iget v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->e:I

    iput v1, v0, Landroid/os/Message;->arg1:I

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->h:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method


# virtual methods
.method a()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->f:Z

    return-void
.end method

.method a(Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->h:Landroid/os/Handler;

    return-void
.end method

.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x840

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->h:Landroid/os/Handler;

    if-nez v0, :cond_1

    :goto_0
    return-void

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->a:Ljava/lang/String;

    invoke-direct {p0, v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-boolean v4, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->f:Z

    if-eqz v4, :cond_2

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->a:Ljava/lang/String;

    invoke-direct {p0, v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->a(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    goto :goto_2

    :cond_2
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/d;->a()Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/d;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/d;->a(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_3

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/d;->a()Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/d;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/d;->b(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    goto :goto_1

    :cond_3
    const/4 v4, 0x0

    :goto_1
    if-nez v4, :cond_4

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->a:Ljava/lang/String;

    invoke-direct {p0, v4}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->a(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/d;->a()Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/d;

    move-result-object v5

    iget-boolean v6, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->g:Z

    invoke-virtual {v5, v3, v4, v6}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/d;->a(Ljava/lang/String;Landroid/graphics/Bitmap;Z)V

    :cond_4
    move-object v3, v4

    :goto_2
    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->i:Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;

    if-eqz v4, :cond_5

    iget v5, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->c:I

    iget v6, v2, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->d:I

    invoke-virtual {v4, v3, v5, v6}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;->a(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v3

    :cond_5
    const-string v4, "MiGameImgLoader"

    if-eqz v3, :cond_6

    invoke-direct {p0, v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->a(Landroid/graphics/Bitmap;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Load time:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_6
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/e;->b()V

    const-string v0, "Load Failed"

    invoke-static {v4, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
