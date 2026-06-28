.class public final enum Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;
.super Ljava/lang/Enum;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/thinkingdata/analytics/TDAnalytics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TDTrackStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;

.field public static final enum NORMAL:Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;

.field public static final enum PAUSE:Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;

.field public static final enum SAVE_ONLY:Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;

.field public static final enum STOP:Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;

    const-string v1, "PAUSE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;->PAUSE:Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;

    new-instance v1, Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;

    const-string v2, "STOP"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;->STOP:Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;

    new-instance v2, Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;

    const-string v3, "SAVE_ONLY"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;->SAVE_ONLY:Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;

    new-instance v3, Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;

    const-string v4, "NORMAL"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;->NORMAL:Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;

    filled-new-array {v0, v1, v2, v3}, [Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;

    move-result-object v0

    sput-object v0, Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;->$VALUES:[Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;
    .locals 1

    const-class v0, Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;

    return-object p0
.end method

.method public static values()[Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;
    .locals 1

    sget-object v0, Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;->$VALUES:[Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;

    invoke-virtual {v0}, [Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/thinkingdata/analytics/TDAnalytics$TDTrackStatus;

    return-object v0
.end method
