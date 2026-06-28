.class final Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$7;
.super Ljava/lang/Object;
.source "UserAdapter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->showLoginDialog(Landroid/app/Activity;)V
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
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$7;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 150
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 151
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object v0

    const-string v1, "\u767b\u5f55\u5931\u8d25\u4fe1\u606f\uff0c\u6b63\u5728\u6d4b\u8bd5\u767b\u9646\u5931\u8d25"

    const-string v2, "\u767b\u9646\u5931\u8d25\u7684trace"

    invoke-interface {v0, v1, v2}, Lcom/bantuxiaomi/notifier/LoginNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    :cond_0
    return-void
.end method
