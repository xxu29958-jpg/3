.class public Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter;
.super Lcom/xiaomi/gamecenter/sdk/adapter/ArrayListAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/xiaomi/gamecenter/sdk/adapter/ArrayListAdapter<",
        "Lcom/xiaomi/gamecenter/sdk/entry/PaytypeModel;",
        ">;"
    }
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/adapter/ArrayListAdapter;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 9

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

    move p3, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, v3

    const-class v1, Landroid/view/View;

    aput-object v1, v7, v0

    const-class v0, Landroid/view/ViewGroup;

    aput-object v0, v7, p3

    const-class v8, Landroid/view/View;

    const/4 v5, 0x0

    const/16 v6, 0x17a

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p3

    iget-boolean v0, p3, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    iget-object p1, p3, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Landroid/view/View;

    return-object p1

    :cond_0
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    if-nez p3, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter$a;

    goto :goto_1

    :cond_2
    :goto_0
    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter;->b:Landroid/content/Context;

    iget-object p3, v3, Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter;->b:Landroid/content/Context;

    const-string v0, "mio_item_pay"

    invoke-static {p3, v0}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->f(Landroid/content/Context;Ljava/lang/String;)I

    move-result p3

    const/4 v0, 0x0

    invoke-static {p2, p3, v0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter$a;

    invoke-direct {p3}, Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter$a;-><init>()V

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter;->b:Landroid/content/Context;

    const-string v1, "iv_logo"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter$a;->a:Landroid/widget/ImageView;

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter;->b:Landroid/content/Context;

    const-string v1, "tv_name"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter$a;->b:Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :goto_1
    iget-object v0, p3, Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter$a;->a:Landroid/widget/ImageView;

    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter;->a:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/gamecenter/sdk/entry/PaytypeModel;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/entry/PaytypeModel;->getLogo()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object p3, p3, Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter$a;->b:Landroid/widget/TextView;

    iget-object v0, v3, Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/entry/PaytypeModel;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/PaytypeModel;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method
