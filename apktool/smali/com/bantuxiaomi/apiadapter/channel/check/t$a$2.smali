.class final Lcom/bantuxiaomi/apiadapter/channel/check/t$a$2;
.super Ljava/lang/Object;
.source "PayDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->a()Lcom/bantuxiaomi/apiadapter/channel/check/t;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/channel/check/t$a;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/channel/check/t$a;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a$2;->a:Lcom/bantuxiaomi/apiadapter/channel/check/t$a;

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "arg0"    # Landroid/view/View;

    .prologue
    .line 116
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a$2;->a:Lcom/bantuxiaomi/apiadapter/channel/check/t$a;

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->c(Lcom/bantuxiaomi/apiadapter/channel/check/t$a;)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a$2;->a:Lcom/bantuxiaomi/apiadapter/channel/check/t$a;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->b(Lcom/bantuxiaomi/apiadapter/channel/check/t$a;)Lcom/bantuxiaomi/apiadapter/channel/check/t;

    move-result-object v1

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 117
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a$2;->a:Lcom/bantuxiaomi/apiadapter/channel/check/t$a;

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->b(Lcom/bantuxiaomi/apiadapter/channel/check/t$a;)Lcom/bantuxiaomi/apiadapter/channel/check/t;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/t;->dismiss()V

    .line 118
    return-void
.end method
