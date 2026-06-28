.class public abstract Lcom/xiaomi/gamecenter/sdk/robust/PatchManipulate;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected abstract ensurePatchExist(Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;)Z
.end method

.method protected abstract fetchPatchList(Landroid/content/Context;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;",
            ">;"
        }
    .end annotation
.end method

.method protected abstract verifyPatch(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;)Z
.end method
