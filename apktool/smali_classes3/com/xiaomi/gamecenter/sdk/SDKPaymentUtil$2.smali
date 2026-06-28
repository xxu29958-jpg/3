.class public Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/pay/b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil;->b(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;

.field final synthetic c:Landroid/app/Activity;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;Landroid/app/Activity;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$2;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$2;->b:Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$2;->c:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(ILjava/lang/String;)V
    .locals 10

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v0, v2, v9

    const/4 v0, 0x1

    aput-object p2, v2, v0

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$2;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, v9

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v0

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x161

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "pay"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/c;->a(Ljava/lang/String;)V

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u652f\u4ed8\u5931\u8d25 Payment Code:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",ErrMsg:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$2;->c:Landroid/app/Activity;

    invoke-static {v0, p2, v9}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil;->a()V

    const/16 p2, 0x2c9

    if-eq p1, p2, :cond_2

    const/16 p2, 0x25e

    if-ne p1, p2, :cond_1

    goto :goto_1

    :cond_1
    const/16 p1, -0x4653

    :goto_0
    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$2;->b:Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;

    invoke-static {p1, p2}, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil;->a(ILcom/xiaomi/gamecenter/sdk/OnPayProcessListener;)V

    return-void

    :cond_2
    :goto_1
    const/16 p1, -0x4655

    goto :goto_0
.end method

.method public a(Ljava/lang/String;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$2;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x160

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "pay"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/c;->a(Ljava/lang/String;)V

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u652f\u4ed8\u6210\u529f cpOrderId = "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;->a()Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;

    move-result-object p1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$2;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;->e(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    move-result-object p1

    const/16 v0, 0x99

    const-string v1, "EVENT_PAY"

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->ordinal()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v3}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    invoke-virtual {v3, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->eventType(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->step(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    goto :goto_0

    :cond_1
    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->eventType(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    :goto_0
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$2$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$2$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0xc12

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->eventType(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$2;->b:Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;

    invoke-static {v8, p1}, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil;->a(ILcom/xiaomi/gamecenter/sdk/OnPayProcessListener;)V

    return-void
.end method
