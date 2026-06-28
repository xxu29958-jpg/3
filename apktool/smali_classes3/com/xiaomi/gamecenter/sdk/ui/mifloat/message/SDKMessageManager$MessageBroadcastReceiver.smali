.class public Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager$MessageBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MessageBroadcastReceiver"
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;


# direct methods
.method private constructor <init>(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager$MessageBroadcastReceiver;->a:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager$MessageBroadcastReceiver;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager$MessageBroadcastReceiver;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    const-class v0, Landroid/content/Intent;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x628

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_4

    :cond_0
    if-nez p2, :cond_1

    goto/16 :goto_4

    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_4

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".jar.mifloat.message"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "broadcast_type"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto/16 :goto_4

    :cond_3
    const-string v0, "broadcast_messgae"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    new-instance v0, Ljava/lang/String;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/utils/a;->a(Ljava/lang/String;)[B

    move-result-object p2

    invoke-direct {v0, p2}, Ljava/lang/String;-><init>([B)V

    goto :goto_0

    :cond_4
    move-object v0, v1

    :goto_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;->c()Ljava/lang/String;

    move-result-object p2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "type:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\uff0cmessage:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p2, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    sparse-switch p2, :sswitch_data_0

    goto/16 :goto_4

    :sswitch_0
    const-string p2, "page_close"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager$MessageBroadcastReceiver;->a:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;->a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;)Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/b;

    move-result-object p1

    if-eqz p1, :cond_6

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager$MessageBroadcastReceiver;->a:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;->a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;)Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/b;

    move-result-object p1

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/b;->b()V

    return-void

    :sswitch_1
    const-string p2, "page_open"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager$MessageBroadcastReceiver;->a:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;->a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;)Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/b;

    move-result-object p1

    if-eqz p1, :cond_6

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager$MessageBroadcastReceiver;->a:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;->a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;)Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/b;

    move-result-object p1

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/b;->c()V

    return-void

    :sswitch_2
    const-string p2, "point_marquee_message"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_1

    :sswitch_3
    const-string p2, "marquee_message"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_1

    :sswitch_4
    const-string p2, "account_error"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    return-void

    :sswitch_5
    const-string p2, "redpoint"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    :goto_1
    if-eqz v0, :cond_5

    :try_start_0
    new-instance p1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity;->parseJson(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v1, p1

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object p2, v0

    move-object v1, p1

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object p2, v0

    :goto_2
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;->c()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_3
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager$MessageBroadcastReceiver;->a:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;->a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;)Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/b;

    move-result-object p1

    if-eqz p1, :cond_6

    if-eqz v1, :cond_6

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager$MessageBroadcastReceiver;->a:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;->a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/SDKMessageManager;)Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/b;

    move-result-object p1

    invoke-interface {p1, v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/b;->a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity;)V

    :cond_6
    :goto_4
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x2de1b061 -> :sswitch_5
        -0x2022568a -> :sswitch_4
        0x25324cea -> :sswitch_3
        0x2af4d83b -> :sswitch_2
        0x34acbdfa -> :sswitch_1
        0x60403c48 -> :sswitch_0
    .end sparse-switch
.end method
