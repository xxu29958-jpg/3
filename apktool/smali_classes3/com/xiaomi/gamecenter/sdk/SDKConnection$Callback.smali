.class public interface abstract Lcom/xiaomi/gamecenter/sdk/SDKConnection$Callback;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/SDKConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Callback"
.end annotation


# virtual methods
.method public abstract connected(Lcom/xiaomi/gamecenter/sdk/IGameCenterSDK;)V
.end method

.method public abstract onConnectFailed(Z)V
.end method

.method public abstract onSignFailed()V
.end method

.method public abstract onTimeout()V
.end method

.method public abstract onTimeoutCanceled()V
.end method
