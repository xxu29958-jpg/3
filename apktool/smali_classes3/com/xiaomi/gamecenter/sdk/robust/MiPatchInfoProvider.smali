.class public interface abstract Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;
.super Ljava/lang/Object;


# virtual methods
.method public abstract getAppId()Ljava/lang/String;
.end method

.method public abstract getExtra()Ljava/lang/String;
.end method

.method public abstract getProperties()Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getVersionCode()Ljava/lang/String;
.end method

.method public abstract isTestEnvironment()Z
.end method
