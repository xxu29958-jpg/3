.class public final Lcom/bantuxiaomi/apiadapter/channel/check/p;
.super Lcom/bantuxiaomi/apiadapter/channel/check/e;
.source "LoginAlertDialogLayout.java"


# instance fields
.field private a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/16 v3, 0x14

    .line 18
    invoke-direct {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/e;-><init>(Landroid/content/Context;)V

    .line 10
    const-string v0, "\u63a5\u5165\u8981\u6c42"

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/p;->b:Ljava/lang/String;

    .line 13
    const-string v0, "1\u3001\u5982\u679c\u6e38\u620f\u6ca1\u6709\u767b\u5f55\u6309\u94ae\uff0c\u83b7\u53d6\u5230\u767b\u5f55\u5931\u8d25\u6216\u767b\u5f55\u53d6\u6d88\u7684\u901a\u77e5\u540e\uff0c\u518d\u6b21\u8c03\u7528login\u63a5\u53e3\uff1b\n2\u3001\u767b\u5f55\u6210\u529f\u540e\uff0c\u5728\u521b\u5efa\u89d2\u8272\u3001\u8fdb\u5165\u6e38\u620f\u548c\u89d2\u8272\u5347\u7ea7\u65f6\uff0c\u8c03\u7528setGameRoleInfo\u63a5\u53e3\uff1b\n3\u3001\u8fdb\u5165\u6e38\u620f\u540e\uff0c\u6d4b\u8bd5\u60ac\u6d6e\u6846\u4e0a\u7684\u201c\u6ce8\u9500\u8d26\u53f7\u201d\u548c\u201c\u5207\u6362\u8d26\u53f7\u201d\u529f\u80fd\u662f\u5426\u6b63\u5e38\u8fd0\u884c\u3002"

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/p;->c:Ljava/lang/String;

    .line 19
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/p;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    .line 20
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/p;->b:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/p;->getTitle(Ljava/lang/String;)Landroid/widget/RelativeLayout;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/p;->addView(Landroid/view/View;)V

    .line 21
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/p;->c:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/p;->getContent(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    .line 22
    .local v7, "content":Landroid/widget/TextView;
    const/high16 v0, 0x3f800000    # 1.0f

    const v1, 0x3f8ccccd    # 1.1f

    invoke-virtual {v7, v0, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 23
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/p;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v4, 0x0

    move v5, v3

    move v6, v3

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 24
    invoke-virtual {p0, v7}, Lcom/bantuxiaomi/apiadapter/channel/check/p;->addView(Landroid/view/View;)V

    .line 25
    return-void
.end method


# virtual methods
.method public final getMyLayoutParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .prologue
    .line 29
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/p;->a:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/16 v1, 0x12c

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method
