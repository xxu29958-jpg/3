.class public Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;
.super Landroid/widget/RelativeLayout;

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static final a:Ljava/lang/String;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private b:Landroid/widget/ImageView;

.field private c:Landroid/widget/TextView;

.field private d:Landroid/widget/ImageView;

.field private e:Landroid/widget/TextView;

.field private f:Landroid/view/View;

.field private g:Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/FloatMenuGridView;

.field private h:Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;

.field private i:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

.field private j:I

.field private k:Lcom/xiaomi/gamecenter/sdk/utils/j;

.field private l:Landroid/widget/ImageView;

.field private m:Landroid/widget/ImageView;

.field private n:Landroid/widget/Space;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".MiFloatMenuWindow"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->h()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->i:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->h()V

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x60e

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->a(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 12

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x60d

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "view_dimen_118"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->g(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "view_dimen_38"

    invoke-static {v1, v3}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->g(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "vip_default_icon"

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v8

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v5

    iget-object v6, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->m:Landroid/widget/ImageView;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/entry/Image;->get(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/entry/Image;

    move-result-object v7

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v9

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v10

    const/4 v11, 0x0

    invoke-static/range {v5 .. v11}, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->loadImage(Landroid/content/Context;Landroid/widget/ImageView;Lcom/xiaomi/gamecenter/sdk/entry/Image;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;)V

    return-void
.end method

.method private h()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x5fe

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/j;->c()Lcom/xiaomi/gamecenter/sdk/utils/j;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->k:Lcom/xiaomi/gamecenter/sdk/utils/j;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "mio_mifloat_menu_layout"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->f(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    invoke-virtual {v1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "mifloat_menu_userav"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->b:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "mifloat_menu_username"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->c:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "mifloat_name_top_margin"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Space;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->n:Landroid/widget/Space;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "mifloat_menu_redpoint"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->d:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "mifloat_menu_member"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->l:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "mifloat_menu_vip"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->m:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "mifloat_menu_vip_tips"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->e:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "mifloat_menu_title_parent"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->f:Landroid/view/View;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "mifloat_menu_gridview"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/FloatMenuGridView;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->g:Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/FloatMenuGridView;

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->i:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    invoke-direct {v0, v1, v3}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;-><init>(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->h:Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->g:Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/FloatMenuGridView;

    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/FloatMenuGridView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->f:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->g:Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/FloatMenuGridView;

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow$1;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow$1;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;)V

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/FloatMenuGridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->i()V

    return-void
.end method

.method private i()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x5ff

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->e()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object v3

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->f()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->i:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    if-eqz v4, :cond_a

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object v4

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->d()Lcom/xiaomi/gamecenter/sdk/entry/LoginResult;

    move-result-object v4

    if-nez v4, :cond_2

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->i:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->getAppId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->g()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->g()Ljava/lang/String;

    move-result-object v3

    :cond_1
    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->h()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/milink/MilinkAccount;->h()Ljava/lang/String;

    move-result-object v1

    :cond_2
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object v3

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->k()Lcom/xiaomi/gamecenter/sdk/account/MilinkAccountProps;

    move-result-object v3

    if-eqz v3, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/account/MilinkAccountProps;->o()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "mifloat_default_nick_name"

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_4
    :goto_0
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object v4

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->k()Lcom/xiaomi/gamecenter/sdk/account/MilinkAccountProps;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/account/MilinkAccountProps;->g()Ljava/lang/String;

    move-result-object v1

    :cond_5
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->c:Landroid/widget/TextView;

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_6
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_8

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "view_dimen_96"

    invoke-static {v4, v5}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->g(Landroid/content/Context;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "game_icon"

    invoke-static {v4, v5}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->b:Landroid/widget/ImageView;

    invoke-virtual {v5, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;->a()Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;

    move-result-object v5

    iget-object v6, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->i:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    invoke-virtual {v6}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;->getAppId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;->e(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    move-result-object v5

    sget-object v6, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_QQ:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    if-ne v6, v5, :cond_7

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a()Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    move-result-object v5

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/entry/Image;->get(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/entry/Image;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/Image;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object v5

    iget-object v6, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->b:Landroid/widget/ImageView;

    invoke-virtual {v5, v6}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a(Landroid/widget/ImageView;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a(I)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object v4

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a()Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object v4

    goto :goto_1

    :cond_7
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a()Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    move-result-object v5

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/entry/Image;->get(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/entry/Image;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/Image;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object v5

    iget-object v6, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->b:Landroid/widget/ImageView;

    invoke-virtual {v5, v6}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a(Landroid/widget/ImageView;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a(I)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object v4

    :goto_1
    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->b()V

    :cond_8
    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->k:Lcom/xiaomi/gamecenter/sdk/utils/j;

    if-eqz v4, :cond_a

    const-string v5, "pref_key_vip_tips_show"

    const/4 v6, 0x1

    invoke-virtual {v4, v5, v6}, Lcom/xiaomi/gamecenter/sdk/utils/j;->a(Ljava/lang/String;Z)Z

    move-result v4

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->e:Landroid/widget/TextView;

    if-eqz v4, :cond_9

    goto :goto_2

    :cond_9
    const/16 v0, 0x8

    :goto_2
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_a
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->a:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "headImgUrl "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "nickName "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private j()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x609

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->i:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    if-nez v1, :cond_1

    :goto_0
    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "miservicesdk://mifloat_userinfo"

    const-string v4, "\u66f4\u591a"

    invoke-static {v1, v3, v4}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->k:Lcom/xiaomi/gamecenter/sdk/utils/j;

    if-eqz v1, :cond_2

    const-string v3, "pref_key_vip_tips_show"

    invoke-virtual {v1, v3, v0}, Lcom/xiaomi/gamecenter/sdk/utils/j;->b(Ljava/lang/String;Z)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->k:Lcom/xiaomi/gamecenter/sdk/utils/j;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/utils/j;->a()V

    :cond_2
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->e:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_3
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/report/MiFloatDataReport;->c()V

    return-void
.end method

.method private k()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x60c

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->m:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getVisibility()I

    move-result v1

    const/16 v3, 0x8

    if-eq v1, v3, :cond_1

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->l:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getVisibility()I

    move-result v1

    if-eq v1, v3, :cond_1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->n:Landroid/widget/Space;

    invoke-virtual {v0, v3}, Landroid/widget/Space;->setVisibility(I)V

    return-void

    :cond_1
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->n:Landroid/widget/Space;

    invoke-virtual {v1, v0}, Landroid/widget/Space;->setVisibility(I)V

    return-void
.end method

.method private setGiftRedPackPoint(Z)V
    .locals 10

    new-instance v0, Ljava/lang/Byte;

    invoke-direct {v0, p1}, Ljava/lang/Byte;-><init>(B)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v0, v2, v9

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v9

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x607

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->h:Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v9, v1, :cond_4

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;->d()I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_3

    invoke-virtual {v1, p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;->a(Z)V

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->h:Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->notifyDataSetChanged()V

    return-void

    :cond_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return-void
.end method

.method private setGiftRedPoint(Z)V
    .locals 10

    new-instance v0, Ljava/lang/Byte;

    invoke-direct {v0, p1}, Ljava/lang/Byte;-><init>(B)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v0, v2, v9

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v9

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x604

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->h:Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v9, v1, :cond_4

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;->d()I

    move-result v2

    const/4 v4, 0x3

    if-ne v2, v4, :cond_3

    invoke-virtual {v1, p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;->a(Z)V

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->h:Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->notifyDataSetChanged()V

    return-void

    :cond_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return-void
.end method


# virtual methods
.method public a()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x600

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->d:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuInfo;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuInfo;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x608

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    if-nez p1, :cond_1

    goto/16 :goto_1

    :cond_1
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuInfo;->a()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_1

    :cond_2
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->g:Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/FloatMenuGridView;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/FloatMenuGridView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v3, 0x4

    if-ne v1, v3, :cond_3

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v4, "view_dimen_10"

    invoke-static {v1, v4}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->g(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v4}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->g(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->g:Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/FloatMenuGridView;

    invoke-virtual {v0, v3}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/FloatMenuGridView;->setNumColumns(I)V

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "view_dimen_40"

    invoke-static {v1, v3}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->g(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v3}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->g(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "view_dimen_50"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->g(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->g:Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/FloatMenuGridView;

    const/4 v3, 0x3

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/FloatMenuGridView;->setNumColumns(I)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->g:Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/FloatMenuGridView;

    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/FloatMenuGridView;->setVerticalSpacing(I)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->g:Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/FloatMenuGridView;

    const/16 v1, 0x14

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/FloatMenuGridView;->setHorizontalSpacing(I)V

    :goto_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->h:Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->d()V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->h:Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;

    invoke-interface {p1}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a([Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->g()V

    :cond_4
    :goto_1
    return-void
.end method

.method public b()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x601

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->d:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public c()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x602

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->setGiftRedPoint(Z)V

    return-void
.end method

.method public d()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x603

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->setGiftRedPoint(Z)V

    return-void
.end method

.method public e()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x605

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->setGiftRedPackPoint(Z)V

    return-void
.end method

.method public f()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x606

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->setGiftRedPackPoint(Z)V

    return-void
.end method

.method public g()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x60b

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const-string v1, "showVipAndMemberIcon"

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->l()Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;

    move-result-object v1

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->m:Landroid/widget/ImageView;

    if-eqz v3, :cond_8

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->l:Landroid/widget/ImageView;

    if-nez v3, :cond_1

    goto/16 :goto_3

    :cond_1
    const/16 v3, 0x8

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;->getId()J

    move-result-wide v4

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->d()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;->getVipLevelInfo()Lcom/xiaomi/gamecenter/sdk/entry/VipInfo;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/entry/VipInfo;->getLevel()I

    move-result v5

    if-lez v5, :cond_3

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/entry/VipInfo;->getLevelNickIcon()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow$2;

    invoke-direct {v5, p0, v4}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow$2;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->post(Ljava/lang/Runnable;)Z

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->m:Landroid/widget/ImageView;

    invoke-virtual {v4, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    :cond_3
    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->m:Landroid/widget/ImageView;

    invoke-virtual {v4, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_0
    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;->getMemInfo()Lcom/xiaomi/gamecenter/sdk/entry/MemInfo;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "mio_game_member"

    invoke-static {v4, v5}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/entry/MemInfo;->getValidateStatus()I

    move-result v1

    const/4 v5, 0x1

    if-eq v1, v5, :cond_5

    const/4 v4, 0x2

    if-eq v1, v4, :cond_4

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->l:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->k()V

    return-void

    :cond_4
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "mio_game_vip_lost_icon"

    invoke-static {v1, v3}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    :cond_5
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->l:Landroid/widget/ImageView;

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->l:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    :cond_6
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->l:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_1
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->k()V

    return-void

    :cond_7
    :goto_2
    const-string v0, "no vip info cached or user changed"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->m:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->l:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->n:Landroid/widget/Space;

    invoke-virtual {v0, v3}, Landroid/widget/Space;->setVisibility(I)V

    return-void

    :cond_8
    :goto_3
    const-string v0, "view is null , return"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/view/View;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x60a

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "mifloat_menu_title_parent"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    if-ne p1, v0, :cond_1

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->j()V

    :cond_1
    :goto_0
    return-void
.end method

.method public setMiAppEntry(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuWindow;->i:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    return-void
.end method
