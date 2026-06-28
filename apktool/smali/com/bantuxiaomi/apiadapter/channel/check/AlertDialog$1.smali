.class final Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog$1;
.super Ljava/lang/Object;
.source "AlertDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "arg0"    # Landroid/view/View;

    .prologue
    .line 25
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->onDismiss()V

    .line 26
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->dismiss()V

    .line 27
    return-void
.end method
