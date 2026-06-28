.class final Lcom/bantuxiaomi/c/e$9;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/c/e;->j()V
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
    iput-object p1, p0, Lcom/bantuxiaomi/c/e$9;->a:Lcom/bantuxiaomi/c/e;

    .line 189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 192
    iget-object v0, p0, Lcom/bantuxiaomi/c/e$9;->a:Lcom/bantuxiaomi/c/e;

    invoke-static {v0}, Lcom/bantuxiaomi/c/e;->d(Lcom/bantuxiaomi/c/e;)V

    .line 193
    return-void
.end method
