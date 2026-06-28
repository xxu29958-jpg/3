.class public Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;
.super Landroid/widget/LinearLayout;

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/a;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private a:Landroid/widget/ImageView;

.field private b:Landroid/widget/ImageView;

.field private c:Landroid/widget/TextView;

.field private d:I

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;)Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;
    .locals 16

    const/4 v7, 0x1

    new-array v0, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v0, v8

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v5, v7, [Ljava/lang/Class;

    const-class v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;

    aput-object v1, v5, v8

    const-class v6, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;

    const/4 v3, 0x0

    const/16 v4, 0x5f4

    move-object/from16 v1, p0

    invoke-static/range {v0 .. v6}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v2, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    return-object v0

    :cond_1
    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->c:Landroid/widget/TextView;

    invoke-virtual/range {p1 .. p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual/range {p1 .. p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;->e()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->e:Ljava/lang/String;

    invoke-virtual/range {p1 .. p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;->b()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->f:Ljava/lang/String;

    invoke-virtual/range {p1 .. p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;->d()I

    move-result v2

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->a:Landroid/widget/ImageView;

    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-ne v2, v7, :cond_2

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->a:Landroid/widget/ImageView;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "mifloat_menu_welfare"

    :goto_0
    invoke-static {v2, v3}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    goto :goto_1

    :cond_2
    const/4 v0, 0x2

    if-ne v2, v0, :cond_3

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->a:Landroid/widget/ImageView;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "mifloat_menu_gift"

    goto :goto_0

    :cond_3
    const/4 v0, 0x3

    if-ne v2, v0, :cond_4

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->a:Landroid/widget/ImageView;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "mifloat_menu_coup"

    goto :goto_0

    :cond_4
    invoke-virtual/range {p1 .. p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, "mio_empty_dark"

    if-eqz v2, :cond_5

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->a:Landroid/widget/ImageView;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-static {v0, v2, v3}, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->bindImagePlaceHolder(Landroid/content/Context;Landroid/widget/ImageView;I)V

    goto :goto_1

    :cond_5
    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->getContext()Landroid/content/Context;

    move-result-object v9

    iget-object v10, v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->a:Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/entry/Image;->get(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/entry/Image;

    move-result-object v11

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v3}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v12

    iget v13, v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->d:I

    const/4 v15, 0x0

    move v14, v13

    invoke-static/range {v9 .. v15}, Lcom/xiaomi/gamecenter/sdk/ui/notice/imageload/ImageLoader;->loadImage(Landroid/content/Context;Landroid/widget/ImageView;Lcom/xiaomi/gamecenter/sdk/entry/Image;IIILcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgTransformation;)V

    :goto_1
    invoke-virtual/range {p1 .. p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;->c()Z

    move-result v0

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->b:Landroid/widget/ImageView;

    if-eqz v0, :cond_6

    goto :goto_2

    :cond_6
    const/16 v8, 0x8

    :goto_2
    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    return-object v1
.end method

.method public a(Landroid/view/View;I)V
    .locals 8

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 p2, 0x2

    new-array v1, p2, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object v0, v1, p1

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, p2, [Ljava/lang/Class;

    const-class p2, Landroid/view/View;

    aput-object p2, v6, v2

    sget-object p2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p2, v6, p1

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x5f5

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->e:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    :goto_0
    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->e:Ljava/lang/String;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->f:Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/report/MiFloatDataReport;->a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;)V

    return-void
.end method

.method public onFinishInflate()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x5f3

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0}, Landroid/widget/LinearLayout;->onFinishInflate()V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "mifloat_menu_icon"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->a:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "mifloat_menu_icon_redpoint"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->b:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "mifloat_menu_name"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->c:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "view_dimen_134"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->g(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->d:I

    return-void
.end method

.method public setAppEntry(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->g:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    return-void
.end method
