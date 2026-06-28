.class public Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;
.super Landroid/widget/LinearLayout;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private a:Landroid/view/View$OnClickListener;

.field private b:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

.field private c:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

.field private d:Landroid/widget/ImageView;

.field private e:Landroid/view/animation/Animation;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View$OnClickListener;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->setGravity(I)V

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->setOrientation(I)V

    const/4 p1, 0x4

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result p1

    const-string v0, "#FFFFFF"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p1

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {p0, v1}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->a:Landroid/view/View$OnClickListener;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->a()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 12

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x217

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    new-instance v1, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->b:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setId(I)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->b:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setTextSize(F)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->b:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    const v3, -0xcccccd

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setTextColor(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x3c

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v4

    invoke-virtual {v1, v0, v4, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->b:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {p0, v4, v1}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->d:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "mio_icon_login_wait"

    invoke-static {v5, v6}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x25

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v5

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v4

    invoke-direct {v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x2b

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->d:Landroid/widget/ImageView;

    invoke-virtual {p0, v4, v1}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/view/animation/RotateAnimation;

    const/4 v10, 0x1

    const/high16 v11, 0x3f000000    # 0.5f

    const/4 v6, 0x0

    const v7, 0x43b38000    # 359.0f

    const/4 v8, 0x1

    const/high16 v9, 0x3f000000    # 0.5f

    invoke-direct/range {v5 .. v11}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    iput-object v5, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->e:Landroid/view/animation/Animation;

    const-wide/16 v6, 0x3e8

    invoke-virtual {v5, v6, v7}, Landroid/view/animation/Animation;->setDuration(J)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->e:Landroid/view/animation/Animation;

    const/4 v4, -0x1

    invoke-virtual {v1, v4}, Landroid/view/animation/Animation;->setRepeatCount(I)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->e:Landroid/view/animation/Animation;

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->e:Landroid/view/animation/Animation;

    invoke-virtual {v4, v1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->d:Landroid/widget/ImageView;

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->e:Landroid/view/animation/Animation;

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setAnimation(Landroid/view/animation/Animation;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->e:Landroid/view/animation/Animation;

    invoke-virtual {v1}, Landroid/view/animation/Animation;->startNow()V

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;-><init>(Landroid/content/Context;)V

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v1, v4}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setTextSize(F)V

    const/high16 v4, 0x66000000

    invoke-virtual {v1, v4}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setTextColor(I)V

    const-string v4, "\u6b63\u5728\u767b\u5f55......"

    invoke-virtual {v1, v4}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x11

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p0, v1, v4}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->a:Landroid/view/View$OnClickListener;

    invoke-direct {v1, v4, v5}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;-><init>(Landroid/content/Context;Landroid/view/View$OnClickListener;)V

    iput-object v1, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->c:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setId(I)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->c:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    const-string v4, "\u5207\u6362\u8d26\u53f7"

    invoke-virtual {v1, v4}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->c:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    const v4, -0xd15a1b

    invoke-virtual {v1, v4}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setTextColor(I)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->c:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "mio_btn_change_account_nor"

    invoke-static {v5, v6}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->getContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "mio_btn_change_account_sel"

    invoke-static {v6, v7}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/xiaomi/gamecenter/sdk/ui/MiSelector;->b(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->c:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setGravity(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x1f3

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v3

    const/16 v4, 0x4f

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v4

    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x30

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->a(I)I

    move-result v4

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->a(I)I

    move-result v3

    invoke-virtual {v1, v0, v4, v0, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->c:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {p0, v0, v1}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public getChangeAccountBtnId()I
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x219

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->c:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->getId()I

    move-result v0

    return v0
.end method

.method public setUserName(Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x218

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    return-void

    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x21

    if-le v0, v1, :cond_2

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->b:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    const/high16 v1, 0x41500000    # 13.0f

    goto :goto_1

    :cond_2
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->b:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    const/high16 v1, 0x41900000    # 18.0f

    :goto_1
    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setTextSize(F)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectAccount;->b:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
