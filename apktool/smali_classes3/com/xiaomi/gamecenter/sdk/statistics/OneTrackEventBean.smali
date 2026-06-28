.class public Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;
.super Lcom/xiaomi/gamecenter/sdk/statistics/EventCommonBean;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;
    }
.end annotation


# instance fields
.field public client:Ljava/lang/String;

.field public clientVersion:Ljava/lang/String;

.field public curpageEventErrcode:Ljava/lang/String;

.field public curpageEventId:Ljava/lang/String;

.field public curpageEventLoginType:Ljava/lang/String;

.field public curpageEventName:Ljava/lang/String;

.field public curpageEventPayType:Ljava/lang/String;

.field public curpageEventStrategyId:Ljava/lang/String;

.field public curpageId:Ljava/lang/String;

.field public curpageItemPos:Ljava/lang/String;

.field public curpageName:Ljava/lang/String;

.field public eventType:Ljava/lang/String;

.field public lang:Ljava/lang/String;

.field public prepageName:Ljava/lang/String;

.field public sdkServiceVersion:Ljava/lang/String;

.field public sdkSessionId:Ljava/lang/String;

.field public unionid:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/statistics/EventCommonBean;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;-><init>()V

    return-void
.end method
