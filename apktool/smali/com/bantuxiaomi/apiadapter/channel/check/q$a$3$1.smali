.class final Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3$1;
.super Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;
.source "LoginDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3;Lcom/bantuxiaomi/apiadapter/channel/check/e;)V
    .locals 0
    .param p2, "$anonymous0"    # Lcom/bantuxiaomi/apiadapter/channel/check/e;

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3;

    .line 104
    invoke-direct {p0, p2}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/e;)V

    return-void
.end method


# virtual methods
.method public final onDismiss()V
    .locals 1

    .prologue
    .line 108
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3;

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3;->a(Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3;)Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    move-result-object v0

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->d(Lcom/bantuxiaomi/apiadapter/channel/check/q$a;)Lcom/bantuxiaomi/apiadapter/channel/check/q;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/q;->show()V

    .line 109
    return-void
.end method
