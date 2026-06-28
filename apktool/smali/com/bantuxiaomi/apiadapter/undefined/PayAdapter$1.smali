.class final Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$1;
.super Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;
.source "PayAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->pay(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;

.field private final synthetic b:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;Lcom/bantuxiaomi/apiadapter/channel/check/e;Landroid/app/Activity;)V
    .locals 0
    .param p2, "$anonymous0"    # Lcom/bantuxiaomi/apiadapter/channel/check/e;

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$1;->a:Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;

    iput-object p3, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$1;->b:Landroid/app/Activity;

    .line 52
    invoke-direct {p0, p2}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/e;)V

    return-void
.end method


# virtual methods
.method public final onDismiss()V
    .locals 2

    .prologue
    .line 56
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$1;->a:Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter$1;->b:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/undefined/PayAdapter;->showPayAlertDialog(Landroid/app/Activity;)V

    .line 57
    return-void
.end method
