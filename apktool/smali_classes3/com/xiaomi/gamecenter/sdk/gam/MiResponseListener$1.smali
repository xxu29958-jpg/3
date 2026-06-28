.class public Lcom/xiaomi/gamecenter/sdk/gam/MiResponseListener$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/gam/MiResponseListener;->sendResultCode(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic this$0:Lcom/xiaomi/gamecenter/sdk/gam/MiResponseListener;

.field final synthetic val$message:Ljava/lang/String;

.field final synthetic val$resultCode:I


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/gam/MiResponseListener;ILjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/gam/MiResponseListener$1;->this$0:Lcom/xiaomi/gamecenter/sdk/gam/MiResponseListener;

    iput p2, p0, Lcom/xiaomi/gamecenter/sdk/gam/MiResponseListener$1;->val$resultCode:I

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/gam/MiResponseListener$1;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/gam/MiResponseListener$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x2ac

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/gam/MiResponseListener$1;->this$0:Lcom/xiaomi/gamecenter/sdk/gam/MiResponseListener;

    iget v1, v2, Lcom/xiaomi/gamecenter/sdk/gam/MiResponseListener$1;->val$resultCode:I

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/gam/MiResponseListener$1;->val$message:Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Lcom/xiaomi/gamecenter/sdk/gam/MiResponseListener;->onResponseStatus(ILjava/lang/String;)V

    return-void
.end method
