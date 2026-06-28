.class public abstract Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;
.super Landroid/app/Dialog;
.source "AlertDialog.java"


# instance fields
.field private closeButton:Landroid/widget/Button;


# direct methods
.method public constructor <init>(Lcom/bantuxiaomi/apiadapter/channel/check/e;)V
    .locals 5
    .param p1, "layout"    # Lcom/bantuxiaomi/apiadapter/channel/check/e;

    .prologue
    .line 13
    invoke-virtual {p1}, Lcom/bantuxiaomi/apiadapter/channel/check/e;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bantuxiaomi/apiadapter/channel/check/e;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "qk_game_style_loading"

    const-string v3, "style"

    invoke-virtual {p1}, Lcom/bantuxiaomi/apiadapter/channel/check/e;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-direct {p0, v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 14
    invoke-virtual {p1}, Lcom/bantuxiaomi/apiadapter/channel/check/e;->getMyLayoutParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 15
    invoke-virtual {p0}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->init()V

    .line 16
    return-void
.end method


# virtual methods
.method public init()V
    .locals 2

    .prologue
    .line 19
    const/16 v0, 0x2714

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->closeButton:Landroid/widget/Button;

    .line 20
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->closeButton:Landroid/widget/Button;

    if-eqz v0, :cond_0

    .line 21
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->closeButton:Landroid/widget/Button;

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog$1;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog$1;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 30
    :cond_0
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog$2;

    invoke-direct {v0, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog$2;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;)V

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 37
    return-void
.end method

.method public abstract onDismiss()V
.end method

.method public show()V
    .locals 0

    .prologue
    .line 41
    invoke-super {p0}, Landroid/app/Dialog;->show()V

    .line 42
    return-void
.end method
