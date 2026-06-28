.class public Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1$1;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x2cf

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    const-string v1, "\u5f00\u59cb\u67e5\u8be2ALI\u652f\u4ed8\u7ed3\u679c"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1$1;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;->c:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment;->b:Landroid/app/ProgressDialog;

    const-string v1, "\u6b63\u5728\u67e5\u8be2\u652f\u4ed8\u7ed3\u679c..."

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1$1;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;

    iget-object v3, v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;->c:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1$1;->a:Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;

    iget-object v4, v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment$1;->b:Ljava/lang/String;

    const-wide/16 v5, 0xfa0

    const-wide/16 v7, 0x3e8

    invoke-virtual/range {v3 .. v8}, Lcom/xiaomi/gamecenter/sdk/hy/dj/fragment/HyAlipayFragment;->a(Ljava/lang/String;JJ)V

    return-void
.end method
