.class public Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;
.super Ljava/lang/Object;


# instance fields
.field public fixPackageUrl:Ljava/lang/String;

.field public md5:Ljava/lang/String;

.field public patchClassFullName:Ljava/lang/String;

.field public patchId:I

.field public targetVersion:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private validateString(Ljava/lang/String;)Z
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "null"

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public getFileName()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->md5:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".dex"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPatchClassFullName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->patchClassFullName:Ljava/lang/String;

    return-object v0
.end method

.method public isValidate()Z
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->fixPackageUrl:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->validateString(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->md5:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->validateString(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->patchClassFullName:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/sdk/robust/bean/MiPatch;->validateString(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
