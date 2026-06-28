.class public Lcom/xiaomi/gamecenter/sdk/MiCommplatform$1;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/MiCommplatform;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method constructor <init>(Landroid/os/Looper;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public dispatchMessage(Landroid/os/Message;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/MiCommplatform$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v4, Landroid/os/Message;

    aput-object v4, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0xc2

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget v1, p1, Landroid/os/Message;->what:I

    packed-switch v1, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    return-void

    :pswitch_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$000()Landroid/content/Context;

    move-result-object p1

    const-string v1, "\u518d\u6309\u4e00\u6b21\u5c06\u4f1a\u9000\u51fa"

    :goto_0
    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :pswitch_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$000()Landroid/content/Context;

    move-result-object p1

    const-string v1, "\u6ca1\u6709\u7f51\u7edc\uff0c\u64cd\u4f5c\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u8bbe\u7f6e"

    goto :goto_0

    :pswitch_2
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$000()Landroid/content/Context;

    move-result-object v1

    const-string v2, "APPID \u9519\u8bef\u521d\u59cb\u5316\u5931\u8d25"

    invoke-static {v1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    new-instance v0, Ljava/lang/NullPointerException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "APPID_ERROR APPID:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_3
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$000()Landroid/content/Context;

    move-result-object p1

    const-string v1, "\u300a\u6e38\u620f\u670d\u52a1\u300b\u8fde\u63a5\u5931\u8d25\uff0c\u65e0\u6cd5\u767b\u5f55\uff0c\u8bf7\u91cd\u8bd5"

    goto :goto_0

    :pswitch_4
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$000()Landroid/content/Context;

    move-result-object p1

    const-string v1, "\u300a\u6e38\u620f\u670d\u52a1\u300b\u8fde\u63a5\u5931\u8d25\uff0c\u5e94\u7528\u4fe1\u606f\u4e3a\u7a7a\uff0c\u8bf7\u91cd\u8bd5"

    goto :goto_0

    :pswitch_5
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->access$000()Landroid/content/Context;

    move-result-object p1

    const-string v1, "\u7f51\u7edc\u9519\u8bef\uff0c\u65e0\u6cd5\u767b\u5f55\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u8bbe\u7f6e"

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
