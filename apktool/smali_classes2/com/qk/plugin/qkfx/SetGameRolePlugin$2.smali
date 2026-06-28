.class Lcom/qk/plugin/qkfx/SetGameRolePlugin$2;
.super Ljava/lang/Object;
.source "SetGameRolePlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qk/plugin/qkfx/SetGameRolePlugin;->callPlugin([Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/qk/plugin/qkfx/SetGameRolePlugin;


# direct methods
.method constructor <init>(Lcom/qk/plugin/qkfx/SetGameRolePlugin;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin$2;->this$0:Lcom/qk/plugin/qkfx/SetGameRolePlugin;

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 113
    iget-object v0, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin$2;->this$0:Lcom/qk/plugin/qkfx/SetGameRolePlugin;

    new-instance v1, Lcom/qk/plugin/qkfx/AlertDialog;

    iget-object v2, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin$2;->this$0:Lcom/qk/plugin/qkfx/SetGameRolePlugin;

    invoke-static {v2}, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->access$3(Lcom/qk/plugin/qkfx/SetGameRolePlugin;)Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/qk/plugin/qkfx/AlertDialog;-><init>(Landroid/app/Activity;)V

    invoke-static {v0, v1}, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->access$4(Lcom/qk/plugin/qkfx/SetGameRolePlugin;Lcom/qk/plugin/qkfx/AlertDialog;)V

    .line 114
    iget-object v0, p0, Lcom/qk/plugin/qkfx/SetGameRolePlugin$2;->this$0:Lcom/qk/plugin/qkfx/SetGameRolePlugin;

    invoke-static {v0}, Lcom/qk/plugin/qkfx/SetGameRolePlugin;->access$5(Lcom/qk/plugin/qkfx/SetGameRolePlugin;)Lcom/qk/plugin/qkfx/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qk/plugin/qkfx/AlertDialog;->show()V

    .line 115
    return-void
.end method
