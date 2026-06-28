.class Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$2;
.super Ljava/lang/Object;
.source "UserAdapter.java"

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/OnLoginProcessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->login(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;

.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 80
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$2;->this$0:Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;

    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public finishLoginProcess(ILcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V
    .locals 3

    .line 84
    const-string v0, "login finishLoginProcess code = "

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, -0x4656

    .line 85
    const-string v1, "\u672a\u77e5"

    const-string v2, "channel.xiaomi"

    if-eq p1, v0, :cond_3

    const/16 v0, -0x66

    if-eq p1, v0, :cond_2

    const/16 v0, -0xc

    if-eq p1, v0, :cond_1

    if-eqz p1, :cond_0

    .line 116
    const-string p1, "login failed, unknow error"

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 118
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object p1

    const-string p2, "\u767b\u5f55\u5931\u8d25:\u672a\u77e5"

    invoke-interface {p1, p2, v1}, Lcom/bantuxiaomi/notifier/LoginNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 87
    :cond_0
    const-string p1, "login success"

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    iget-object p1, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$2;->this$0:Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;

    iput-object p2, p1, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->miAccountInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    .line 89
    new-instance p1, Lcom/bantuxiaomi/entity/UserInfo;

    invoke-direct {p1}, Lcom/bantuxiaomi/entity/UserInfo;-><init>()V

    invoke-static {p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->-$$Nest$sfputuserInfo(Lcom/bantuxiaomi/entity/UserInfo;)V

    .line 90
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->-$$Nest$sfgetuserInfo()Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object p1

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;->getUid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bantuxiaomi/entity/UserInfo;->setUID(Ljava/lang/String;)V

    .line 91
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->-$$Nest$sfgetuserInfo()Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object p1

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;->getNikename()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bantuxiaomi/entity/UserInfo;->setUserName(Ljava/lang/String;)V

    .line 92
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->-$$Nest$sfgetuserInfo()Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object p1

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;->getSessionId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bantuxiaomi/entity/UserInfo;->setToken(Ljava/lang/String;)V

    .line 93
    iget-object p1, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$2;->this$0:Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;

    iget-object p2, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter$2;->val$activity:Landroid/app/Activity;

    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->-$$Nest$sfgetuserInfo()Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->-$$Nest$mgetVerifiedInfo(Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;Landroid/app/Activity;Lcom/bantuxiaomi/entity/UserInfo;)V

    return-void

    .line 104
    :cond_1
    const-string p1, "login cancel"

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 106
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object p1

    invoke-interface {p1}, Lcom/bantuxiaomi/notifier/LoginNotifier;->onCancel()V

    return-void

    .line 98
    :cond_2
    const-string p1, "login failed"

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 100
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object p1

    const-string p2, "\u767b\u5f55\u5931\u8d25:MI_XIAOMI_PAYMENT_ERROR_LOGIN_FAIL"

    const-string v0, ""

    invoke-interface {p1, p2, v0}, Lcom/bantuxiaomi/notifier/LoginNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 110
    :cond_3
    const-string p1, "login error, failed"

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 112
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object p1

    const-string p2, "\u767b\u5f55\u5931\u8d25:MI_XIAOMI_PAYMENT_ERROR_ACTION_EXECUTED"

    invoke-interface {p1, p2, v1}, Lcom/bantuxiaomi/notifier/LoginNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return-void
.end method
