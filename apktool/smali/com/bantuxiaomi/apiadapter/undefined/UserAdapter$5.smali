.class final Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$5;
.super Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;
.source "UserAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->showLoginAlertDialog(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

.field private final synthetic b:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;Lcom/bantuxiaomi/apiadapter/channel/check/e;Landroid/app/Activity;)V
    .locals 0
    .param p2, "$anonymous0"    # Lcom/bantuxiaomi/apiadapter/channel/check/e;

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$5;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    iput-object p3, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$5;->b:Landroid/app/Activity;

    .line 106
    invoke-direct {p0, p2}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/e;)V

    return-void
.end method


# virtual methods
.method public final onDismiss()V
    .locals 2

    .prologue
    .line 111
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$5;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$5;->b:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->showLoginDialog(Landroid/app/Activity;)V

    .line 112
    return-void
.end method
