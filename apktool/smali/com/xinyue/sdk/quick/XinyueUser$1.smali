.class Lcom/xinyue/sdk/quick/XinyueUser$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/bantuxiaomi/notifier/InitNotifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xinyue/sdk/quick/XinyueUser;->initQuick()V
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
.method public onFailed(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[\u5fc3\u60a6 Quick \u767b\u5f55\u6e20\u9053]\u521d\u59cb\u5316\u5931\u8d25\uff01: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " trace = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "[Xinyue]"

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    sget-object p2, Lcom/xinyue/sdk/quick/XinyueUser;->mUserCallback:Lcom/xinyue/sdk/quick/XinyueUserCallback;

    const/4 v0, 0x1

    invoke-interface {p2, v0, p1}, Lcom/xinyue/sdk/quick/XinyueUserCallback;->InitCallback(ILjava/lang/String;)V

    return-void
.end method

.method public onSuccess()V
    .locals 3

    const-string v0, "[Xinyue]"

    const-string v1, "[\u5fc3\u60a6 Quick \u767b\u5f55\u6e20\u9053]\u521d\u59cb\u5316\u6210\u529f\uff01"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mUserCallback:Lcom/xinyue/sdk/quick/XinyueUserCallback;

    const/4 v1, 0x0

    const-string v2, "\u300c\u5fc3\u60a6quick\u300d\u6e20\u9053\u521d\u59cb\u5316\u6210\u529f"

    invoke-interface {v0, v1, v2}, Lcom/xinyue/sdk/quick/XinyueUserCallback;->InitCallback(ILjava/lang/String;)V

    return-void
.end method
