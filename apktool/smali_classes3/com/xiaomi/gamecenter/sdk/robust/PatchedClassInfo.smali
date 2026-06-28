.class public Lcom/xiaomi/gamecenter/sdk/robust/PatchedClassInfo;
.super Ljava/lang/Object;


# instance fields
.field public patchClassName:Ljava/lang/String;

.field public patchedClassName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/robust/PatchedClassInfo;->patchedClassName:Ljava/lang/String;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/robust/PatchedClassInfo;->patchClassName:Ljava/lang/String;

    return-void
.end method
