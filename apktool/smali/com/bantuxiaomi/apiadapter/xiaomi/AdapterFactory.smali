.class public Lcom/bantuxiaomi/apiadapter/xiaomi/AdapterFactory;
.super Ljava/lang/Object;
.source "AdapterFactory.java"

# interfaces
.implements Lcom/bantuxiaomi/apiadapter/IAdapterFactory;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public adtActivity()Lcom/bantuxiaomi/apiadapter/IActivityAdapter;
    .locals 1

    .line 14
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter;->getInstance()Lcom/bantuxiaomi/apiadapter/xiaomi/ActivityAdapter;

    move-result-object v0

    return-object v0
.end method

.method public adtExtend()Lcom/bantuxiaomi/apiadapter/IExtendAdapter;
    .locals 1

    .line 34
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;->getInstance()Lcom/bantuxiaomi/apiadapter/xiaomi/ExtendAdapter;

    move-result-object v0

    return-object v0
.end method

.method public adtPay()Lcom/bantuxiaomi/apiadapter/IPayAdapter;
    .locals 1

    .line 19
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->getInstance()Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;

    move-result-object v0

    return-object v0
.end method

.method public adtSdk()Lcom/bantuxiaomi/apiadapter/ISdkAdapter;
    .locals 1

    .line 24
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;->getInstance()Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;

    move-result-object v0

    return-object v0
.end method

.method public adtUser()Lcom/bantuxiaomi/apiadapter/IUserAdapter;
    .locals 1

    .line 29
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;->getInstance()Lcom/bantuxiaomi/apiadapter/xiaomi/UserAdapter;

    move-result-object v0

    return-object v0
.end method
