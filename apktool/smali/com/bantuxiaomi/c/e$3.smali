.class final Lcom/bantuxiaomi/c/e$3;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/c/e;->f()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/c/e;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/c/e;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/c/e$3;->a:Lcom/bantuxiaomi/c/e;

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .prologue
    .line 97
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/c/e$3;->a:Lcom/bantuxiaomi/c/e;

    invoke-static {v1}, Lcom/bantuxiaomi/c/e;->b(Lcom/bantuxiaomi/c/e;)Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/User;->doLogin(Landroid/app/Activity;)V

    .line 98
    return-void
.end method
