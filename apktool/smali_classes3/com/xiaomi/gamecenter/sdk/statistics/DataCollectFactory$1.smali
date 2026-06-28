.class public Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackClick(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x44d

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->oneTrackNotInited()Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    return-void

    :cond_1
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->clientVersion:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->clientVersion:Ljava/lang/String;

    const-string v3, "client_version"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->fuid:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->fuid:Ljava/lang/String;

    const-string v3, "fuid"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->trackId:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->trackId:Ljava/lang/String;

    const-string v3, "track_id"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->extra:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->extra:Ljava/lang/String;

    const-string v3, "extra"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->lang:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->lang:Ljava/lang/String;

    const-string v3, "lang"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    const-string v1, "ac"

    const-string v3, "gamesdkstat"

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->sdkServiceVersion:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->sdkServiceVersion:Ljava/lang/String;

    const-string v3, "sdk_service_version"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->unionid:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->unionid:Ljava/lang/String;

    const-string v3, "unionid"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->sdkSessionId:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->sdkSessionId:Ljava/lang/String;

    const-string v3, "sdk_sessionid"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageName:Ljava/lang/String;

    const-string v3, "curpage_name"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageId:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageId:Ljava/lang/String;

    const-string v3, "curpage_id"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageEventName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_c

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageEventName:Ljava/lang/String;

    const-string v3, "curpage_event_name"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageEventId:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_d

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageEventId:Ljava/lang/String;

    const-string v3, "curpage_event_id"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_d
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageItemPos:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_e

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageItemPos:Ljava/lang/String;

    const-string v3, "curpage_item_pos"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_e
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageEventLoginType:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageEventLoginType:Ljava/lang/String;

    const-string v3, "curpage_event_login_type"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_f
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageEventPayType:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_10

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageEventPayType:Ljava/lang/String;

    const-string v3, "curpage_event_pay_type"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_10
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageEventErrcode:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_11

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageEventErrcode:Ljava/lang/String;

    const-string v3, "curpage_event_err_code"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_11
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageEventStrategyId:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory$1;->val$oneTrackEventBean:Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    iget-object v1, v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;->curpageEventStrategyId:Ljava/lang/String;

    const-string v3, "curpage_event_strategy_id"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_12
    const-string v1, "client"

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->access$000()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "data_type"

    const-string v3, "0"

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;->getInstance()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;

    move-result-object v1

    const-string v3, "EVENT_CLICK"

    invoke-virtual {v1, v3, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackManager;->track(Ljava/lang/String;Ljava/util/HashMap;)V

    return-void
.end method
