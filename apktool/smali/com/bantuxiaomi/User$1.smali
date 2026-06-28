.class Lcom/bantuxiaomi/User$1;
.super Ljava/lang/Object;
.source "User.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/User;->doLogin(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/User;

.field private final synthetic b:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/User;Landroid/app/Activity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/User$1;->a:Lcom/bantuxiaomi/User;

    iput-object p2, p0, Lcom/bantuxiaomi/User$1;->b:Landroid/app/Activity;

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 104
    iget-object v0, p0, Lcom/bantuxiaomi/User$1;->b:Landroid/app/Activity;

    .line 105
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/utility/AppConfig;->getColseServerMsg()Ljava/lang/String;

    move-result-object v1

    .line 106
    const/4 v2, 0x1

    .line 104
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 106
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 107
    return-void
.end method
