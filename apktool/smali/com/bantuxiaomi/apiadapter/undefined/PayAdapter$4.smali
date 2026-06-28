.class final Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$4;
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
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$4;->a:Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 4
    .param p1, "arg0"    # Landroid/content/DialogInterface;
    .param p2, "arg1"    # I

    .prologue
    .line 98
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 99
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$4;->a:Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->b(Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$4;->a:Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;

    invoke-static {v2}, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->a(Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;)Lcom/bantuxiaomi/entity/OrderInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bantuxiaomi/entity/OrderInfo;->getCpOrderID()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$4;->a:Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;

    invoke-static {v3}, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->a(Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;)Lcom/bantuxiaomi/entity/OrderInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/entity/OrderInfo;->getExtrasParams()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1, v2, v3}, Lcom/bantuxiaomi/notifier/PayNotifier;->onSuccess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    :cond_0
    return-void
.end method
