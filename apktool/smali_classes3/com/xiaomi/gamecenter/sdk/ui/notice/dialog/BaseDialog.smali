.class public abstract Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;
.super Landroid/widget/RelativeLayout;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field protected a:Landroid/app/AlertDialog;

.field protected b:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeDialog;

.field public c:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;

.field public d:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public abstract a()Z
.end method

.method public b()V
    .locals 0

    return-void
.end method

.method public abstract getNoticeConfig()Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;
.end method

.method public setDialog(Landroid/app/AlertDialog;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/app/AlertDialog;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x66e

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;->a:Landroid/app/AlertDialog;

    if-eqz p1, :cond_1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog$1;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog$1;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setNoticeDialog(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeDialog;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeDialog;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x66f

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;->b:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeDialog;

    if-eqz p1, :cond_1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog$2;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog$2;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;)V

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setOnCloseListener(Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;->c:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;

    return-void
.end method

.method public setOnNoticeReportListener(Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;->d:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    return-void
.end method
