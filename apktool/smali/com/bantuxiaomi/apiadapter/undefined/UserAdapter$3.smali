.class final Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$3;
.super Ljava/lang/Object;
.source "UserAdapter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->switchAccount(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$3;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 88
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getSwitchAccountNotifier()Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 89
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getSwitchAccountNotifier()Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;

    move-result-object v0

    const-string v1, "\u767b\u5f55\u5931\u8d25\u4fe1\u606f\uff0c\u6b63\u5728\u6d4b\u8bd5\u767b\u9646\u5931\u8d25"

    const-string v2, "\u767b\u9646\u5931\u8d25\u7684trace"

    invoke-interface {v0, v1, v2}, Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    :cond_0
    return-void
.end method
