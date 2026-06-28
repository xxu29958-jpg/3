.class final Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3;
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
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/t$a;

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3;)Lcom/bantuxiaomi/apiadapter/channel/check/t$a;
    .locals 1

    .prologue
    .line 121
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/t$a;

    return-object v0
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "arg0"    # Landroid/view/View;

    .prologue
    .line 125
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3$1;

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/s;

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/t$a;

    invoke-static {v2}, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->d(Lcom/bantuxiaomi/apiadapter/channel/check/t$a;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/s;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, p0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3$1;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3;Lcom/bantuxiaomi/apiadapter/channel/check/e;)V

    .line 132
    .local v0, "loginAlertDialog":Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/t$a;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->b(Lcom/bantuxiaomi/apiadapter/channel/check/t$a;)Lcom/bantuxiaomi/apiadapter/channel/check/t;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/t;->dismiss()V

    .line 133
    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->show()V

    .line 134
    return-void
.end method
