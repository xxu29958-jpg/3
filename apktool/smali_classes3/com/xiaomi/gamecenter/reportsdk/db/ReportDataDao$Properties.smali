.class public Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao$Properties;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Properties"
.end annotation


# static fields
.field public static final Id:Lcom/xiaomi/greendao/Property;

.field public static final Method:Lcom/xiaomi/greendao/Property;

.field public static final Param:Lcom/xiaomi/greendao/Property;


# direct methods
.method public static constructor <clinit>()V
    .locals 8

    new-instance v0, Lcom/xiaomi/greendao/Property;

    const-class v2, Ljava/lang/Long;

    const/4 v4, 0x1

    const-string v5, "_id"

    const/4 v1, 0x0

    const-string v3, "id"

    invoke-direct/range {v0 .. v5}, Lcom/xiaomi/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao$Properties;->Id:Lcom/xiaomi/greendao/Property;

    new-instance v1, Lcom/xiaomi/greendao/Property;

    const-class v3, Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "METHOD"

    const/4 v2, 0x1

    const-string v4, "method"

    invoke-direct/range {v1 .. v6}, Lcom/xiaomi/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v1, Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao$Properties;->Method:Lcom/xiaomi/greendao/Property;

    new-instance v2, Lcom/xiaomi/greendao/Property;

    const-class v4, Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "PARAM"

    const/4 v3, 0x2

    const-string v5, "param"

    invoke-direct/range {v2 .. v7}, Lcom/xiaomi/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v2, Lcom/xiaomi/gamecenter/reportsdk/db/ReportDataDao$Properties;->Param:Lcom/xiaomi/greendao/Property;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
