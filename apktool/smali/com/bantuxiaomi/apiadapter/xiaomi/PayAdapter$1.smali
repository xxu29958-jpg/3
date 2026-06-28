.class Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter$1;
.super Ljava/lang/Object;
.source "PayAdapter.java"

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->pay(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;

.field final synthetic val$orderInfo:Lcom/bantuxiaomi/entity/OrderInfo;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;Lcom/bantuxiaomi/entity/OrderInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 63
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter$1;->this$0:Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;

    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter$1;->val$orderInfo:Lcom/bantuxiaomi/entity/OrderInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public finishPayProcess(I)V
    .locals 1

    const/16 v0, -0x4656

    if-eq p1, v0, :cond_2

    if-eqz p1, :cond_1

    const/16 v0, -0x4654

    if-eq p1, v0, :cond_0

    const/16 v0, -0x4653

    if-eq p1, v0, :cond_2

    .line 81
    iget-object p1, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter$1;->this$0:Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;

    const-string v0, "pay failed, unkonw error"

    invoke-virtual {p1, v0}, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->payFailed(Ljava/lang/String;)V

    return-void

    .line 72
    :cond_0
    iget-object p1, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter$1;->this$0:Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;

    invoke-virtual {p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->payCanceled()V

    return-void

    .line 68
    :cond_1
    iget-object p1, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter$1;->this$0:Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;

    invoke-virtual {p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->paySuccessed()V

    return-void

    .line 77
    :cond_2
    iget-object p1, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter$1;->this$0:Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter$1;->val$orderInfo:Lcom/bantuxiaomi/entity/OrderInfo;

    invoke-virtual {v0}, Lcom/bantuxiaomi/entity/OrderInfo;->getCpOrderID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bantuxiaomi/apiadapter/xiaomi/PayAdapter;->payFailed(Ljava/lang/String;)V

    return-void
.end method
