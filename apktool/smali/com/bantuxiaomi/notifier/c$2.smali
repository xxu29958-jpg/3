.class final Lcom/bantuxiaomi/notifier/c$2;
.super Ljava/lang/Object;
.source "BaseLoginNotifier.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/notifier/c;->onFailed(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/notifier/c;

.field private final synthetic b:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/notifier/c;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/notifier/c$2;->a:Lcom/bantuxiaomi/notifier/c;

    iput-object p2, p0, Lcom/bantuxiaomi/notifier/c$2;->b:Ljava/lang/String;

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .prologue
    .line 140
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;

    .line 141
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    move-result-object v2

    .line 140
    invoke-direct {v0, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;-><init>(Landroid/content/Context;)V

    .line 142
    .local v0, "limitAlertDialogLayout":Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;
    iget-object v2, p0, Lcom/bantuxiaomi/notifier/c$2;->b:Ljava/lang/String;

    invoke-static {v2}, Lcom/bantuxiaomi/utility/k;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->setContent(Ljava/lang/String;)V

    .line 143
    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->showBottomBtns()V

    .line 144
    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->getRightBtn()Landroid/widget/Button;

    move-result-object v2

    new-instance v3, Lcom/bantuxiaomi/notifier/c$2$1;

    invoke-direct {v3, p0}, Lcom/bantuxiaomi/notifier/c$2$1;-><init>(Lcom/bantuxiaomi/notifier/c$2;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 153
    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->getLeftBtn()Landroid/widget/Button;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 154
    new-instance v1, Lcom/bantuxiaomi/notifier/c$2$2;

    invoke-direct {v1, p0, v0}, Lcom/bantuxiaomi/notifier/c$2$2;-><init>(Lcom/bantuxiaomi/notifier/c$2;Lcom/bantuxiaomi/apiadapter/channel/check/e;)V

    .line 162
    .local v1, "warnAlertDialog":Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->setCancelable(Z)V

    .line 163
    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->show()V

    .line 164
    return-void
.end method
