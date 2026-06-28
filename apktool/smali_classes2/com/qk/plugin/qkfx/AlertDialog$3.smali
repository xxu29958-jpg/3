.class Lcom/qk/plugin/qkfx/AlertDialog$3;
.super Ljava/lang/Object;
.source "AlertDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qk/plugin/qkfx/AlertDialog;-><init>(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/qk/plugin/qkfx/AlertDialog;


# direct methods
.method constructor <init>(Lcom/qk/plugin/qkfx/AlertDialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/qk/plugin/qkfx/AlertDialog$3;->this$0:Lcom/qk/plugin/qkfx/AlertDialog;

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "arg0"    # Landroid/view/View;

    .prologue
    .line 62
    iget-object v0, p0, Lcom/qk/plugin/qkfx/AlertDialog$3;->this$0:Lcom/qk/plugin/qkfx/AlertDialog;

    invoke-virtual {v0}, Lcom/qk/plugin/qkfx/AlertDialog;->dismiss()V

    .line 63
    iget-object v0, p0, Lcom/qk/plugin/qkfx/AlertDialog$3;->this$0:Lcom/qk/plugin/qkfx/AlertDialog;

    invoke-static {v0}, Lcom/qk/plugin/qkfx/AlertDialog;->access$0(Lcom/qk/plugin/qkfx/AlertDialog;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 64
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 65
    return-void
.end method
