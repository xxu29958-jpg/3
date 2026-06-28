.class public Lcom/xiaomi/gamecenter/reportsdk/model/EXT;
.super Ljava/lang/Object;


# instance fields
.field public account:Ljava/lang/String;

.field public accountapi:Ljava/lang/String;

.field public code:Ljava/lang/String;

.field public exStack:Ljava/lang/String;

.field public exname:Ljava/lang/String;

.field public from:Ljava/lang/String;

.field public localtime:Ljava/lang/String;

.field public migc:Ljava/lang/String;

.field public misg:Ljava/lang/String;

.field public packageName:Ljava/lang/String;

.field public payInfo:Lcom/xiaomi/gamecenter/reportsdk/model/PayInfo;

.field public pay_method:I

.field public sext:Ljava/lang/String;

.field public timeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getPayInfo()Lcom/xiaomi/gamecenter/reportsdk/model/PayInfo;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/EXT;->payInfo:Lcom/xiaomi/gamecenter/reportsdk/model/PayInfo;

    if-nez v0, :cond_0

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/model/PayInfo;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/reportsdk/model/PayInfo;-><init>()V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/EXT;->payInfo:Lcom/xiaomi/gamecenter/reportsdk/model/PayInfo;

    :cond_0
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/model/EXT;->payInfo:Lcom/xiaomi/gamecenter/reportsdk/model/PayInfo;

    return-object v0
.end method
