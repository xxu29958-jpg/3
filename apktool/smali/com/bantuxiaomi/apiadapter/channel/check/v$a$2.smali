.class final Lcom/bantuxiaomi/apiadapter/channel/check/v$a$2;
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
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a$2;->a:Lcom/bantuxiaomi/apiadapter/channel/check/v$a;

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "arg0"    # Landroid/view/View;

    .prologue
    .line 98
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a$2;->a:Lcom/bantuxiaomi/apiadapter/channel/check/v$a;

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->d(Lcom/bantuxiaomi/apiadapter/channel/check/v$a;)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a$2;->a:Lcom/bantuxiaomi/apiadapter/channel/check/v$a;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->c(Lcom/bantuxiaomi/apiadapter/channel/check/v$a;)Lcom/bantuxiaomi/apiadapter/channel/check/v;

    move-result-object v1

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 99
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a$2;->a:Lcom/bantuxiaomi/apiadapter/channel/check/v$a;

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->c(Lcom/bantuxiaomi/apiadapter/channel/check/v$a;)Lcom/bantuxiaomi/apiadapter/channel/check/v;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/v;->dismiss()V

    .line 100
    return-void
.end method
