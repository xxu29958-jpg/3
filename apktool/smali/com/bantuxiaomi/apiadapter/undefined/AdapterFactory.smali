.class public Lcom/bantuxiaomi/apiadapter/undefined/AdapterFactory;
.super Ljava/lang/Object;
.source "AdapterFactory.java"

# interfaces
.implements Lcom/bantuxiaomi/apiadapter/IAdapterFactory;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public adtActivity()Lcom/bantuxiaomi/apiadapter/IActivityAdapter;
    .locals 1

    .prologue
    .line 17
    new-instance v0, Lcom/bantuxiaomi/apiadapter/undefined/ActivityAdapter;

    invoke-direct {v0}, Lcom/bantuxiaomi/apiadapter/undefined/ActivityAdapter;-><init>()V

    return-object v0
.end method

.method public adtExtend()Lcom/bantuxiaomi/apiadapter/IExtendAdapter;
    .locals 1

    .prologue
    .line 37
    new-instance v0, Lcom/bantuxiaomi/apiadapter/undefined/ExtendAdapter;

    invoke-direct {v0}, Lcom/bantuxiaomi/apiadapter/undefined/ExtendAdapter;-><init>()V

    return-object v0
.end method

.method public adtPay()Lcom/bantuxiaomi/apiadapter/IPayAdapter;
    .locals 1

    .prologue
    .line 22
    new-instance v0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;

    invoke-direct {v0}, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;-><init>()V

    return-object v0
.end method

.method public adtSdk()Lcom/bantuxiaomi/apiadapter/ISdkAdapter;
    .locals 1

    .prologue
    .line 27
    new-instance v0, Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter;

    invoke-direct {v0}, Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter;-><init>()V

    return-object v0
.end method

.method public adtUser()Lcom/bantuxiaomi/apiadapter/IUserAdapter;
    .locals 1

    .prologue
    .line 32
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->getInstance()Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    move-result-object v0

    return-object v0
.end method
