.class public final Lcom/bantuxiaomi/apiadapter/channel/check/x;
.super Ljava/lang/Object;
.source "QuickToast.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Toast;
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 15
    new-instance v1, Landroid/widget/Toast;

    invoke-direct {v1, p0}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    .line 16
    .local v1, "toast":Landroid/widget/Toast;
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/y;

    invoke-direct {v0, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/y;-><init>(Landroid/content/Context;)V

    .line 17
    .local v0, "textView":Lcom/bantuxiaomi/apiadapter/channel/check/y;
    const/16 v2, 0x11

    invoke-virtual {v1, v2, v3, v3}, Landroid/widget/Toast;->setGravity(III)V

    .line 18
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/Toast;->setDuration(I)V

    .line 19
    invoke-virtual {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/y;->setText(Ljava/lang/CharSequence;)V

    .line 20
    invoke-virtual {v1, v0}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    .line 21
    return-object v1
.end method
