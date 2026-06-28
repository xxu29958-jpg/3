.class public Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private a:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private b:Landroid/view/View;

.field private c:I

.field private d:Landroid/content/Context;

.field private e:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;


# direct methods
.method private constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;ILcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;->a:Landroid/util/SparseArray;

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;->d:Landroid/content/Context;

    iput-object p5, p0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;->e:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const/4 p5, 0x0

    invoke-virtual {p1, p3, p2, p5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;

    invoke-virtual {p1, p4}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->setAppEntry(Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)V

    invoke-virtual {p1, p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuIconItem;->setTag(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;->b:Landroid/view/View;

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;->b:Landroid/view/View;

    return-object p0
.end method

.method public static a(Landroid/content/Context;Landroid/view/View;Landroid/view/ViewGroup;IILcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;)Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;
    .locals 13

    move/from16 v0, p4

    new-instance v1, Ljava/lang/Integer;

    move/from16 v4, p3

    invoke-direct {v1, v4}, Ljava/lang/Integer;-><init>(I)V

    new-instance v2, Ljava/lang/Integer;

    invoke-direct {v2, v0}, Ljava/lang/Integer;-><init>(I)V

    const/4 v3, 0x7

    new-array v5, v3, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object p0, v5, v6

    const/4 v7, 0x1

    aput-object p1, v5, v7

    const/4 v8, 0x2

    aput-object p2, v5, v8

    const/4 v9, 0x3

    aput-object v1, v5, v9

    const/4 v1, 0x4

    aput-object v2, v5, v1

    const/4 v2, 0x5

    aput-object p5, v5, v2

    const/4 v10, 0x6

    aput-object p6, v5, v10

    move v11, v7

    sget-object v7, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v3, v3, [Ljava/lang/Class;

    const-class v12, Landroid/content/Context;

    aput-object v12, v3, v6

    const-class v6, Landroid/view/View;

    aput-object v6, v3, v11

    const-class v6, Landroid/view/ViewGroup;

    aput-object v6, v3, v8

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v3, v9

    aput-object v6, v3, v1

    const-class v1, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    aput-object v1, v3, v2

    const-class v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;

    aput-object v1, v3, v10

    const-class v11, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;

    const/4 v6, 0x0

    const/4 v8, 0x1

    const/16 v9, 0x6c2

    move-object v10, v3

    invoke-static/range {v5 .. v11}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object p0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;

    return-object p0

    :cond_0
    if-nez p1, :cond_1

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;

    move-object v2, p0

    move-object v3, p2

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    invoke-direct/range {v1 .. v6}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;ILcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;)V

    goto :goto_0

    :cond_1
    move-object/from16 v6, p6

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;

    invoke-virtual {v1, v6}, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;->a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;)V

    iput-object p1, v1, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;->b:Landroid/view/View;

    :goto_0
    iput v0, v1, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;->c:I

    return-object v1
.end method


# virtual methods
.method public a()Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;->b:Landroid/view/View;

    return-object v0
.end method

.method public a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;->e:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;

    return-void
.end method

.method public b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/widget/gridview/MiFloatMenuGridAdapter$a;->e:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/menu/MiFloatMenuItemInfo;

    return-object v0
.end method
