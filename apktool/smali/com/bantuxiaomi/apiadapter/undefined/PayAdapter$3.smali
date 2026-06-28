.class final Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$3;
.super Ljava/lang/Object;
.source "PayAdapter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->showPayDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$3;->a:Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 4
    .param p1, "arg0"    # Landroid/content/DialogInterface;
    .param p2, "arg1"    # I

    .prologue
    .line 90
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 91
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$3;->a:Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->a(Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;)Lcom/bantuxiaomi/entity/OrderInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/entity/OrderInfo;->getCpOrderID()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u652f\u4ed8\u5931\u8d25"

    const-string v3, "trace"

    invoke-interface {v0, v1, v2, v3}, Lcom/bantuxiaomi/notifier/PayNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    :cond_0
    return-void
.end method
