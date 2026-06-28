.class final Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6$1;
.super Ljava/lang/Object;
.source "UserAdapter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;

.field private final synthetic b:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;Landroid/app/Activity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6$1;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;

    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6$1;->b:Landroid/app/Activity;

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .prologue
    .line 131
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6$1;->b:Landroid/app/Activity;

    const-string v1, "\u8d26\u53f7\u4e0d\u80fd\u4e3a\u7a7a\uff0c\u8bf7\u8f93\u5165"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 132
    return-void
.end method
