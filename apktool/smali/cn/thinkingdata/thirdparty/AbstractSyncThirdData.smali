.class public abstract Lcn/thinkingdata/thirdparty/AbstractSyncThirdData;
.super Ljava/lang/Object;
.source "AbstractSyncThirdData.java"

# interfaces
.implements Lcn/thinkingdata/thirdparty/ISyncThirdPartyData;


# static fields
.field protected static final TAG:Ljava/lang/String; = "ThinkingAnalytics.SyncData"


# instance fields
.field protected accountId:Ljava/lang/String;

.field protected distinctId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcn/thinkingdata/thirdparty/AbstractSyncThirdData;->distinctId:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcn/thinkingdata/thirdparty/AbstractSyncThirdData;->distinctId:Ljava/lang/String;

    .line 33
    iput-object p2, p0, Lcn/thinkingdata/thirdparty/AbstractSyncThirdData;->accountId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected handleMap(Ljava/lang/Object;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 44
    instance-of v0, p1, Ljava/util/Map;

    if-eqz v0, :cond_1

    .line 45
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 46
    check-cast p1, Ljava/util/Map;

    .line 47
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 48
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 49
    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :cond_2
    return-object v0
.end method
