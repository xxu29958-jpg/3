.class public Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;
.super Lcom/xiaomi/gamecenter/sdk/statistics/EventCommonBean;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;
    }
.end annotation


# instance fields
.field public eventType:Ljava/lang/String;

.field public exStack:Ljava/lang/String;

.field public exception:Ljava/lang/String;

.field public gameSdkVer:Ljava/lang/String;

.field public mid:Ljava/lang/String;

.field public num:I

.field public orderId:Ljava/lang/String;

.field public step:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/statistics/EventCommonBean;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;-><init>()V

    return-void
.end method
