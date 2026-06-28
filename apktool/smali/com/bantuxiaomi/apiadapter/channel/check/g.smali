.class public final Lcom/bantuxiaomi/apiadapter/channel/check/g;
.super Ljava/lang/Object;
.source "CheckManager.java"

# interfaces
.implements Lcom/bantuxiaomi/apiadapter/channel/check/h;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bantuxiaomi/apiadapter/channel/check/g$a;
    }
.end annotation


# instance fields
.field private a:Lcom/bantuxiaomi/apiadapter/channel/check/k;

.field private b:Lcom/bantuxiaomi/apiadapter/channel/check/f;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    return-void
.end method

.method private a(Landroid/view/View;I)V
    .locals 4
    .param p1, "view"    # Landroid/view/View;
    .param p2, "size"    # I

    .prologue
    .line 152
    instance-of v3, p1, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    move-object v2, p1

    .line 153
    check-cast v2, Landroid/view/ViewGroup;

    .line 154
    .local v2, "parent":Landroid/view/ViewGroup;
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 155
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v0, :cond_1

    .line 162
    .end local v0    # "count":I
    .end local v1    # "i":I
    .end local v2    # "parent":Landroid/view/ViewGroup;
    .end local p1    # "view":Landroid/view/View;
    :cond_0
    :goto_1
    return-void

    .line 156
    .restart local v0    # "count":I
    .restart local v1    # "i":I
    .restart local v2    # "parent":Landroid/view/ViewGroup;
    .restart local p1    # "view":Landroid/view/View;
    :cond_1
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-direct {p0, v3, p2}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a(Landroid/view/View;I)V

    .line 155
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 158
    .end local v0    # "count":I
    .end local v1    # "i":I
    .end local v2    # "parent":Landroid/view/ViewGroup;
    :cond_2
    instance-of v3, p1, Landroid/widget/TextView;

    if-eqz v3, :cond_0

    .line 159
    check-cast p1, Landroid/widget/TextView;

    .line 160
    .end local p1    # "view":Landroid/view/View;
    int-to-float v3, p2

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    goto :goto_1
.end method

.method public static o()Lcom/bantuxiaomi/apiadapter/channel/check/g;
    .locals 1

    .prologue
    .line 190
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/g$a;->a()Lcom/bantuxiaomi/apiadapter/channel/check/g;

    move-result-object v0

    return-object v0
.end method

.method private p()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 128
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a:Lcom/bantuxiaomi/apiadapter/channel/check/k;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/k;->g()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private q()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 132
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a:Lcom/bantuxiaomi/apiadapter/channel/check/k;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/k;->h()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private r()Ljava/lang/String;
    .locals 10

    .prologue
    .line 165
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 166
    .local v7, "sb":Ljava/lang/StringBuilder;
    iget-object v8, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a:Lcom/bantuxiaomi/apiadapter/channel/check/k;

    invoke-virtual {v8}, Lcom/bantuxiaomi/apiadapter/channel/check/k;->e()Ljava/util/List;

    move-result-object v1

    .line 167
    .local v1, "list1":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v8

    invoke-virtual {v8}, Lcom/bantuxiaomi/utility/AppConfig;->getProductCode()Ljava/lang/String;

    move-result-object v5

    .line 168
    .local v5, "productCode":Ljava/lang/String;
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v8

    invoke-virtual {v8}, Lcom/bantuxiaomi/utility/AppConfig;->getProductKey()Ljava/lang/String;

    move-result-object v6

    .line 169
    .local v6, "productKey":Ljava/lang/String;
    const-string v8, "----\r\nproductCode: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\r\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    const-string v8, "----\r\nproductKey: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\r\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    if-lt v0, v8, :cond_0

    .line 174
    iget-object v8, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a:Lcom/bantuxiaomi/apiadapter/channel/check/k;

    invoke-virtual {v8}, Lcom/bantuxiaomi/apiadapter/channel/check/k;->f()Ljava/util/List;

    move-result-object v2

    .line 175
    .local v2, "list2":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v0, 0x0

    :goto_1
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    if-lt v0, v8, :cond_1

    .line 178
    iget-object v8, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a:Lcom/bantuxiaomi/apiadapter/channel/check/k;

    invoke-virtual {v8}, Lcom/bantuxiaomi/apiadapter/channel/check/k;->g()Ljava/util/List;

    move-result-object v3

    .line 179
    .local v3, "list3":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v0, 0x0

    :goto_2
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v8

    if-lt v0, v8, :cond_2

    .line 182
    iget-object v8, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a:Lcom/bantuxiaomi/apiadapter/channel/check/k;

    invoke-virtual {v8}, Lcom/bantuxiaomi/apiadapter/channel/check/k;->h()Ljava/util/List;

    move-result-object v4

    .line 183
    .local v4, "list4":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v0, 0x0

    :goto_3
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v8

    if-lt v0, v8, :cond_3

    .line 186
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    return-object v8

    .line 172
    .end local v2    # "list2":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v3    # "list3":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v4    # "list4":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_0
    const-string v8, "----\r\n"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\r\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 176
    .restart local v2    # "list2":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_1
    const-string v8, "----\r\n"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\r\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 175
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 180
    .restart local v3    # "list3":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_2
    const-string v8, "----\r\n"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\r\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 179
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 184
    .restart local v4    # "list4":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_3
    const-string v8, "----\r\n"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\r\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 183
    add-int/lit8 v0, v0, 0x1

    goto :goto_3
.end method


# virtual methods
.method public final a()V
    .locals 1

    .prologue
    .line 52
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->b:Lcom/bantuxiaomi/apiadapter/channel/check/f;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/f;->a()V

    .line 53
    return-void
.end method

.method public final a(Landroid/app/Activity;)V
    .locals 5
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 137
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->r()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "\u786e\u5b9a"

    new-instance v4, Lcom/bantuxiaomi/apiadapter/channel/check/g$1;

    invoke-direct {v4, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/g$1;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/g;)V

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 142
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 143
    .local v0, "logDialog":Landroid/app/AlertDialog;
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    .line 144
    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 145
    .local v1, "view":Landroid/view/View;
    const/16 v2, 0xc

    invoke-direct {p0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a(Landroid/view/View;I)V

    .line 146
    invoke-direct {p0}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->r()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 147
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 149
    return-void
.end method

.method public final a(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 32
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a:Lcom/bantuxiaomi/apiadapter/channel/check/k;

    if-nez v0, :cond_0

    .line 33
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/f;

    invoke-direct {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/f;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->b:Lcom/bantuxiaomi/apiadapter/channel/check/f;

    .line 34
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/k;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->b:Lcom/bantuxiaomi/apiadapter/channel/check/f;

    invoke-direct {v0, p1, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/k;-><init>(Landroid/content/Context;Lcom/bantuxiaomi/apiadapter/channel/check/f;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a:Lcom/bantuxiaomi/apiadapter/channel/check/k;

    .line 36
    :cond_0
    return-void
.end method

.method public final a(Lcom/bantuxiaomi/entity/GameRoleInfo;Z)V
    .locals 1
    .param p1, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;
    .param p2, "createRole"    # Z

    .prologue
    .line 104
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->b:Lcom/bantuxiaomi/apiadapter/channel/check/f;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/f;->i()V

    .line 105
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a:Lcom/bantuxiaomi/apiadapter/channel/check/k;

    invoke-virtual {v0, p1, p2}, Lcom/bantuxiaomi/apiadapter/channel/check/k;->a(Lcom/bantuxiaomi/entity/GameRoleInfo;Z)V

    .line 106
    return-void
.end method

.method public final a(Ljava/lang/String;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V
    .locals 1
    .param p1, "orderID"    # Ljava/lang/String;
    .param p2, "orderInfo"    # Lcom/bantuxiaomi/entity/OrderInfo;
    .param p3, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;

    .prologue
    .line 88
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->b:Lcom/bantuxiaomi/apiadapter/channel/check/f;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/f;->k()V

    .line 89
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a:Lcom/bantuxiaomi/apiadapter/channel/check/k;

    invoke-virtual {v0, p1, p2, p3}, Lcom/bantuxiaomi/apiadapter/channel/check/k;->a(Ljava/lang/String;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V

    .line 90
    return-void
.end method

.method public final b()V
    .locals 1

    .prologue
    .line 57
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->b:Lcom/bantuxiaomi/apiadapter/channel/check/f;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/f;->b()V

    .line 58
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a:Lcom/bantuxiaomi/apiadapter/channel/check/k;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/k;->b()V

    .line 59
    return-void
.end method

.method public final c()V
    .locals 1

    .prologue
    .line 68
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->b:Lcom/bantuxiaomi/apiadapter/channel/check/f;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/f;->c()V

    .line 69
    return-void
.end method

.method public final d()V
    .locals 1

    .prologue
    .line 116
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->b:Lcom/bantuxiaomi/apiadapter/channel/check/f;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/f;->d()V

    .line 117
    return-void
.end method

.method public final e()V
    .locals 1

    .prologue
    .line 63
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->b:Lcom/bantuxiaomi/apiadapter/channel/check/f;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/f;->e()V

    .line 64
    return-void
.end method

.method public final f()V
    .locals 1

    .prologue
    .line 73
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->b:Lcom/bantuxiaomi/apiadapter/channel/check/f;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/f;->f()V

    .line 74
    return-void
.end method

.method public final g()V
    .locals 2

    .prologue
    .line 42
    :try_start_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->b:Lcom/bantuxiaomi/apiadapter/channel/check/f;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/f;->g()V

    .line 43
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a:Lcom/bantuxiaomi/apiadapter/channel/check/k;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/k;->c()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 48
    :goto_0
    return-void

    .line 45
    :catch_0
    move-exception v0

    const-string v0, "quicksdk"

    const-string v1, "\u53d1\u73b0\u63a5\u5165\u95ee\u9898\uff1a\u672a\u7ee7\u627fQuickSdkApplication"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public final h()V
    .locals 1

    .prologue
    .line 78
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->b:Lcom/bantuxiaomi/apiadapter/channel/check/f;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/f;->h()V

    .line 79
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a:Lcom/bantuxiaomi/apiadapter/channel/check/k;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/k;->a()V

    .line 80
    return-void
.end method

.method public final i()V
    .locals 1

    .prologue
    .line 100
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->b:Lcom/bantuxiaomi/apiadapter/channel/check/f;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/f;->i()V

    .line 101
    return-void
.end method

.method public final j()V
    .locals 1

    .prologue
    .line 94
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->b:Lcom/bantuxiaomi/apiadapter/channel/check/f;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/f;->j()V

    .line 95
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a:Lcom/bantuxiaomi/apiadapter/channel/check/k;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/k;->d()V

    .line 96
    return-void
.end method

.method public final k()V
    .locals 1

    .prologue
    .line 84
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->b:Lcom/bantuxiaomi/apiadapter/channel/check/f;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/f;->k()V

    .line 85
    return-void
.end method

.method public final l()V
    .locals 1

    .prologue
    .line 111
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->b:Lcom/bantuxiaomi/apiadapter/channel/check/f;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/f;->l()V

    .line 112
    return-void
.end method

.method public final m()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 120
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a:Lcom/bantuxiaomi/apiadapter/channel/check/k;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/k;->e()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final n()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 124
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a:Lcom/bantuxiaomi/apiadapter/channel/check/k;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/k;->f()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
