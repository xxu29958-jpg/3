.class public Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->a(Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$5;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$5;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x6b6

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$5;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->k(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->onPreDraw()Z

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$5;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->k(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->getLayout()Landroid/text/Layout;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/text/Layout;->getLineWidth(I)F

    move-result v0

    float-to-int v0, v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$5;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->k(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->getWidth()I

    move-result v1

    if-le v0, v1, :cond_1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$5;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->k(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->startScroll()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method
