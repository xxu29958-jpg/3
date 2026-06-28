.class public Lcom/xinyue/sdk/quick/XinyuePaySQLParam;
.super Ljava/lang/Object;


# instance fields
.field public _id:I

.field public ext:Ljava/lang/String;

.field private mTime:J

.field public xinyueOrderId:Ljava/lang/String;

.field public xinyueProductId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->xinyueProductId:Ljava/lang/String;

    iput-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->xinyueOrderId:Ljava/lang/String;

    iput-object v0, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->ext:Ljava/lang/String;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->mTime:J

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->mTime:J

    return-void
.end method


# virtual methods
.method public getTime()J
    .locals 2

    iget-wide v0, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->mTime:J

    return-wide v0
.end method

.method public setTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->mTime:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    const-string v0, "XinyuePaySQLParam{_id="

    invoke-static {v0}, Lcom/xinyue/sdk/quick/a;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->_id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", xinyueProductId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->xinyueProductId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", xinyueOrderId=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->xinyueOrderId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", ext=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->ext:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->mTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
