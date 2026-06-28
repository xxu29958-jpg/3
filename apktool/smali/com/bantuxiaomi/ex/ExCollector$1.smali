.class final Lcom/bantuxiaomi/ex/ExCollector$1;
.super Ljava/lang/Object;
.source "ExCollector.java"

# interfaces
.implements Lcom/bantuxiaomi/notifier/h;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/ex/ExCollector;->b(Lcom/bantuxiaomi/entity/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 169
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .prologue
    .line 173
    const-string v0, "BaseLib ExC"

    const-string v1, "doExLogUpload...onSuccess"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    invoke-static {}, Lcom/bantuxiaomi/ex/ExCollector;->b()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/bantuxiaomi/ex/ExCollector;->a(I)V

    invoke-static {}, Lcom/bantuxiaomi/ex/ExCollector;->c()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-gt v0, v1, :cond_0

    .line 176
    invoke-static {}, Lcom/bantuxiaomi/ex/ExCollector;->c()Ljava/util/ArrayList;

    move-result-object v0

    invoke-static {}, Lcom/bantuxiaomi/ex/ExCollector;->b()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bantuxiaomi/entity/a;

    invoke-static {v0}, Lcom/bantuxiaomi/ex/ExCollector;->a(Lcom/bantuxiaomi/entity/a;)V

    .line 182
    :cond_0
    return-void
.end method

.method public final b()V
    .locals 2

    .prologue
    .line 186
    const-string v0, "BaseLib ExC"

    const-string v1, "doExLogUpload...onFailed"

    invoke-static {v0, v1}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    return-void
.end method
