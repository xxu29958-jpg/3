.class final Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3;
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
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3;)Lcom/bantuxiaomi/apiadapter/channel/check/q$a;
    .locals 1

    .prologue
    .line 100
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    return-object v0
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "arg0"    # Landroid/view/View;

    .prologue
    .line 104
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3$1;

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/p;

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    invoke-static {v2}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->a(Lcom/bantuxiaomi/apiadapter/channel/check/q$a;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/p;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, p0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3$1;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3;Lcom/bantuxiaomi/apiadapter/channel/check/e;)V

    .line 111
    .local v0, "loginAlertDialog":Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3;->a:Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->d(Lcom/bantuxiaomi/apiadapter/channel/check/q$a;)Lcom/bantuxiaomi/apiadapter/channel/check/q;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/q;->dismiss()V

    .line 112
    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->show()V

    .line 113
    return-void
.end method
