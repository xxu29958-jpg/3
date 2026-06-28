.class public final synthetic Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;


# instance fields
.field public final synthetic f$0:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

.field public final synthetic f$1:Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;


# direct methods
.method public synthetic constructor <init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda2;->f$0:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda2;->f$1:Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;

    return-void
.end method


# virtual methods
.method public final finishLoginProcess(ILcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda2;->f$0:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    iget-object v1, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda2;->f$1:Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;

    invoke-virtual {v0, v1, p1, p2}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lambda$miLogin$0$com-xiaomi-gamecenter-sdk-MiCommplatform(Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;ILcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V

    return-void
.end method
