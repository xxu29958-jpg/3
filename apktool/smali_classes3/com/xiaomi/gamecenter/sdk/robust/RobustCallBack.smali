.class public interface abstract Lcom/xiaomi/gamecenter/sdk/robust/RobustCallBack;
.super Ljava/lang/Object;


# virtual methods
.method public abstract exceptionNotify(Ljava/lang/Throwable;Ljava/lang/String;)V
.end method

.method public abstract logNotify(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract onPatchApplied(ZLcom/xiaomi/gamecenter/sdk/robust/bean/Patch;)V
.end method

.method public abstract onPatchFetched(ZZLcom/xiaomi/gamecenter/sdk/robust/bean/Patch;)V
.end method

.method public abstract onPatchListFetched(ZZLjava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Ljava/util/List<",
            "Lcom/xiaomi/gamecenter/sdk/robust/bean/Patch;",
            ">;)V"
        }
    .end annotation
.end method
