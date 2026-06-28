.class public Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;->setNoticeDialog(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeDialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 10

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object p1, v2, v9

    const/4 p1, 0x1

    aput-object v0, v2, p1

    const/4 v0, 0x2

    aput-object p3, v2, v0

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog$2;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Landroid/content/DialogInterface;

    aput-object v1, v7, v9

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, p1

    const-class v1, Landroid/view/KeyEvent;

    aput-object v1, v7, v0

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x671

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    const/4 v0, 0x4

    if-ne p2, v0, :cond_3

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-ne p2, p1, :cond_3

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p2

    if-nez p2, :cond_3

    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;->getNoticeConfig()Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    move-result-object p2

    iget-object p3, v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;

    iget-object p3, p3, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;->d:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    if-eqz p3, :cond_1

    iget-object p3, v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;

    iget-object p3, p3, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;->d:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;->a()Z

    move-result v0

    invoke-interface {p3, p2, v0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;->b(Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;Z)V

    :cond_1
    iget-object p3, v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;

    iget-object p3, p3, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;->c:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;

    if-eqz p3, :cond_2

    iget-object p3, v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;

    iget-object p3, p3, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;->c:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;->a()Z

    move-result v0

    invoke-interface {p3, p2, v0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;->a(Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;Z)V

    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog$2;->a:Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;->b()V

    :cond_2
    return p1

    :cond_3
    return v9
.end method
