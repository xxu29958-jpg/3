.class Lcom/bantuxiaomi/Sdk$1;
.super Ljava/lang/Object;
.source "Sdk.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/Sdk;->showPrivace(Landroid/app/Activity;Lcom/bantuxiaomi/BaseCallBack;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/Sdk;

.field private final synthetic b:Landroid/app/Activity;

.field private final synthetic c:Lcom/bantuxiaomi/BaseCallBack;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/Sdk;Landroid/app/Activity;Lcom/bantuxiaomi/BaseCallBack;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/Sdk$1;->a:Lcom/bantuxiaomi/Sdk;

    iput-object p2, p0, Lcom/bantuxiaomi/Sdk$1;->b:Landroid/app/Activity;

    iput-object p3, p0, Lcom/bantuxiaomi/Sdk$1;->c:Lcom/bantuxiaomi/BaseCallBack;

    .line 395
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 399
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 400
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk$1;->b:Landroid/app/Activity;

    const-string v1, "showPrivace"

    const-string v2, "1"

    invoke-static {v0, v1, v2}, Lcom/bantuxiaomi/utility/k;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 401
    iget-object v0, p0, Lcom/bantuxiaomi/Sdk$1;->c:Lcom/bantuxiaomi/BaseCallBack;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, ""

    aput-object v3, v1, v2

    invoke-interface {v0, v1}, Lcom/bantuxiaomi/BaseCallBack;->onSuccess([Ljava/lang/Object;)V

    .line 402
    return-void
.end method
