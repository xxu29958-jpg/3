.class final Lcom/bantuxiaomi/notifier/c$1;
.super Ljava/lang/Object;
.source "BaseLoginNotifier.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/notifier/c;->a(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/notifier/c;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/notifier/c;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/notifier/c$1;->a:Lcom/bantuxiaomi/notifier/c;

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .prologue
    .line 81
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/utility/AppConfig;->getChannelType()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 83
    .local v0, "channelType":Ljava/lang/String;
    if-eqz v0, :cond_0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 95
    :cond_0
    :goto_0
    return-void

    .line 87
    :cond_1
    sget-object v1, Lcom/bantuxiaomi/a/a;->m:Ljava/lang/String;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/bantuxiaomi/a/a;->m:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0
.end method
