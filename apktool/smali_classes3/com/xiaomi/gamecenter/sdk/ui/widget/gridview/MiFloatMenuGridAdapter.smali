.class public Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;
.super Landroid/widget/BaseAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;
    }
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field protected a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;",
            ">;"
        }
    .end annotation
.end field

.field protected b:Z

.field protected c:Ljava/lang/String;

.field protected d:Ljava/lang/String;

.field protected e:Z

.field protected f:Ljava/lang/Object;

.field public g:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

.field private h:Landroid/content/Context;

.field private i:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)V
    .locals 1

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->f:Ljava/lang/Object;

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->h:Landroid/content/Context;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->b:Z

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->g:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    const-string p2, "mio_mifloat_meun_icon_item"

    invoke-static {p1, p2}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->f(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->i:I

    return-void
.end method

.method public static a(Ljava/util/List;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)Z"
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p0, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Ljava/util/List;

    aput-object v2, v6, v8

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x6bb

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object p0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_0
    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-lez p0, :cond_1

    return v8

    :cond_1
    return v0
.end method


# virtual methods
.method public a(Landroid/view/View;ILcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;)Landroid/view/View;
    .locals 8

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 p2, 0x3

    new-array v1, p2, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object v0, v1, v3

    const/4 v0, 0x2

    aput-object p3, v1, v0

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, p2, [Ljava/lang/Class;

    const-class p2, Landroid/view/View;

    aput-object p2, v6, v2

    sget-object p2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p2, v6, v4

    const-class p2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;

    aput-object p2, v6, v0

    const-class v7, Landroid/view/View;

    const/4 v4, 0x0

    const/16 v5, 0x6c0

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p2

    iget-boolean v0, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    iget-object p1, p2, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Landroid/view/View;

    return-object p1

    :cond_0
    instance-of p2, p1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;

    if-eqz p2, :cond_1

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;

    invoke-virtual {p1, p3}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;)Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;

    move-result-object p1

    :cond_1
    return-object p1
.end method

.method public a(I)Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;
    .locals 9

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v3

    const-class v8, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;

    const/4 v5, 0x0

    const/16 v6, 0x6be

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    :goto_0
    check-cast p1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;

    return-object p1

    :cond_0
    const/4 v0, 0x0

    if-gez p1, :cond_1

    return-object v0

    :cond_1
    iget-boolean v1, v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->b:Z

    if-eqz v1, :cond_3

    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a:Ljava/util/List;

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt p1, v1, :cond_2

    return-object v0

    :cond_2
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public a()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a:Ljava/util/List;

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->c:Ljava/lang/String;

    return-void
.end method

.method public a([Ljava/lang/Object;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, [Ljava/lang/Object;

    aput-object v0, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x6ba

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1, v8}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a([Ljava/lang/Object;Z)[Ljava/lang/Object;

    return-void
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public a([Ljava/lang/Object;Z)[Ljava/lang/Object;
    .locals 11

    new-instance v0, Ljava/lang/Byte;

    invoke-direct {v0, p2}, Ljava/lang/Byte;-><init>(B)V

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object p1, v2, v9

    const/4 v10, 0x1

    aput-object v0, v2, v10

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v0, [Ljava/lang/Object;

    aput-object v0, v7, v9

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v10

    const-class v8, [Ljava/lang/Object;

    const/4 v5, 0x0

    const/16 v6, 0x6b9

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    return-object p1

    :cond_0
    if-eqz p1, :cond_7

    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->f:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iput-boolean v10, v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->b:Z

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a:Ljava/util/List;

    const/16 v2, 0x28

    if-nez v0, :cond_1

    iput-boolean v10, v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->e:Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a:Ljava/util/List;

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_2

    iput-boolean v10, v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->e:Z

    goto :goto_0

    :cond_2
    iput-boolean v9, v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->e:Z

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    :goto_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    array-length v2, p1

    move v4, v9

    :goto_1
    if-ge v4, v2, :cond_6

    aget-object v5, p1, v4

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->b()Z

    move-result v6

    if-eqz v6, :cond_4

    iget-object v6, v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;

    move-object v8, v5

    check-cast v8, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;

    invoke-virtual {p0, v7, v8}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;)Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_2

    :cond_4
    if-eqz p2, :cond_5

    iget-object v6, v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a:Ljava/util/List;

    move-object v7, v5

    check-cast v7, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;

    invoke-interface {v6, v9, v7}, Ljava/util/List;->add(ILjava/lang/Object;)V

    check-cast v5, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_5
    iget-object v6, v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a:Ljava/util/List;

    check-cast v5, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_6
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->c()V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->notifyDataSetChanged()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object p1

    monitor-exit v1

    return-object p1

    :catchall_0
    move-exception v0

    move-object p1, v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_7
    iput-boolean v9, v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->b:Z

    const/4 p1, 0x0

    return-object p1
.end method

.method public b(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->d:Ljava/lang/String;

    return-void
.end method

.method public b()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public c()V
    .locals 0

    return-void
.end method

.method public d()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x6bc

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a:Ljava/util/List;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    return-void

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public getCount()I
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x6bd

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v3, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v3, :cond_0

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_0
    iget-boolean v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->b:Z

    if-eqz v1, :cond_1

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a:Ljava/util/List;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    :cond_1
    return v0
.end method

.method public synthetic getItem(I)Ljava/lang/Object;
    .locals 9

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v3

    const-class v8, Ljava/lang/Object;

    const/4 v5, 0x0

    const/16 v6, 0x6c1

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/lang/Object;

    return-object p1

    :cond_0
    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a(I)Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    iget-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->b:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a:Ljava/util/List;

    if-eqz v0, :cond_0

    int-to-long v0, p1

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 11

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object p2, v2, v0

    const/4 v4, 0x2

    aput-object p3, v2, v4

    move v5, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, v3

    const-class v1, Landroid/view/View;

    aput-object v1, v7, v0

    const-class v0, Landroid/view/ViewGroup;

    aput-object v0, v7, v5

    const-class v8, Landroid/view/View;

    const/4 v5, 0x0

    const/16 v6, 0x6bf

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Landroid/view/View;

    return-object p1

    :cond_0
    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;

    iget-object v4, v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->h:Landroid/content/Context;

    iget v7, v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->i:I

    iget-object v9, v3, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->g:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    move v8, p1

    move-object v5, p2

    move-object v6, p3

    invoke-static/range {v4 .. v10}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;->a(Landroid/content/Context;Landroid/view/View;Landroid/view/ViewGroup;IILcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;)Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;->a(Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, v8}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a(I)Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;

    move-result-object p2

    invoke-virtual {p0, p1, v8, p2}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;->a(Landroid/view/View;ILcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
