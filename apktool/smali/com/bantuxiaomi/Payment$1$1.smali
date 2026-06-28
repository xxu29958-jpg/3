.class Lcom/bantuxiaomi/Payment$1$1;
.super Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;
.source "Payment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/Payment$1;->onFailed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/Payment$1;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/Payment$1;Lcom/bantuxiaomi/apiadapter/channel/check/e;)V
    .locals 0
    .param p2, "$anonymous0"    # Lcom/bantuxiaomi/apiadapter/channel/check/e;

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/Payment$1$1;->a:Lcom/bantuxiaomi/Payment$1;

    .line 163
    invoke-direct {p0, p2}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/e;)V

    return-void
.end method


# virtual methods
.method public onDismiss()V
    .locals 0

    .prologue
    .line 168
    return-void
.end method
