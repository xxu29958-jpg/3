.class public final synthetic Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

.field public final synthetic f$1:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

.field public final synthetic f$2:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lcom/xiaomi/gamecenter/sdk/MiCommplatform;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda1;->f$0:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda1;->f$1:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda1;->f$2:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda1;->f$0:Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    iget-object v1, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda1;->f$1:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$$ExternalSyntheticLambda1;->f$2:Landroid/content/Context;

    invoke-virtual {v0, v1, v2}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lambda$reqSdkInit$3$com-xiaomi-gamecenter-sdk-MiCommplatform(Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;Landroid/content/Context;)V

    return-void
.end method
