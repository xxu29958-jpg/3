.class final Lcom/bantuxiaomi/apiadapter/channel/check/z$3;
.super Ljava/lang/Object;
.source "ToolBar.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/z;->e()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/widget/AdapterView$OnItemClickListener;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/channel/check/z;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/channel/check/z;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2
    .param p2, "arg1"    # Landroid/view/View;
    .param p3, "which"    # I
    .param p4, "arg3"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .line 134
    .local p1, "arg0":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    packed-switch p3, :pswitch_data_0

    .line 156
    :goto_0
    return-void

    .line 136
    :pswitch_0
    const-string v0, "quicksdk ToolBar"

    const-string v1, "\u663e\u793a\u6d4b\u8bd5\u8bb0\u5f55"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/g$a;->a()Lcom/bantuxiaomi/apiadapter/channel/check/g;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->e(Lcom/bantuxiaomi/apiadapter/channel/check/z;)Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a(Landroid/app/Activity;)V

    goto :goto_0

    .line 140
    :pswitch_1
    const-string v0, "quicksdk ToolBar"

    const-string v1, "\u53d1\u9001\u4e86\u6ce8\u9500\u8d26\u53f7\u7684\u901a\u77e5"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->getInstance()Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->e(Lcom/bantuxiaomi/apiadapter/channel/check/z;)Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->logout(Landroid/app/Activity;)V

    goto :goto_0

    .line 144
    :pswitch_2
    const-string v0, "quicksdk ToolBar"

    const-string v1, "\u91cd\u65b0\u8c03\u7528\u4e86\u767b\u5f55"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->getInstance()Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->e(Lcom/bantuxiaomi/apiadapter/channel/check/z;)Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->switchAccount(Landroid/app/Activity;)V

    goto :goto_0

    .line 148
    :pswitch_3
    const-string v0, "quicksdk ToolBar"

    const-string v1, "\u9000\u51fa\u5bf9\u8bdd\u6846\u5207\u6362"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->isShowExitDialog()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 150
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    const-string v1, "\u8bbe\u7f6e\u4e3a\u6e20\u9053\u6ca1\u6709\u9000\u51fa\u6846"

    invoke-static {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->a(Lcom/bantuxiaomi/apiadapter/channel/check/z;Ljava/lang/String;)V

    .line 151
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter;->setChannelHasExitDialog(Z)V

    goto :goto_0

    .line 153
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    const-string v1, "\u8bbe\u7f6e\u4e3a\u6e20\u9053\u6709\u9000\u51fa\u6846"

    invoke-static {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->a(Lcom/bantuxiaomi/apiadapter/channel/check/z;Ljava/lang/String;)V

    .line 154
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/undefined/SdkAdapter;->setChannelHasExitDialog(Z)V

    goto :goto_0

    .line 134
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method
