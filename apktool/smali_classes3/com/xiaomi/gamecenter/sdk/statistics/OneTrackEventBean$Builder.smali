.class public final Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private client:Ljava/lang/String;

.field private clientVersion:Ljava/lang/String;

.field private curpageEventErrcode:Ljava/lang/String;

.field private curpageEventId:Ljava/lang/String;

.field private curpageEventLoginType:Ljava/lang/String;

.field private curpageEventName:Ljava/lang/String;

.field private curpageEventPayType:Ljava/lang/String;

.field private curpageEventStrategyId:Ljava/lang/String;

.field private curpageId:Ljava/lang/String;

.field private curpageItemPos:Ljava/lang/String;

.field private curpageName:Ljava/lang/String;

.field private eventType:Ljava/lang/String;

.field private extra:Ljava/lang/String;

.field public fuid:Ljava/lang/String;

.field private lang:Ljava/lang/String;

.field private prepageName:Ljava/lang/String;

.field private sdkServiceVersion:Ljava/lang/String;

.field private sdkSessionId:Ljava/lang/String;

.field private trackId:Ljava/lang/String;

.field private unionid:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    const/4 v4, 0x0

    const/16 v5, 0x451

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    return-object v0

    :cond_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;-><init>(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$1;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->trackId:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->trackId:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->lang:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->lang:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventName:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageEventName:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->unionid:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->unionid:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->extra:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->extra:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventLoginType:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageEventLoginType:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->prepageName:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->prepageName:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventId:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageEventId:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->clientVersion:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->clientVersion:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageName:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageName:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageItemPos:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageItemPos:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventErrcode:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageEventErrcode:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventPayType:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageEventPayType:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->sdkServiceVersion:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->sdkServiceVersion:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->sdkSessionId:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->sdkSessionId:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageId:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageId:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventStrategyId:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageEventStrategyId:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->client:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->client:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->eventType:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->eventType:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->fuid:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->fuid:Ljava/lang/String;

    return-object v0
.end method

.method public client(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->client:Ljava/lang/String;

    return-object p0
.end method

.method public clientVersion(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->clientVersion:Ljava/lang/String;

    return-object p0
.end method

.method public curpageEventErrcode(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventErrcode:Ljava/lang/String;

    return-object p0
.end method

.method public curpageEventId(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventId:Ljava/lang/String;

    return-object p0
.end method

.method public curpageEventLoginType(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventLoginType:Ljava/lang/String;

    return-object p0
.end method

.method public curpageEventName(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventName:Ljava/lang/String;

    return-object p0
.end method

.method public curpageEventPayType(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventPayType:Ljava/lang/String;

    return-object p0
.end method

.method public curpageEventStrategyId(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventStrategyId:Ljava/lang/String;

    return-object p0
.end method

.method public curpageId(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageId:Ljava/lang/String;

    return-object p0
.end method

.method public curpageItemPos(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageItemPos:Ljava/lang/String;

    return-object p0
.end method

.method public curpageName(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageName:Ljava/lang/String;

    return-object p0
.end method

.method public eventType(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->eventType:Ljava/lang/String;

    return-object p0
.end method

.method public extra(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->extra:Ljava/lang/String;

    return-object p0
.end method

.method public fuid(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->fuid:Ljava/lang/String;

    return-object p0
.end method

.method public lang(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->lang:Ljava/lang/String;

    return-object p0
.end method

.method public prepageName(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->prepageName:Ljava/lang/String;

    return-object p0
.end method

.method public sdkServiceVersion(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->sdkServiceVersion:Ljava/lang/String;

    return-object p0
.end method

.method public sdkSessionId(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->sdkSessionId:Ljava/lang/String;

    return-object p0
.end method

.method public trackId(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->trackId:Ljava/lang/String;

    return-object p0
.end method

.method public unionid(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->unionid:Ljava/lang/String;

    return-object p0
.end method
