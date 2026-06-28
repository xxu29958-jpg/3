.class public Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$1;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public dispatchMessage(Landroid/os/Message;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/os/Message;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x55a

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x2710

    const-string v3, "MiGameSDK"

    if-eq v0, v1, :cond_7

    const/16 v1, 0x4e20

    if-eq v0, v1, :cond_6

    const/16 v1, 0x7530

    if-eq v0, v1, :cond_4

    const v1, 0x9c40

    if-eq v0, v1, :cond_1

    goto/16 :goto_0

    :cond_1
    const-string v0, "ViewSelectAccount dispatchMessage:40000"

    invoke-static {v3, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;->a()Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->b(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;)Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;->e(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    move-result-object v0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->c(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->d(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransCircle;

    move-result-object v1

    if-nez v1, :cond_2

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransCircle;

    invoke-direct {v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransCircle;-><init>()V

    invoke-static {v1, v3}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->a(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransCircle;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransCircle;

    :cond_2
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_QQ:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    const-string v3, "mio_login_wait_default_icon"

    if-ne v0, v1, :cond_3

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a()Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/entry/Image;->get(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/entry/Image;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/Image;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object p1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->e(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a(Landroid/widget/ImageView;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object p1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v3}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a(I)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a()Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->b()V

    return-void

    :cond_3
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a()Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/entry/Image;->get(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/entry/Image;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/Image;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object p1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->e(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a(Landroid/widget/ImageView;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object p1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v3}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a(I)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->b()V

    return-void

    :cond_4
    const-string v0, "ViewSelectAccount dispatchMessage:30000"

    invoke-static {v3, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->a(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->a(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    :goto_0
    return-void

    :cond_6
    const-string p1, "ViewSelectAccount dispatchMessage:20000"

    invoke-static {v3, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->h()V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0x7e2

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    const/16 v0, 0x7531

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->b(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;I)V

    return-void

    :cond_7
    const-string v0, "ViewSelectAccount dispatchMessage:10000"

    invoke-static {v3, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->h()V

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount$1;->a:Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;

    invoke-static {v0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;->a(Lcom/xiaomi/gamecenter/sdk/ui/actlayout/ViewSelectAccount;I)V

    return-void
.end method
