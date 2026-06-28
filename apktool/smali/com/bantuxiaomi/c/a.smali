.class public final Lcom/bantuxiaomi/c/a;
.super Ljava/lang/Object;
.source "DownloadService.java"


# static fields
.field private static final b:Ljava/lang/String; = "BaseLib U"


# instance fields
.field public a:Ljava/lang/String;

.field private c:Landroid/app/Activity;

.field private d:Landroid/os/Handler;

.field private e:Z

.field private f:Z

.field private g:Ljava/lang/String;

.field private h:I

.field private i:I


# direct methods
.method public constructor <init>(Landroid/app/Activity;Landroid/os/Handler;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "handler"    # Landroid/os/Handler;

    .prologue
    const/4 v1, 0x0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-boolean v1, p0, Lcom/bantuxiaomi/c/a;->e:Z

    .line 25
    iput-boolean v1, p0, Lcom/bantuxiaomi/c/a;->f:Z

    .line 26
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/c/a;->a:Ljava/lang/String;

    .line 27
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/c/a;->g:Ljava/lang/String;

    .line 28
    iput v1, p0, Lcom/bantuxiaomi/c/a;->h:I

    .line 29
    iput v1, p0, Lcom/bantuxiaomi/c/a;->i:I

    .line 32
    iput-object p1, p0, Lcom/bantuxiaomi/c/a;->c:Landroid/app/Activity;

    .line 33
    iput-object p2, p0, Lcom/bantuxiaomi/c/a;->d:Landroid/os/Handler;

    .line 34
    invoke-virtual {p0}, Lcom/bantuxiaomi/c/a;->d()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/c/a;->g:Ljava/lang/String;

    .line 35
    return-void
.end method

.method static synthetic a(Lcom/bantuxiaomi/c/a;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 23
    iget-object v0, p0, Lcom/bantuxiaomi/c/a;->d:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic a(Lcom/bantuxiaomi/c/a;I)V
    .locals 0

    .prologue
    .line 28
    iput p1, p0, Lcom/bantuxiaomi/c/a;->h:I

    return-void
.end method

.method static synthetic a(Lcom/bantuxiaomi/c/a;Z)V
    .locals 0

    .prologue
    .line 24
    iput-boolean p1, p0, Lcom/bantuxiaomi/c/a;->e:Z

    return-void
.end method

.method static synthetic b(Lcom/bantuxiaomi/c/a;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/bantuxiaomi/c/a;->g:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic b(Lcom/bantuxiaomi/c/a;I)V
    .locals 0

    .prologue
    .line 29
    iput p1, p0, Lcom/bantuxiaomi/c/a;->i:I

    return-void
.end method

.method static synthetic c(Lcom/bantuxiaomi/c/a;)Z
    .locals 1

    .prologue
    .line 25
    iget-boolean v0, p0, Lcom/bantuxiaomi/c/a;->f:Z

    return v0
.end method

.method static synthetic d(Lcom/bantuxiaomi/c/a;)V
    .locals 3

    .prologue
    .line 124
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/bantuxiaomi/c/a;->g:Ljava/lang/String;

    iget-object v2, p0, Lcom/bantuxiaomi/c/a;->a:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_0
    return-void
.end method

.method private e()V
    .locals 3

    .prologue
    .line 125
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/bantuxiaomi/c/a;->g:Ljava/lang/String;

    iget-object v2, p0, Lcom/bantuxiaomi/c/a;->a:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    .local v0, "apkFile":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 127
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 129
    :cond_0
    return-void
.end method

.method static synthetic e(Lcom/bantuxiaomi/c/a;)V
    .locals 1

    .prologue
    .line 25
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bantuxiaomi/c/a;->f:Z

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    .prologue
    .line 104
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bantuxiaomi/c/a;->f:Z

    .line 105
    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "downloadUrl"    # Ljava/lang/String;
    .param p2, "apkName"    # Ljava/lang/String;

    .prologue
    .line 46
    iget-boolean v0, p0, Lcom/bantuxiaomi/c/a;->e:Z

    if-eqz v0, :cond_0

    .line 98
    :goto_0
    return-void

    .line 49
    :cond_0
    new-instance v0, Lcom/bantuxiaomi/c/a$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/bantuxiaomi/c/a$1;-><init>(Lcom/bantuxiaomi/c/a;Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    invoke-virtual {v0}, Lcom/bantuxiaomi/c/a$1;->start()V

    goto :goto_0
.end method

.method public final b()I
    .locals 1

    .prologue
    .line 111
    iget v0, p0, Lcom/bantuxiaomi/c/a;->i:I

    return v0
.end method

.method public final c()I
    .locals 1

    .prologue
    .line 118
    iget v0, p0, Lcom/bantuxiaomi/c/a;->h:I

    return v0
.end method

.method public final d()Ljava/lang/String;
    .locals 6

    .prologue
    .line 136
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v2

    .line 137
    .local v2, "productCode":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "/gameApk/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 138
    .local v1, "filePath":Ljava/lang/String;
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v3

    const-string v4, "mounted"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 139
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 143
    :goto_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 144
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 145
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 147
    :cond_0
    const-string v3, "quicksdk"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "path:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    return-object v1

    .line 141
    .end local v0    # "file":Ljava/io/File;
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/bantuxiaomi/c/a;->c:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0
.end method
