.class final Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3$1;
.super Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;
.source "PayDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3;Lcom/bantuxiaomi/apiadapter/channel/check/e;)V
    .locals 0
    .param p2, "$anonymous0"    # Lcom/bantuxiaomi/apiadapter/channel/check/e;

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3;

    .line 125
    invoke-direct {p0, p2}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/e;)V

    return-void
.end method


# virtual methods
.method public final onDismiss()V
    .locals 1

    .prologue
    .line 129
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3;

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3;->a(Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3;)Lcom/bantuxiaomi/apiadapter/channel/check/t$a;

    move-result-object v0

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->b(Lcom/bantuxiaomi/apiadapter/channel/check/t$a;)Lcom/bantuxiaomi/apiadapter/channel/check/t;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/t;->show()V

    .line 130
    return-void
.end method
