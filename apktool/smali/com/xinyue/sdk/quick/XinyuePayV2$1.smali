.class Lcom/xinyue/sdk/quick/XinyuePayV2$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/bantuxiaomi/notifier/PayNotifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xinyue/sdk/quick/XinyuePayV2;->Init(Lcom/xinyue/sdk/quick/XinyuePayV2Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Ljava/lang/String;)V
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Quick \u652f\u4ed8\u53d6\u6d88, cpOrderID = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[xinyue]"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->getContext()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->getInstance(Landroid/content/Context;)Lcom/xinyue/sdk/quick/XinyuePaySQLTools;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->queryParam(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;

    invoke-direct {v1}, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;

    :cond_0
    new-instance v0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;

    invoke-direct {v0}, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;-><init>()V

    iput v3, v0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->code:I

    const-string v2, "\u652f\u4ed8\u53d6\u6d88"

    iput-object v2, v0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->message:Ljava/lang/String;

    iput-object p1, v0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->orderId:Ljava/lang/String;

    iget-object p1, v1, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->ext:Ljava/lang/String;

    iput-object p1, v0, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->ext:Ljava/lang/String;

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyuePayV2;->access$000()Lcom/xinyue/sdk/quick/XinyuePayV2Listener;

    move-result-object p1

    invoke-interface {p1, v0}, Lcom/xinyue/sdk/quick/XinyuePayV2Listener;->BuyProductCallback(Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;)V

    return-void
.end method

.method public onFailed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Quick \u652f\u4ed8\u5931\u8d25\u56de\u8c03, cpOrderID = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[xinyue]"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Quick \u652f\u4ed8\u5931\u8d25\u56de\u8c03, message = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Quick \u652f\u4ed8\u5931\u8d25\u56de\u8c03, trace = "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->getContext()Landroid/app/Activity;

    move-result-object p2

    invoke-static {p2}, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->getInstance(Landroid/content/Context;)Lcom/xinyue/sdk/quick/XinyuePaySQLTools;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->queryParam(Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    new-instance p3, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;

    invoke-direct {p3}, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;-><init>()V

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 p3, 0x0

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    move-object p3, p2

    check-cast p3, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;

    :cond_0
    new-instance p2, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;

    invoke-direct {p2}, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;-><init>()V

    const/4 v0, 0x2

    iput v0, p2, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->code:I

    const-string v0, "\u652f\u4ed8\u5931\u8d25"

    iput-object v0, p2, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->message:Ljava/lang/String;

    iput-object p1, p2, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->orderId:Ljava/lang/String;

    iget-object p1, p3, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->ext:Ljava/lang/String;

    iput-object p1, p2, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->ext:Ljava/lang/String;

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyuePayV2;->access$000()Lcom/xinyue/sdk/quick/XinyuePayV2Listener;

    move-result-object p1

    invoke-interface {p1, p2}, Lcom/xinyue/sdk/quick/XinyuePayV2Listener;->BuyProductCallback(Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyueUser;->getContext()Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->getInstance(Landroid/content/Context;)Lcom/xinyue/sdk/quick/XinyuePaySQLTools;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/xinyue/sdk/quick/XinyuePaySQLTools;->queryParam(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    new-instance p3, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;

    invoke-direct {p3}, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object p3, p1

    check-cast p3, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;

    :cond_0
    new-instance p1, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;

    invoke-direct {p1}, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;-><init>()V

    iput v2, p1, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->code:I

    const-string v0, "\u652f\u4ed8\u6210\u529f"

    iput-object v0, p1, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->message:Ljava/lang/String;

    iput-object p2, p1, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->orderId:Ljava/lang/String;

    iget-object p2, p3, Lcom/xinyue/sdk/quick/XinyuePaySQLParam;->ext:Ljava/lang/String;

    iput-object p2, p1, Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;->ext:Ljava/lang/String;

    invoke-static {}, Lcom/xinyue/sdk/quick/XinyuePayV2;->access$000()Lcom/xinyue/sdk/quick/XinyuePayV2Listener;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/xinyue/sdk/quick/XinyuePayV2Listener;->BuyProductCallback(Lcom/xinyue/sdk/quick/XinyuePayV2BuyResult;)V

    return-void
.end method
