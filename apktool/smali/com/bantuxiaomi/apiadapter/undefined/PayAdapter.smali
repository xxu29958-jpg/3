.class public Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;
.super Ljava/lang/Object;
.source "PayAdapter.java"

# interfaces
.implements Lcom/bantuxiaomi/apiadapter/IPayAdapter;


# instance fields
.field private final a:Ljava/lang/String;

.field private b:Lcom/bantuxiaomi/apiadapter/channel/check/j;

.field private c:Lcom/bantuxiaomi/apiadapter/channel/check/t;

.field private d:Landroid/app/Activity;

.field private e:Ljava/lang/String;

.field private f:Lcom/bantuxiaomi/entity/OrderInfo;

.field private g:Lcom/bantuxiaomi/entity/GameRoleInfo;

.field private h:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    const-string v0, "quicksdk apiadapter.undefined"

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->a:Ljava/lang/String;

    .line 33
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->h:Z

    .line 23
    return-void
.end method

.method static synthetic a(Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;)Lcom/bantuxiaomi/entity/OrderInfo;
    .locals 1

    .prologue
    .line 31
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->f:Lcom/bantuxiaomi/entity/OrderInfo;

    return-object v0
.end method

.method static synthetic b(Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 30
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->e:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public charge(Landroid/app/Activity;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "orderInfo"    # Lcom/bantuxiaomi/entity/OrderInfo;
    .param p3, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;

    .prologue
    .line 116
    const-string v0, "quicksdk apiadapter.undefined"

    const-string v1, "charge"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    return-void
.end method

.method public getPayParams()Ljava/lang/String;
    .locals 1

    .prologue
    .line 121
    const/4 v0, 0x0

    return-object v0
.end method

.method public pay(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V
    .locals 6
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "orderID"    # Ljava/lang/String;
    .param p3, "channelOrderID"    # Ljava/lang/String;
    .param p4, "orderInfo"    # Lcom/bantuxiaomi/entity/OrderInfo;
    .param p5, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;

    .prologue
    const/4 v0, 0x0

    .line 37
    const-string v4, "quicksdk apiadapter.undefined"

    const-string v5, "pay"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->o()Lcom/bantuxiaomi/apiadapter/channel/check/g;

    move-result-object v4

    invoke-virtual {v4, p2, p4, p5}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a(Ljava/lang/String;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V

    .line 39
    new-instance v4, Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-direct {v4, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->b:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    .line 40
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->d:Landroid/app/Activity;

    .line 41
    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->e:Ljava/lang/String;

    .line 42
    iput-object p4, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->f:Lcom/bantuxiaomi/entity/OrderInfo;

    .line 43
    iput-object p5, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->g:Lcom/bantuxiaomi/entity/GameRoleInfo;

    .line 44
    iget-boolean v4, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->h:Z

    if-eqz v4, :cond_2

    .line 45
    iput-boolean v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->h:Z

    .line 46
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->o()Lcom/bantuxiaomi/apiadapter/channel/check/g;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->n()Ljava/util/List;

    move-result-object v2

    .line 47
    .local v2, "problems":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v4

    const-string v5, "show_alert_dialog"

    invoke-virtual {v4, v5}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 48
    .local v1, "isShowDialogStr":Ljava/lang/String;
    const-string v4, "false"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 49
    .local v0, "isShow":Z
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    if-eqz v0, :cond_1

    .line 50
    new-instance v3, Lcom/bantuxiaomi/apiadapter/channel/check/ab;

    invoke-direct {v3, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/ab;-><init>(Landroid/content/Context;)V

    .line 51
    .local v3, "warnAlertDialogLayout":Lcom/bantuxiaomi/apiadapter/channel/check/ab;
    invoke-virtual {v3, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/ab;->a(Ljava/util/List;)V

    .line 52
    new-instance v4, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$1;

    invoke-direct {v4, p0, v3, p1}, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$1;-><init>(Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;Lcom/bantuxiaomi/apiadapter/channel/check/e;Landroid/app/Activity;)V

    .line 59
    invoke-virtual {v4}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->show()V

    .line 66
    .end local v0    # "isShow":Z
    .end local v1    # "isShowDialogStr":Ljava/lang/String;
    .end local v2    # "problems":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v3    # "warnAlertDialogLayout":Lcom/bantuxiaomi/apiadapter/channel/check/ab;
    :goto_1
    return-void

    .line 48
    .restart local v1    # "isShowDialogStr":Ljava/lang/String;
    .restart local v2    # "problems":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    .line 61
    .restart local v0    # "isShow":Z
    :cond_1
    invoke-virtual {p0, p1}, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->showPayAlertDialog(Landroid/app/Activity;)V

    goto :goto_1

    .line 64
    .end local v0    # "isShow":Z
    .end local v1    # "isShowDialogStr":Ljava/lang/String;
    .end local v2    # "problems":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_2
    invoke-virtual {p0, p1}, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->showPayAlertDialog(Landroid/app/Activity;)V

    goto :goto_1
.end method

.method public showPayAlertDialog(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 69
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->b:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 70
    new-instance v0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$2;

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/s;

    invoke-direct {v1, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/s;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, p0, v1}, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$2;-><init>(Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;Lcom/bantuxiaomi/apiadapter/channel/check/e;)V

    .line 77
    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->show()V

    .line 78
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->b:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->d()V

    .line 82
    :goto_0
    return-void

    .line 80
    :cond_0
    invoke-virtual {p0}, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->showPayDialog()V

    goto :goto_0
.end method

.method public showPayDialog()V
    .locals 3

    .prologue
    .line 85
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->d:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;-><init>(Landroid/content/Context;)V

    const-string v1, "QuickSDK\u652f\u4ed8"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->a(Ljava/lang/String;)Lcom/bantuxiaomi/apiadapter/channel/check/t$a;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->f:Lcom/bantuxiaomi/entity/OrderInfo;

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->g:Lcom/bantuxiaomi/entity/GameRoleInfo;

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->a(Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)Lcom/bantuxiaomi/apiadapter/channel/check/t$a;

    move-result-object v0

    .line 86
    const-string v1, "\u5931\u8d25"

    new-instance v2, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$3;

    invoke-direct {v2, p0}, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$3;-><init>(Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;)V

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->b(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/t$a;

    move-result-object v0

    .line 94
    const-string v1, "\u6210\u529f"

    new-instance v2, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$4;

    invoke-direct {v2, p0}, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$4;-><init>(Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;)V

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->a(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/t$a;

    move-result-object v0

    .line 102
    new-instance v1, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$5;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$5;-><init>(Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;)V

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->a(Landroid/content/DialogInterface$OnCancelListener;)Lcom/bantuxiaomi/apiadapter/channel/check/t$a;

    move-result-object v0

    .line 110
    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->a()Lcom/bantuxiaomi/apiadapter/channel/check/t;

    move-result-object v0

    .line 85
    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->c:Lcom/bantuxiaomi/apiadapter/channel/check/t;

    .line 111
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->c:Lcom/bantuxiaomi/apiadapter/channel/check/t;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/t;->show()V

    .line 112
    return-void
.end method
