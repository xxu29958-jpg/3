.class public interface abstract Lcom/xiaomi/gamecenter/sdk/ServiceClient$Client;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/ServiceClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Client"
.end annotation


# virtual methods
.method public abstract action(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract finishAllActivities()V
.end method

.method public abstract getForeGroundActivity()Landroid/app/Activity;
.end method

.method public abstract getServiceVersionCode()J
.end method

.method public abstract startAntiByService(Ljava/lang/String;)V
.end method
