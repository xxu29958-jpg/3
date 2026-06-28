.class final Lcom/bantuxiaomi/notifier/c$2$2;
.super Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;
.source "BaseLoginNotifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/notifier/c$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/notifier/c$2;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/notifier/c$2;Lcom/bantuxiaomi/apiadapter/channel/check/e;)V
    .locals 0
    .param p2, "$anonymous0"    # Lcom/bantuxiaomi/apiadapter/channel/check/e;

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/notifier/c$2$2;->a:Lcom/bantuxiaomi/notifier/c$2;

    .line 154
    invoke-direct {p0, p2}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/e;)V

    return-void
.end method


# virtual methods
.method public final onDismiss()V
    .locals 0

    .prologue
    .line 159
    return-void
.end method
