.class final Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$2;
.super Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;
.source "PayAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->showPayAlertDialog(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;Lcom/bantuxiaomi/apiadapter/channel/check/e;)V
    .locals 0
    .param p2, "$anonymous0"    # Lcom/bantuxiaomi/apiadapter/channel/check/e;

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$2;->a:Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;

    .line 70
    invoke-direct {p0, p2}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/e;)V

    return-void
.end method


# virtual methods
.method public final onDismiss()V
    .locals 1

    .prologue
    .line 74
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$2;->a:Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->showPayDialog()V

    .line 75
    return-void
.end method
