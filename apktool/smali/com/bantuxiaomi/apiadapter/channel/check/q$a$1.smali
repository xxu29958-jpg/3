.class final Lcom/bantuxiaomi/apiadapter/channel/check/q$a$1;
.super Ljava/lang/Object;
.source "LoginDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->a()Lcom/bantuxiaomi/apiadapter/channel/check/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/channel/check/q$a;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/channel/check/q$a;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "arg0"    # Landroid/view/View;

    .prologue
    .line 87
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/j;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->a(Lcom/bantuxiaomi/apiadapter/channel/check/q$a;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->b(Lcom/bantuxiaomi/apiadapter/channel/check/q$a;)Lcom/bantuxiaomi/apiadapter/channel/check/r;

    move-result-object v1

    iget-object v1, v1, Lcom/bantuxiaomi/apiadapter/channel/check/r;->e:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(Ljava/lang/String;)V

    .line 88
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->c(Lcom/bantuxiaomi/apiadapter/channel/check/q$a;)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->d(Lcom/bantuxiaomi/apiadapter/channel/check/q$a;)Lcom/bantuxiaomi/apiadapter/channel/check/q;

    move-result-object v1

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 89
    return-void
.end method
