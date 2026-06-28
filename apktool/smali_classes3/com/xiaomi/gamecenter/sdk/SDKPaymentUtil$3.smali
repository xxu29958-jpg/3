.class public Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil;->b(ILcom/xiaomi/gamecenter/sdk/OnPayProcessListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;

.field final synthetic b:I


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;I)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$3;->a:Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;

    iput p2, p0, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$3;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$3;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x162

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->setTouch(Z)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$3;->a:Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;

    iget v1, v2, Lcom/xiaomi/gamecenter/sdk/SDKPaymentUtil$3;->b:I

    invoke-interface {v0, v1}, Lcom/xiaomi/gamecenter/sdk/OnPayProcessListener;->finishPayProcess(I)V

    return-void
.end method
