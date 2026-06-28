.class public final Lcom/bantuxiaomi/apiadapter/channel/check/b;
.super Landroid/widget/BaseAdapter;
.source "ActionBoxListAdapter.java"


# instance fields
.field private a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private b:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List",
            "<",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;)V"
        }
    .end annotation

    .prologue
    .line 18
    .local p2, "data":Ljava/util/List;, "Ljava/util/List<Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;>;"
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 19
    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/b;->a:Ljava/util/List;

    .line 20
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/b;->b:Landroid/content/Context;

    .line 21
    return-void
.end method


# virtual methods
.method public final getCount()I
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/b;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public final getItem(I)Ljava/lang/Object;
    .locals 1
    .param p1, "arg0"    # I

    .prologue
    .line 30
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/b;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final getItemId(I)J
    .locals 2
    .param p1, "arg0"    # I

    .prologue
    .line 35
    int-to-long v0, p1

    return-wide v0
.end method

.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 40
    if-nez p2, :cond_0

    .line 43
    new-instance p2, Lcom/bantuxiaomi/apiadapter/channel/check/c;

    .end local p2    # "convertView":Landroid/view/View;
    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/b;->b:Landroid/content/Context;

    invoke-direct {p2, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/c;-><init>(Landroid/content/Context;)V

    .line 44
    .restart local p2    # "convertView":Landroid/view/View;
    const/16 v2, 0x3e8

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 45
    .local v1, "actionName":Landroid/widget/TextView;
    const/16 v2, 0x3e9

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 46
    .local v0, "actionDes":Landroid/widget/TextView;
    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/b;->a:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    const-string v3, "actionName"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 47
    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/b;->a:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    const-string v3, "actionDes"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 49
    .end local v0    # "actionDes":Landroid/widget/TextView;
    .end local v1    # "actionName":Landroid/widget/TextView;
    :cond_0
    return-object p2
.end method
