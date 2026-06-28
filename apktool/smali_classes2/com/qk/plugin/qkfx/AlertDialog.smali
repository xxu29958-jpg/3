.class public Lcom/qk/plugin/qkfx/AlertDialog;
.super Landroid/app/Dialog;
.source "AlertDialog.java"


# instance fields
.field private closeButton:Landroid/widget/Button;

.field private mActivity:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 5
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 34
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 35
    const-string v2, "qk_game_style_loading"

    const-string v3, "style"

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-direct {p0, p1, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 36
    iput-object p1, p0, Lcom/qk/plugin/qkfx/AlertDialog;->mActivity:Landroid/app/Activity;

    .line 37
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/qk/plugin/qkfx/AlertDialog;->setCancelable(Z)V

    .line 39
    new-instance v1, Lcom/qk/plugin/qkfx/AlertDialog$1;

    invoke-direct {v1, p0}, Lcom/qk/plugin/qkfx/AlertDialog$1;-><init>(Lcom/qk/plugin/qkfx/AlertDialog;)V

    invoke-virtual {p0, v1}, Lcom/qk/plugin/qkfx/AlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 47
    new-instance v1, Lcom/qk/plugin/qkfx/AlertDialog$2;

    invoke-direct {v1, p0}, Lcom/qk/plugin/qkfx/AlertDialog$2;-><init>(Lcom/qk/plugin/qkfx/AlertDialog;)V

    invoke-virtual {p0, v1}, Lcom/qk/plugin/qkfx/AlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 54
    new-instance v0, Lcom/qk/plugin/qkfx/AlertDialogLayout;

    invoke-direct {v0, p1}, Lcom/qk/plugin/qkfx/AlertDialogLayout;-><init>(Landroid/content/Context;)V

    .line 55
    .local v0, "dialogLayout":Lcom/qk/plugin/qkfx/AlertDialogLayout;
    invoke-virtual {v0}, Lcom/qk/plugin/qkfx/AlertDialogLayout;->getMyLayoutParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/qk/plugin/qkfx/AlertDialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 57
    const/16 v1, 0x2714

    invoke-virtual {p0, v1}, Lcom/qk/plugin/qkfx/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/qk/plugin/qkfx/AlertDialog;->closeButton:Landroid/widget/Button;

    .line 58
    iget-object v1, p0, Lcom/qk/plugin/qkfx/AlertDialog;->closeButton:Landroid/widget/Button;

    if-eqz v1, :cond_0

    .line 59
    iget-object v1, p0, Lcom/qk/plugin/qkfx/AlertDialog;->closeButton:Landroid/widget/Button;

    new-instance v2, Lcom/qk/plugin/qkfx/AlertDialog$3;

    invoke-direct {v2, p0}, Lcom/qk/plugin/qkfx/AlertDialog$3;-><init>(Lcom/qk/plugin/qkfx/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    :cond_0
    return-void
.end method

.method static synthetic access$0(Lcom/qk/plugin/qkfx/AlertDialog;)Landroid/app/Activity;
    .locals 1

    .prologue
    .line 30
    iget-object v0, p0, Lcom/qk/plugin/qkfx/AlertDialog;->mActivity:Landroid/app/Activity;

    return-object v0
.end method


# virtual methods
.method public show()V
    .locals 0

    .prologue
    .line 72
    invoke-super {p0}, Landroid/app/Dialog;->show()V

    .line 73
    return-void
.end method
