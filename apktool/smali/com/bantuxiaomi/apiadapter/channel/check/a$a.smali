.class final Lcom/bantuxiaomi/apiadapter/channel/check/a$a;
.super Landroid/widget/ListView;
.source "ActionBoxDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/channel/check/a;

.field private b:Lcom/bantuxiaomi/apiadapter/channel/check/j;


# direct methods
.method public constructor <init>(Lcom/bantuxiaomi/apiadapter/channel/check/a;Landroid/content/Context;)V
    .locals 2
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    .line 65
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/a$a;->a:Lcom/bantuxiaomi/apiadapter/channel/check/a;

    .line 66
    invoke-direct {p0, p2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 67
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-direct {v0, p2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/a$a;->b:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    .line 68
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const v1, -0x333334

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/a$a;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 69
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/a$a;->b:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(F)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/a$a;->setDividerHeight(I)V

    .line 70
    return-void
.end method
