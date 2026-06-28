.class public final Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field public eventType:Ljava/lang/String;

.field private exStack:Ljava/lang/String;

.field private exception:Ljava/lang/String;

.field private extra:Ljava/lang/String;

.field private fuid:Ljava/lang/String;

.field private gameSdkVer:Ljava/lang/String;

.field private mid:Ljava/lang/String;

.field private num:I

.field private orderId:Ljava/lang/String;

.field private step:Ljava/lang/String;

.field private trackId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "EVENT_LOGIN"

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->eventType:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    const/4 v4, 0x0

    const/16 v5, 0x45a

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    return-object v0

    :cond_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;-><init>(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$1;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->step:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->step:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->gameSdkVer:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->gameSdkVer:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->mid:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->mid:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->extra:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->extra:Ljava/lang/String;

    iget v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num:I

    iput v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->num:I

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->trackId:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->trackId:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->fuid:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->fuid:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->eventType:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->eventType:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->orderId:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->orderId:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->exStack:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->exStack:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->exception:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;->exception:Ljava/lang/String;

    return-object v0
.end method

.method public eventType(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->eventType:Ljava/lang/String;

    return-object p0
.end method

.method public exStack(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->exStack:Ljava/lang/String;

    return-object p0
.end method

.method public exception(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->exception:Ljava/lang/String;

    return-object p0
.end method

.method public extra(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->extra:Ljava/lang/String;

    return-object p0
.end method

.method public fuid(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->fuid:Ljava/lang/String;

    return-object p0
.end method

.method public gameSdkVer(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->gameSdkVer:Ljava/lang/String;

    return-object p0
.end method

.method public mid(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->mid:Ljava/lang/String;

    return-object p0
.end method

.method public num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num:I

    return-object p0
.end method

.method public orderId(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;
    .locals 0

    iget-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->orderId:Ljava/lang/String;

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->orderId:Ljava/lang/String;

    return-object p0
.end method

.method public step(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->step:Ljava/lang/String;

    return-object p0
.end method

.method public trackId(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->trackId:Ljava/lang/String;

    return-object p0
.end method
