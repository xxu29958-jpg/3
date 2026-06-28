.class final Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$5;
.super Ljava/lang/Object;
.source "PayAdapter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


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
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$5;->a:Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCancel(Landroid/content/DialogInterface;)V
    .locals 2
    .param p1, "arg0"    # Landroid/content/DialogInterface;

    .prologue
    .line 106
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 107
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$5;->a:Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->a(Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;)Lcom/bantuxiaomi/entity/OrderInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/entity/OrderInfo;->getCpOrderID()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/bantuxiaomi/notifier/PayNotifier;->onCancel(Ljava/lang/String;)V

    .line 109
    :cond_0
    return-void
.end method
