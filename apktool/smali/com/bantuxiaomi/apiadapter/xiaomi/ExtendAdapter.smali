.class public Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;
.super Ljava/lang/Object;
.source "ExtendAdapter.java"

# interfaces
.implements Lcom/bantuxiaomi/apiadapter/IExtendAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter$AdapterHolder;
    }
.end annotation


# instance fields
.field private adultChannel:Z

.field private ageChannel:I

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const-string v0, "channel.xiaomi"

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;->tag:Ljava/lang/String;

    return-void
.end method

.method public static getInstance()Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;
    .locals 1

    .line 56
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter$AdapterHolder;->-$$Nest$sfgetadapter()Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;

    move-result-object v0

    return-object v0
.end method

.method private getVerifiedInfoWork(Landroid/app/Activity;Lcom/bantuxiaomi/BaseCallBack;)V
    .locals 7

    .line 139
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UserAdapter.getInstance().getUserInfo(activity)========="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->getInstance()Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->getUserInfo(Landroid/app/Activity;)Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "channel.xiaomi"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->getInstance()Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->getUserInfo(Landroid/app/Activity;)Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 142
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 148
    iget-boolean v2, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;->adultChannel:Z

    .line 149
    iget v3, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;->ageChannel:I

    const/4 v4, 0x1

    .line 151
    :try_start_0
    const-string v5, "uid"

    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->getInstance()Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;

    move-result-object v6

    invoke-virtual {v6, p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->getUserInfo(Landroid/app/Activity;)Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bantuxiaomi/entity/UserInfo;->getUID()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 152
    const-string v5, "age"

    invoke-virtual {v0, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 153
    const-string v5, "realName"

    invoke-virtual {v0, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 154
    const-string v5, "resumeGame"

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 155
    const-string v5, "other"

    const-string v6, ""

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 158
    :catch_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    .line 159
    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    if-eqz p2, :cond_1

    .line 161
    new-array v5, v4, [Ljava/lang/Object;

    aput-object v0, v5, v1

    invoke-interface {p2, v5}, Lcom/bantuxiaomi/BaseCallBack;->onSuccess([Ljava/lang/Object;)V

    .line 163
    :cond_1
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->getInstance()Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->getUserInfo(Landroid/app/Activity;)Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object p2

    const-string v0, "0"

    if-eqz v2, :cond_2

    const-string v2, "1"

    goto :goto_0

    :cond_2
    move-object v2, v0

    :goto_0
    invoke-virtual {p2, v2}, Lcom/bantuxiaomi/entity/UserInfo;->setRealName(Ljava/lang/String;)V

    .line 164
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->getInstance()Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->getUserInfo(Landroid/app/Activity;)Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object p2

    const/16 v2, 0x12

    if-lt v3, v2, :cond_3

    const-string v0, "18"

    :cond_3
    invoke-virtual {p2, v0}, Lcom/bantuxiaomi/entity/UserInfo;->setAge(Ljava/lang/String;)V

    .line 165
    invoke-static {}, Lcom/bantuxiaomi/Extend;->getInstance()Lcom/bantuxiaomi/Extend;

    move-result-object p2

    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->getInstance()Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->getUserInfo(Landroid/app/Activity;)Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v0

    new-array v2, v4, [Ljava/lang/Object;

    aput-object v0, v2, v1

    const/16 v0, 0x2766

    invoke-virtual {p2, p1, v0, v2}, Lcom/bantuxiaomi/Extend;->callPlugin(Landroid/app/Activity;I[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public callFunction(Landroid/app/Activity;I)Ljava/lang/String;
    .locals 2

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "callFunction&&&&&&&&&&&&&&&&you use funcType==="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "channel.xiaomi"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x69

    if-ne p2, v0, :cond_0

    const/4 p2, 0x0

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;->getVerifiedInfoWork(Landroid/app/Activity;Lcom/bantuxiaomi/BaseCallBack;)V

    .line 43
    :cond_0
    const-string p1, ""

    return-object p1
.end method

.method public varargs callFunctionWithParams(Landroid/app/Activity;I[Ljava/lang/Object;)V
    .locals 1

    .line 170
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "callFunctionWithParams&&&&&&&&&&&&&&&&you use funcType==="

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "channel.xiaomi"

    invoke-static {v0, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p3, 0x69

    if-ne p2, p3, :cond_0

    const/4 p2, 0x0

    .line 172
    invoke-direct {p0, p1, p2}, Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;->getVerifiedInfoWork(Landroid/app/Activity;Lcom/bantuxiaomi/BaseCallBack;)V

    :cond_0
    return-void
.end method

.method public varargs callFunctionWithParamsCallBack(Landroid/app/Activity;ILcom/bantuxiaomi/BaseCallBack;[Ljava/lang/Object;)V
    .locals 1

    .line 178
    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "callFunctionWithParamsCallBack&&&&&&&&&&&&&&&&you use funcType==="

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const-string v0, "channel.xiaomi"

    invoke-static {v0, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p4, 0x69

    if-ne p2, p4, :cond_0

    .line 180
    invoke-direct {p0, p1, p3}, Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;->getVerifiedInfoWork(Landroid/app/Activity;Lcom/bantuxiaomi/BaseCallBack;)V

    :cond_0
    return-void
.end method

.method public isFunctionSupported(I)Z
    .locals 2

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isSupportedFunc&&&&&&&&&&&&&&&&funcType==="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "channel.xiaomi"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x69

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public setAdultChannel(Z)V
    .locals 2

    .line 28
    iput-boolean p1, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;->adultChannel:Z

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "adultChannel======="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "channel.xiaomi"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setAgeChannel(I)V
    .locals 2

    .line 33
    iput p1, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;->ageChannel:I

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ageChannel======="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "channel.xiaomi"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
