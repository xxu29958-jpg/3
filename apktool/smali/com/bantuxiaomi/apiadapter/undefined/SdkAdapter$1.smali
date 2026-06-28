.class final Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter$1;
.super Ljava/lang/Object;
.source "SdkAdapter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter;->exit(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter$1;->a:Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter;

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "arg0"    # Landroid/content/DialogInterface;
    .param p2, "arg1"    # I

    .prologue
    .line 49
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getExitNotifier()Lcom/bantuxiaomi/notifier/ExitNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 50
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getExitNotifier()Lcom/bantuxiaomi/notifier/ExitNotifier;

    move-result-object v0

    const-string v1, ""

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Lcom/bantuxiaomi/notifier/ExitNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    :cond_0
    return-void
.end method
