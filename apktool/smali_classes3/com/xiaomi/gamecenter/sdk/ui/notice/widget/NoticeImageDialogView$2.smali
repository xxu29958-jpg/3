.class public Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$2;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p1, Landroid/view/View;

    aput-object p1, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x6a9

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->a(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->d(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;

    move-result-object p1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->b(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->c(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)Z

    move-result v1

    invoke-interface {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;->a(Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;Z)V

    :cond_1
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->e(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->f(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    move-result-object p1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->b(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->c(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)Z

    move-result v1

    invoke-interface {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;->a(Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;Z)V

    :cond_2
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->g(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)V

    return-void
.end method
