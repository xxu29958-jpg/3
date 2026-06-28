.class Lcom/bantuxiaomi/Payment$1;
.super Ljava/lang/Object;
.source "Payment.java"

# interfaces
.implements Lcom/bantuxiaomi/notifier/PayNotifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/Payment;->doPay(Landroid/app/Activity;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;Lcom/bantuxiaomi/entity/UserInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/Payment;

.field private final synthetic b:Landroid/app/Activity;

.field private final synthetic c:Lcom/bantuxiaomi/entity/UserInfo;

.field private final synthetic d:Lcom/bantuxiaomi/entity/OrderInfo;

.field private final synthetic e:Lcom/bantuxiaomi/entity/GameRoleInfo;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/Payment;Landroid/app/Activity;Lcom/bantuxiaomi/entity/UserInfo;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/Payment$1;->a:Lcom/bantuxiaomi/Payment;

    iput-object p2, p0, Lcom/bantuxiaomi/Payment$1;->b:Landroid/app/Activity;

    iput-object p3, p0, Lcom/bantuxiaomi/Payment$1;->c:Lcom/bantuxiaomi/entity/UserInfo;

    iput-object p4, p0, Lcom/bantuxiaomi/Payment$1;->d:Lcom/bantuxiaomi/entity/OrderInfo;

    iput-object p5, p0, Lcom/bantuxiaomi/Payment$1;->e:Lcom/bantuxiaomi/entity/GameRoleInfo;

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Ljava/lang/String;)V
    .locals 2
    .param p1, "cpOrderID"    # Ljava/lang/String;

    .prologue
    .line 138
    const-string v0, "BaseLib.Payment"

    const-string v1, "qk pay cancel"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    iget-object v0, p0, Lcom/bantuxiaomi/Payment$1;->a:Lcom/bantuxiaomi/Payment;

    invoke-static {v0}, Lcom/bantuxiaomi/Payment;->d(Lcom/bantuxiaomi/Payment;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 140
    iget-object v0, p0, Lcom/bantuxiaomi/Payment$1;->a:Lcom/bantuxiaomi/Payment;

    invoke-static {v0}, Lcom/bantuxiaomi/Payment;->e(Lcom/bantuxiaomi/Payment;)V

    .line 143
    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 144
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v0

    .line 145
    invoke-interface {v0, p1}, Lcom/bantuxiaomi/notifier/PayNotifier;->onCancel(Ljava/lang/String;)V

    .line 147
    :cond_1
    return-void
.end method

.method public onFailed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "cpOrderID"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;
    .param p3, "trace"    # Ljava/lang/String;

    .prologue
    const/4 v4, 0x1

    .line 152
    const-string v2, "BaseLib.Payment"

    const-string v3, "qk pay failed"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    iget-object v2, p0, Lcom/bantuxiaomi/Payment$1;->a:Lcom/bantuxiaomi/Payment;

    invoke-static {v2}, Lcom/bantuxiaomi/Payment;->f(Lcom/bantuxiaomi/Payment;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 154
    iget-object v2, p0, Lcom/bantuxiaomi/Payment$1;->a:Lcom/bantuxiaomi/Payment;

    invoke-static {v2}, Lcom/bantuxiaomi/Payment;->g(Lcom/bantuxiaomi/Payment;)V

    .line 157
    :cond_0
    const-string v2, "80001"

    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 159
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;

    .line 160
    iget-object v2, p0, Lcom/bantuxiaomi/Payment$1;->b:Landroid/app/Activity;

    .line 159
    invoke-direct {v0, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;-><init>(Landroid/content/Context;)V

    .line 161
    .local v0, "limitAlertDialogLayout":Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;
    invoke-static {p2}, Lcom/bantuxiaomi/utility/k;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;->setContent(Ljava/lang/String;)V

    .line 163
    new-instance v1, Lcom/bantuxiaomi/Payment$1$1;

    invoke-direct {v1, p0, v0}, Lcom/bantuxiaomi/Payment$1$1;-><init>(Lcom/bantuxiaomi/Payment$1;Lcom/bantuxiaomi/apiadapter/channel/check/e;)V

    .line 171
    .local v1, "warnAlertDialog":Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;
    invoke-virtual {v1, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->setCancelable(Z)V

    .line 172
    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->show()V

    .line 177
    .end local v0    # "limitAlertDialogLayout":Lcom/bantuxiaomi/apiadapter/channel/check/LimitAlertDialogLayout;
    .end local v1    # "warnAlertDialog":Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;
    :cond_1
    :goto_0
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 178
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bantuxiaomi/Platform;->getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;

    move-result-object v2

    .line 179
    invoke-interface {v2, p1, p2, p3}, Lcom/bantuxiaomi/notifier/PayNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    :cond_2
    return-void

    .line 174
    :cond_3
    const-string v2, "80000"

    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 175
    iget-object v2, p0, Lcom/bantuxiaomi/Payment$1;->b:Landroid/app/Activity;

    invoke-static {v2, p2, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method

.method public onSuccess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 12
    .param p1, "sdkOrderID"    # Ljava/lang/String;
    .param p2, "cpOrderID"    # Ljava/lang/String;
    .param p3, "extrasParams"    # Ljava/lang/String;

    .prologue
    const/4 v11, 0x4

    const/4 v10, 0x3

    const/4 v9, 0x2

    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 103
    const-string v0, "BaseLib.Payment"

    const-string v1, "qk pay success, call channel pay"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    iget-object v0, p0, Lcom/bantuxiaomi/Payment$1;->a:Lcom/bantuxiaomi/Payment;

    invoke-static {v0}, Lcom/bantuxiaomi/Payment;->a(Lcom/bantuxiaomi/Payment;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 105
    iget-object v0, p0, Lcom/bantuxiaomi/Payment$1;->a:Lcom/bantuxiaomi/Payment;

    invoke-static {v0}, Lcom/bantuxiaomi/Payment;->b(Lcom/bantuxiaomi/Payment;)V

    .line 110
    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    .line 111
    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->BEFOER_CHANNEL_PAY:Lcom/bantuxiaomi/plugin/PluginNode;

    const/4 v2, 0x7

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/bantuxiaomi/Payment$1;->b:Landroid/app/Activity;

    aput-object v3, v2, v5

    iget-object v3, p0, Lcom/bantuxiaomi/Payment$1;->c:Lcom/bantuxiaomi/entity/UserInfo;

    aput-object v3, v2, v4

    .line 112
    iget-object v3, p0, Lcom/bantuxiaomi/Payment$1;->d:Lcom/bantuxiaomi/entity/OrderInfo;

    aput-object v3, v2, v9

    iget-object v3, p0, Lcom/bantuxiaomi/Payment$1;->e:Lcom/bantuxiaomi/entity/GameRoleInfo;

    aput-object v3, v2, v10

    aput-object p1, v2, v11

    const/4 v3, 0x5

    aput-object p2, v2, v3

    const/4 v3, 0x6

    .line 113
    aput-object p3, v2, v3

    .line 110
    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    .line 115
    iget-object v0, p0, Lcom/bantuxiaomi/Payment$1;->c:Lcom/bantuxiaomi/entity/UserInfo;

    invoke-virtual {v0}, Lcom/bantuxiaomi/entity/UserInfo;->getIsQGPay()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_2

    .line 117
    iget-object v0, p0, Lcom/bantuxiaomi/Payment$1;->a:Lcom/bantuxiaomi/Payment;

    iput-boolean v4, v0, Lcom/bantuxiaomi/Payment;->a:Z

    .line 118
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    const-string v1, "trade_percent"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 119
    iget-object v0, p0, Lcom/bantuxiaomi/Payment$1;->d:Lcom/bantuxiaomi/entity/OrderInfo;

    invoke-virtual {v0}, Lcom/bantuxiaomi/entity/OrderInfo;->getAmount()D

    move-result-wide v0

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v2

    const-string v3, "trade_percent"

    invoke-virtual {v2, v3}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    mul-double v7, v0, v2

    .line 120
    .local v7, "newAmount":D
    sget-object v0, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-static {v0}, Ljava/text/DecimalFormat;->getInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v6

    check-cast v6, Ljava/text/DecimalFormat;

    .line 121
    .local v6, "df":Ljava/text/DecimalFormat;
    const-string v0, "#.000"

    invoke-virtual {v6, v0}, Ljava/text/DecimalFormat;->applyPattern(Ljava/lang/String;)V

    .line 122
    iget-object v0, p0, Lcom/bantuxiaomi/Payment$1;->d:Lcom/bantuxiaomi/entity/OrderInfo;

    invoke-virtual {v6, v7, v8}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/entity/OrderInfo;->setAmount(D)V

    .line 123
    const-string v0, "BaseLib"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "    "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v2

    const-string v3, "trade_percent"

    invoke-virtual {v2, v3}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/bantuxiaomi/Payment$1;->d:Lcom/bantuxiaomi/entity/OrderInfo;

    invoke-virtual {v2}, Lcom/bantuxiaomi/entity/OrderInfo;->getAmount()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    .end local v6    # "df":Ljava/text/DecimalFormat;
    .end local v7    # "newAmount":D
    :cond_1
    iget-object v0, p0, Lcom/bantuxiaomi/Payment$1;->a:Lcom/bantuxiaomi/Payment;

    invoke-static {v0}, Lcom/bantuxiaomi/Payment;->c(Lcom/bantuxiaomi/Payment;)Lcom/bantuxiaomi/apiadapter/IAdapterFactory;

    move-result-object v0

    invoke-interface {v0}, Lcom/bantuxiaomi/apiadapter/IAdapterFactory;->adtPay()Lcom/bantuxiaomi/apiadapter/IPayAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/Payment$1;->b:Landroid/app/Activity;

    .line 126
    iget-object v4, p0, Lcom/bantuxiaomi/Payment$1;->d:Lcom/bantuxiaomi/entity/OrderInfo;

    iget-object v5, p0, Lcom/bantuxiaomi/Payment$1;->e:Lcom/bantuxiaomi/entity/GameRoleInfo;

    move-object v2, p1

    move-object v3, p3

    .line 125
    invoke-interface/range {v0 .. v5}, Lcom/bantuxiaomi/apiadapter/IPayAdapter;->pay(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V

    .line 134
    :goto_0
    return-void

    .line 128
    :cond_2
    invoke-static {}, Lcom/bantuxiaomi/plugin/PluginManager;->a()Lcom/bantuxiaomi/plugin/PluginManager;

    move-result-object v0

    .line 129
    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->BEFOER_CHANNEL_PAY:Lcom/bantuxiaomi/plugin/PluginNode;

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/bantuxiaomi/Payment$1;->b:Landroid/app/Activity;

    aput-object v3, v2, v5

    .line 130
    const-string v3, "switchToQkGamePay"

    aput-object v3, v2, v4

    iget-object v3, p0, Lcom/bantuxiaomi/Payment$1;->d:Lcom/bantuxiaomi/entity/OrderInfo;

    aput-object v3, v2, v9

    .line 131
    iget-object v3, p0, Lcom/bantuxiaomi/Payment$1;->e:Lcom/bantuxiaomi/entity/GameRoleInfo;

    aput-object v3, v2, v10

    iget-object v3, p0, Lcom/bantuxiaomi/Payment$1;->c:Lcom/bantuxiaomi/entity/UserInfo;

    aput-object v3, v2, v11

    const/4 v3, 0x5

    aput-object p1, v2, v3

    const/4 v3, 0x6

    aput-object p2, v2, v3

    const/4 v3, 0x7

    .line 132
    aput-object p3, v2, v3

    .line 128
    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginManager;->a(Lcom/bantuxiaomi/plugin/PluginNode;[Ljava/lang/Object;)V

    goto :goto_0
.end method
