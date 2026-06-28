.class public final enum Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LOG_LEVEL"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;",
        ">;"
    }
.end annotation


# static fields
.field public static final synthetic $VALUES:[Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;

.field public static final enum DEBUG:Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;

.field public static final enum ERROR:Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;

.field public static final enum NONE:Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;


# direct methods
.method public static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;->NONE:Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;

    new-instance v1, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;

    const-string v3, "ERROR"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;->ERROR:Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;

    new-instance v3, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;

    const-string v5, "DEBUG"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;->DEBUG:Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;->$VALUES:[Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;
    .locals 1

    const-class v0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;

    return-object p0
.end method

.method public static values()[Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;->$VALUES:[Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;

    invoke-virtual {v0}, [Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/xiaomi/gamecenter/reportsdk/log/ReportLog$LOG_LEVEL;

    return-object v0
.end method
