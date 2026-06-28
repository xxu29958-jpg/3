.class Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter$1;
.super Ljava/lang/Object;
.source "SdkAdapter.java"

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/OnExitListner;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;->exit(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter$1;->this$0:Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onExit(I)V
    .locals 2

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onExit: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "channel.xiaomi"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x2711

    if-ne p1, v0, :cond_0

    .line 52
    iget-object p1, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter$1;->this$0:Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;

    invoke-virtual {p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;->exitSuccessed()V

    return-void

    .line 54
    :cond_0
    iget-object p1, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter$1;->this$0:Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;

    const-string v0, ""

    invoke-virtual {p1, v0}, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;->exitFailed(Ljava/lang/String;)V

    return-void
.end method
