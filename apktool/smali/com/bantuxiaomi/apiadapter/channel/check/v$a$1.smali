.class final Lcom/bantuxiaomi/apiadapter/channel/check/v$a$1;
.super Ljava/lang/Object;
.source "PrivaceDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->a()Lcom/bantuxiaomi/apiadapter/channel/check/v;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/channel/check/v$a;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/channel/check/v$a;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/v$a;

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4
    .param p1, "arg0"    # Landroid/view/View;

    .prologue
    const/4 v3, 0x0

    .line 86
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/v$a;

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->a(Lcom/bantuxiaomi/apiadapter/channel/check/v$a;)Lcom/bantuxiaomi/apiadapter/channel/check/w;

    move-result-object v0

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const-string v1, "\u8fd4\u56de"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 88
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/v$a;

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->a(Lcom/bantuxiaomi/apiadapter/channel/check/v$a;)Lcom/bantuxiaomi/apiadapter/channel/check/w;

    move-result-object v0

    iget-object v1, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    const-string v2, "\u7528\u6237\u534f\u8bae\u548c\u9690\u79c1\u653f\u7b56"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setVisibility(I)V

    iget-object v1, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->e:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v1, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->c:Landroid/widget/ScrollView;

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setVisibility(I)V

    iget-object v1, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setVisibility(I)V

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    const-string v1, "\u540c\u610f"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 92
    :goto_0
    return-void

    .line 90
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/v$a;

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->b(Lcom/bantuxiaomi/apiadapter/channel/check/v$a;)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/v$a;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->c(Lcom/bantuxiaomi/apiadapter/channel/check/v$a;)Lcom/bantuxiaomi/apiadapter/channel/check/v;

    move-result-object v1

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    goto :goto_0
.end method
