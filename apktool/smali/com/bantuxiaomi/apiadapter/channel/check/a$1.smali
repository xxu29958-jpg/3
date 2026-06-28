.class final Lcom/bantuxiaomi/apiadapter/channel/check/a$1;
.super Ljava/lang/Object;
.source "ActionBoxDialog.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/a;->a(Landroid/widget/AdapterView$OnItemClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/widget/AdapterView$OnItemClickListener;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/channel/check/a;

.field private final synthetic b:Landroid/widget/AdapterView$OnItemClickListener;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/channel/check/a;Landroid/widget/AdapterView$OnItemClickListener;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/a$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/a;

    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/a$1;->b:Landroid/widget/AdapterView$OnItemClickListener;

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 6
    .param p2, "arg1"    # Landroid/view/View;
    .param p3, "arg2"    # I
    .param p4, "arg3"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .line 77
    .local p1, "arg0":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/a$1;->a:Lcom/bantuxiaomi/apiadapter/channel/check/a;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/a;->dismiss()V

    .line 78
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/a$1;->b:Landroid/widget/AdapterView$OnItemClickListener;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-interface/range {v0 .. v5}, Landroid/widget/AdapterView$OnItemClickListener;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    .line 79
    return-void
.end method
