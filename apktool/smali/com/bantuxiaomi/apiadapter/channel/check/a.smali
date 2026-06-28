.class public final Lcom/bantuxiaomi/apiadapter/channel/check/a;
.super Landroid/app/Dialog;
.source "ActionBoxDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bantuxiaomi/apiadapter/channel/check/a$a;
    }
.end annotation


# static fields
.field public static final a:I = 0x0

.field public static final b:I = 0x1

.field public static final c:I = 0x2

.field public static final d:I = 0x3


# instance fields
.field private e:Landroid/widget/ListView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 31
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "qk_game_style_loading"

    const-string v3, "style"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-direct {p0, p1, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 32
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/a;->requestWindowFeature(I)Z

    .line 33
    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/a$a;

    invoke-direct {v1, p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/a$a;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/a;Landroid/content/Context;)V

    iput-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/a;->e:Landroid/widget/ListView;

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "actionName"

    const-string v3, "\u6d4b\u8bd5\u8bb0\u5f55"

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "actionDes"

    const-string v3, "\u8bb0\u5f55QuickSDK\u63a5\u53e3\u88ab\u8c03\u7528\u8fc7\u7a0b\u4e2d\u4ea7\u751f\u7684\u53c2\u6570\uff0c\u53ca\u6bcd\u5305\u63a5\u5165\u95ee\u9898\u7684\u68c0\u6d4b\u7ed3\u679c\u3002"

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "actionName"

    const-string v3, "\u6ce8\u9500\u8d26\u53f7"

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "actionDes"

    const-string v3, "\u70b9\u51fb\u540e\u5c06\u6ce8\u9500\u5f53\u524d\u8d26\u53f7\uff0c\u53d1\u9001\u6ce8\u9500\u6210\u529f\u7684\u901a\u77e5\uff0c\u6e38\u620f\u5e94\u8df3\u8f6c\u5230\u767b\u5f55\u754c\u9762\uff0c\u91cd\u65b0\u8c03\u7528\u767b\u5f55\u63a5\u53e3\u3002"

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "actionName"

    const-string v3, "\u5207\u6362\u8d26\u53f7"

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "actionDes"

    const-string v3, "\u5f39\u51fa\u767b\u5f55\u754c\u6846\uff0c\u5207\u6362\u8d26\u53f7\u6210\u529f\u540e\uff0c\u53d1\u9001\u767b\u5f55\u6210\u529f\u7684\u901a\u77e5\uff0c\u6e38\u620f\u5e94\u8df3\u8f6c\u5230\u8fdb\u5165\u6e38\u620f\u7684\u754c\u9762\uff0c\u4f7f\u7528\u65b0\u8d26\u53f7\u91cd\u65b0\u8fdb\u5165\u6e38\u620f\u3002"

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "actionName"

    const-string v3, "\u9000\u51fa\u5207\u6362"

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "actionDes"

    const-string v3, "\u8bbe\u7f6e\u6e20\u9053\u662f\u5426\u6709\u9000\u51fa\u6846\uff0c\u5f53\u6e20\u9053\u6709\u9000\u51fa\u6846\u65f6\uff0c\u9000\u51fa\u663e\u793a\u6e20\u9053\u7684\u9000\u51fa\u6846\uff0c\u6ca1\u6709\u5219\u663e\u793a\u6e38\u620f\u7684\u9000\u51fa\u6846\u3002 "

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 35
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;>;"
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/a;->e:Landroid/widget/ListView;

    new-instance v2, Lcom/bantuxiaomi/apiadapter/channel/check/b;

    invoke-direct {v2, p1, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/b;-><init>(Landroid/content/Context;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 36
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/a;->e:Landroid/widget/ListView;

    new-instance v2, Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-direct {v2, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x12c

    const/4 v4, -0x2

    invoke-virtual {v2, v3, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/a;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 37
    return-void
.end method

.method private static a()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .prologue
    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 41
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;>;"
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 42
    .local v1, "map0":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v5, "actionName"

    const-string v6, "\u6d4b\u8bd5\u8bb0\u5f55"

    invoke-interface {v1, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    const-string v5, "actionDes"

    const-string v6, "\u8bb0\u5f55QuickSDK\u63a5\u53e3\u88ab\u8c03\u7528\u8fc7\u7a0b\u4e2d\u4ea7\u751f\u7684\u53c2\u6570\uff0c\u53ca\u6bcd\u5305\u63a5\u5165\u95ee\u9898\u7684\u68c0\u6d4b\u7ed3\u679c\u3002"

    invoke-interface {v1, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 46
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 47
    .local v2, "map1":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v5, "actionName"

    const-string v6, "\u6ce8\u9500\u8d26\u53f7"

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    const-string v5, "actionDes"

    const-string v6, "\u70b9\u51fb\u540e\u5c06\u6ce8\u9500\u5f53\u524d\u8d26\u53f7\uff0c\u53d1\u9001\u6ce8\u9500\u6210\u529f\u7684\u901a\u77e5\uff0c\u6e38\u620f\u5e94\u8df3\u8f6c\u5230\u767b\u5f55\u754c\u9762\uff0c\u91cd\u65b0\u8c03\u7528\u767b\u5f55\u63a5\u53e3\u3002"

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 51
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 52
    .local v3, "map2":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v5, "actionName"

    const-string v6, "\u5207\u6362\u8d26\u53f7"

    invoke-interface {v3, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    const-string v5, "actionDes"

    const-string v6, "\u5f39\u51fa\u767b\u5f55\u754c\u6846\uff0c\u5207\u6362\u8d26\u53f7\u6210\u529f\u540e\uff0c\u53d1\u9001\u767b\u5f55\u6210\u529f\u7684\u901a\u77e5\uff0c\u6e38\u620f\u5e94\u8df3\u8f6c\u5230\u8fdb\u5165\u6e38\u620f\u7684\u754c\u9762\uff0c\u4f7f\u7528\u65b0\u8d26\u53f7\u91cd\u65b0\u8fdb\u5165\u6e38\u620f\u3002"

    invoke-interface {v3, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 57
    .local v4, "map3":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v5, "actionName"

    const-string v6, "\u9000\u51fa\u5207\u6362"

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    const-string v5, "actionDes"

    const-string v6, "\u8bbe\u7f6e\u6e20\u9053\u662f\u5426\u6709\u9000\u51fa\u6846\uff0c\u5f53\u6e20\u9053\u6709\u9000\u51fa\u6846\u65f6\uff0c\u9000\u51fa\u663e\u793a\u6e20\u9053\u7684\u9000\u51fa\u6846\uff0c\u6ca1\u6709\u5219\u663e\u793a\u6e38\u620f\u7684\u9000\u51fa\u6846\u3002 "

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    return-object v0
.end method


# virtual methods
.method public final a(Landroid/widget/AdapterView$OnItemClickListener;)V
    .locals 2

    .prologue
    .line 74
    .local p1, "listener":Landroid/widget/AdapterView$OnItemClickListener;, "Landroid/widget/AdapterView$OnItemClickListener;"
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/a;->e:Landroid/widget/ListView;

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/a$1;

    invoke-direct {v1, p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/a$1;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/a;Landroid/widget/AdapterView$OnItemClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 81
    return-void
.end method
