.class Lcom/xinyue/sdk/quick/XinyueUser$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/bantuxiaomi/notifier/LogoutNotifier;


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
    .locals 0

    return-void
.end method

.method public onSuccess()V
    .locals 3

    sget-object v0, Lcom/xinyue/sdk/quick/XinyueUser;->mUserCallback:Lcom/xinyue/sdk/quick/XinyueUserCallback;

    const/4 v1, 0x0

    const-string v2, "{}"

    invoke-interface {v0, v1, v2}, Lcom/xinyue/sdk/quick/XinyueUserCallback;->LogoutCallback(ILjava/lang/String;)V

    return-void
.end method
