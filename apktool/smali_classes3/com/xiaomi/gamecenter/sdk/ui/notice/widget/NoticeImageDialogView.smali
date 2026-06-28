.class public Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;
.super Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private e:Landroid/widget/ImageView;

.field private f:Landroid/widget/TextView;

.field private g:Landroid/widget/CheckBox;

.field private h:Landroid/widget/TextView;

.field private i:Landroid/widget/LinearLayout;

.field private j:Landroid/widget/RelativeLayout;

.field private k:Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

.field private l:Z

.field private m:I

.field private n:I

.field private o:I

.field private p:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->l:Z

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->c()V

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->c:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;

    return-object p0
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->l:Z

    return p1
.end method

.method static synthetic b(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->k:Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    return-object p0
.end method

.method private c()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x6a2

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "mio_notice_image_dialog"

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0xd

    const/4 v5, -0x1

    invoke-virtual {v3, v4, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "mio_notice_image"

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    iput-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->e:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "mio_notice_close"

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->f:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "mio_notice_checkbox"

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    iput-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->g:Landroid/widget/CheckBox;

    invoke-virtual {v3, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->g:Landroid/widget/CheckBox;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$1;

    invoke-direct {v3, p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$1;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)V

    invoke-virtual {v0, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->f:Landroid/widget/TextView;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$2;

    invoke-direct {v3, p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$2;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "mio_notice_checkbox_tip"

    invoke-static {v0, v3}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->h:Landroid/widget/TextView;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$3;

    invoke-direct {v3, p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$3;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "mio_notice_img_parent"

    invoke-static {v0, v3}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->j:Landroid/widget/RelativeLayout;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$4;

    invoke-direct {v3, p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView$4;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)V

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "mio_notice_checkbox_parent"

    invoke-static {v0, v3}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->i:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "view_dimen_1800"

    invoke-static {v1, v3}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->h(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->m:I

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "view_dimen_880"

    invoke-static {v1, v3}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->h(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->n:I

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "view_dimen_960"

    invoke-static {v1, v3}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->h(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->o:I

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "view_dimen_1732"

    invoke-static {v1, v3}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->h(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->p:I

    return-void
.end method

.method static synthetic c(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->l:Z

    return p0
.end method

.method static synthetic d(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->c:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;

    return-object p0
.end method

.method private d()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x6a6

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->b:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeDialog;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->c:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->b:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeDialog;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeDialog;->dismiss()V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->b:Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeDialog;

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic e(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->d:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    return-object p0
.end method

.method static synthetic f(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->d:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    return-object p0
.end method

.method static synthetic g(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x6a7

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->d()V

    return-void
.end method

.method static synthetic h(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)Landroid/widget/CheckBox;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->g:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic i(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->d:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    return-object p0
.end method

.method static synthetic j(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;)Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->d:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    return-object p0
.end method


# virtual methods
.method public a(Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v4, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    aput-object v4, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x6a3

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->k:Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;->b()I

    move-result v1

    if-eq v1, v0, :cond_2

    :goto_0
    return-void

    :cond_2
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->d:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    if-eqz v1, :cond_3

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->d:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    invoke-interface {v1, p1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;->a(Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;)V

    :cond_3
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_4

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;->f()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->j:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;->k()I

    move-result v3

    div-int/lit8 v3, v3, 0x3

    int-to-float v3, v3

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/utils/DisplayUtils;->b(Landroid/content/Context;)F

    move-result v4

    mul-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;->l()I

    move-result p1

    :goto_1
    div-int/lit8 p1, p1, 0x3

    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/utils/DisplayUtils;->b(Landroid/content/Context;)F

    move-result v4

    mul-float/2addr p1, v4

    float-to-int p1, p1

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput p1, v1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    goto :goto_2

    :cond_4
    if-ne v1, v0, :cond_5

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;->e()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->j:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;->i()I

    move-result v3

    div-int/lit8 v3, v3, 0x3

    int-to-float v3, v3

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/utils/DisplayUtils;->b(Landroid/content/Context;)F

    move-result v4

    mul-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;->j()I

    move-result p1

    goto :goto_1

    :cond_5
    const-string v0, ""

    :goto_2
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const-string v1, "mio_empty_dark"

    if-eqz p1, :cond_6

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->e:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void

    :cond_6
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a()Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    move-result-object p1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/entry/Image;->get(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/entry/Image;

    move-result-object v0

    invoke-virtual {p1, v3, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/Image;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object p1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->e:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a(Landroid/widget/ImageView;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object p1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a(I)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->b()V

    return-void
.end method

.method public a()Z
    .locals 1

    iget-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->l:Z

    return v0
.end method

.method public b()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x6a5

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;->b()V

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->d()V

    return-void
.end method

.method public getNoticeConfig()Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->k:Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    return-object v0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/res/Configuration;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x6a4

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->k:Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    if-eqz p1, :cond_1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeImageDialogView;->a(Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;)V

    :cond_1
    :goto_0
    return-void
.end method
