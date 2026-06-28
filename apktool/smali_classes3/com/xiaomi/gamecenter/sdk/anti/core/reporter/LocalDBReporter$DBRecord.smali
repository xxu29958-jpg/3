.class public Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;
.super Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "DBRecord"
.end annotation


# instance fields
.field a:J

.field final synthetic b:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;


# direct methods
.method private constructor <init>(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;->b:Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter$DBRecord;-><init>(Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/LocalDBReporter;)V

    return-void
.end method
