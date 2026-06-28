.class final Lcom/bantuxiaomi/apiadapter/channel/check/z$4;
.super Ljava/lang/Object;
.source "ToolBar.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/z;->a(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/channel/check/z;

.field private final synthetic b:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/channel/check/z;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$4;->a:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$4;->b:Ljava/lang/String;

    .line 207
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .prologue
    .line 210
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$4;->a:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->e(Lcom/bantuxiaomi/apiadapter/channel/check/z;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z$4;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/x;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Toast;

    move-result-object v0

    .line 211
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 212
    return-void
.end method
