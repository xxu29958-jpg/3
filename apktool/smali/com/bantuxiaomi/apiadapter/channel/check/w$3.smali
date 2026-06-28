.class final Lcom/bantuxiaomi/apiadapter/channel/check/w$3;
.super Landroid/text/style/ClickableSpan;
.source "PrivaceDialogLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/w;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/channel/check/w;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/channel/check/w;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/w;

    .line 181
    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4
    .param p1, "view"    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .prologue
    const/16 v3, 0x8

    .line 185
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    const-string v1, "PrivaceUrl"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 186
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/w;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v1

    const-string v2, "PrivaceUrl"

    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 191
    :goto_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/w;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 192
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/w;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->c:Landroid/widget/ScrollView;

    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 193
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/w;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    const-string v1, "\u9690\u79c1\u653f\u7b56"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 194
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/w;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 195
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/w;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    const-string v1, "\u8fd4\u56de"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 196
    return-void

    .line 189
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/w;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    const-string v1, "file:///android_asset/qk_privacy.html"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_0
.end method
