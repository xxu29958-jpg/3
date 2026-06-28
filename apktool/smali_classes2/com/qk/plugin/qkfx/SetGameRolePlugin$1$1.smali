.class Lcom/qk/plugin/qkfx/SetGameRolePlugin$1$1;
.super Ljava/lang/Object;
.source "SetGameRolePlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;


# direct methods
.method constructor <init>(Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin$1$1;->this$1:Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 68
    iget-object v0, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin$1$1;->this$1:Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;

    invoke-static {v0}, Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;->access$0(Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;)Lcom/qk/plugin/qkfx/SetGameRolePlugin;

    move-result-object v0

    new-instance v1, Lcom/qk/plugin/qkfx/AlertDialog;

    iget-object v2, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin$1$1;->this$1:Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;

    invoke-static {v2}, Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;->access$0(Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;)Lcom/qk/plugin/qkfx/SetGameRolePlugin;

    move-result-object v2

    invoke-static {v2}, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->access$3(Lcom/qk/plugin/qkfx/SetGameRolePlugin;)Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/qk/plugin/qkfx/AlertDialog;-><init>(Landroid/app/Activity;)V

    invoke-static {v0, v1}, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->access$4(Lcom/qk/plugin/qkfx/SetGameRolePlugin;Lcom/qk/plugin/qkfx/AlertDialog;)V

    .line 69
    iget-object v0, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin$1$1;->this$1:Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;

    invoke-static {v0}, Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;->access$0(Lcom/qk/plugin/qkfx/SetGameRolePlugin$1;)Lcom/qk/plugin/qkfx/SetGameRolePlugin;

    move-result-object v0

    invoke-static {v0}, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->access$5(Lcom/qk/plugin/qkfx/SetGameRolePlugin;)Lcom/qk/plugin/qkfx/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qk/plugin/qkfx/AlertDialog;->show()V

    .line 70
    return-void
.end method
