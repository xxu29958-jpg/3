.class Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$1;
.super Ljava/lang/Object;
.source "UserAdapter.java"

# interfaces
.implements Lcom/bantuxiaomi/notifier/LoginNotifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->getVerifiedInfo(Landroid/app/Activity;Lcom/bantuxiaomi/entity/UserInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;

.field final synthetic val$userInfo:Lcom/bantuxiaomi/entity/UserInfo;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;Lcom/bantuxiaomi/entity/UserInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 30
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$1;->this$0:Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;

    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$1;->val$userInfo:Lcom/bantuxiaomi/entity/UserInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 1

    .line 66
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 67
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object v0

    invoke-interface {v0}, Lcom/bantuxiaomi/notifier/LoginNotifier;->onCancel()V

    :cond_0
    return-void
.end method

.method public onFailed(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 59
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 60
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/bantuxiaomi/notifier/LoginNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onSuccess(Lcom/bantuxiaomi/entity/UserInfo;)V
    .locals 5

    .line 33
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "arg0.getUID()======="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/UserInfo;->getUID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "channel.xiaomi"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "arg0.getUserName()======="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/UserInfo;->getUserName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "arg0.getToken()======="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/UserInfo;->getToken()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "arg0.getChannelToken()======="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/UserInfo;->getChannelToken()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "arg0.getRealName()======="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/UserInfo;->getRealName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "arg0.getAge()======="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/UserInfo;->getAge()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "arg0.getExtra()======="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/UserInfo;->getExtra()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/UserInfo;->getRealName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/UserInfo;->getRealName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "1"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 45
    :goto_0
    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/UserInfo;->getAge()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, "18"

    const/16 v4, 0x12

    if-nez v2, :cond_1

    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/UserInfo;->getAge()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move v1, v4

    .line 48
    :cond_1
    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$1;->val$userInfo:Lcom/bantuxiaomi/entity/UserInfo;

    if-lt v1, v4, :cond_2

    goto :goto_1

    :cond_2
    const-string v3, "0"

    :goto_1
    invoke-virtual {v2, v3}, Lcom/bantuxiaomi/entity/UserInfo;->setAge(Ljava/lang/String;)V

    .line 49
    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$1;->val$userInfo:Lcom/bantuxiaomi/entity/UserInfo;

    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/UserInfo;->getRealName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bantuxiaomi/entity/UserInfo;->setRealName(Ljava/lang/String;)V

    .line 50
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;->getInstance()Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;->setAdultChannel(Z)V

    .line 51
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;->getInstance()Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;->setAgeChannel(I)V

    .line 52
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 53
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bantuxiaomi/notifier/LoginNotifier;->onSuccess(Lcom/bantuxiaomi/entity/UserInfo;)V

    :cond_3
    return-void
.end method
