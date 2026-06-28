.class public Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;
.super Landroid/widget/LinearLayout;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private a:Landroid/widget/AdapterView$OnItemClickListener;

.field private b:Landroid/view/View$OnClickListener;

.field private c:Landroid/widget/GridView;

.field private d:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

.field private e:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

.field private f:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

.field private g:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/widget/AdapterView$OnItemClickListener;Landroid/view/View$OnClickListener;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->setGravity(I)V

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->setOrientation(I)V

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->a:Landroid/widget/AdapterView$OnItemClickListener;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->b:Landroid/view/View$OnClickListener;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->a()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 20

    const/4 v7, 0x0

    new-array v0, v7, [Ljava/lang/Object;

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v5, v7, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/16 v4, 0x21a

    move-object/from16 v1, p0

    invoke-static/range {v0 .. v6}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v3, 0x4

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v3

    const-string v4, "#FFFFFF"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v5, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v3, v3

    invoke-virtual {v5, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->d:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    const/high16 v4, 0x41880000    # 17.0f

    invoke-virtual {v3, v4}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setTextSize(F)V

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->d:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    const/high16 v4, -0x1000000

    invoke-virtual {v3, v4}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setTextColor(I)V

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->d:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    const-string v4, "\u8bf7\u9009\u62e9\u767b\u5f55\u65b9\u5f0f"

    invoke-virtual {v3, v4}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x1e

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v5, 0x14

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v6, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->d:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v0, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v3, 0xf

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v3

    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/16 v8, -0x58da

    invoke-virtual {v6, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v3, v3

    invoke-virtual {v6, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v9, -0xa8400

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v8, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v10, -0x8c7002

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v9, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v10}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v11, -0xbaa122

    invoke-virtual {v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v10, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0x1e0

    invoke-static {v11}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v12

    const/16 v13, 0x55

    invoke-static {v13}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v14

    invoke-direct {v3, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v12

    iput v12, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-static {v7}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v12

    iput v12, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    new-instance v12, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->getContext()Landroid/content/Context;

    move-result-object v14

    iget-object v15, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->b:Landroid/view/View$OnClickListener;

    invoke-direct {v12, v14, v15}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;-><init>(Landroid/content/Context;Landroid/view/View$OnClickListener;)V

    iput-object v12, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->e:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v12}, Ljava/lang/Object;->hashCode()I

    move-result v14

    invoke-virtual {v12, v14}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setId(I)V

    iget-object v12, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->e:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    const-string v14, "\u4f7f\u7528\u5c0f\u7c73\u8d26\u53f7\u767b\u5f55"

    invoke-virtual {v12, v14}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v12, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->e:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    const/4 v14, -0x1

    invoke-virtual {v12, v14}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setTextColor(I)V

    iget-object v12, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->e:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    const/high16 v15, 0x41600000    # 14.0f

    invoke-virtual {v12, v15}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setTextSize(F)V

    iget-object v12, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->e:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-static {v6, v8}, Lcom/xiaomi/gamecenter/sdk/ui/MiSelector;->b(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v6

    invoke-virtual {v12, v6}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v6, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->e:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    const/16 v8, 0x11

    invoke-virtual {v6, v8}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setGravity(I)V

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->getContext()Landroid/content/Context;

    move-result-object v12

    move/from16 v16, v5

    const-string v5, "mio_login_third_account_mi_pure"

    invoke-static {v12, v5}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v6, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    const/16 v6, 0x41

    invoke-static {v6}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v12

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getMinimumWidth()I

    move-result v17

    invoke-static {v6}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v18

    move/from16 v19, v6

    add-int v6, v17, v18

    move/from16 v17, v11

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getMinimumHeight()I

    move-result v11

    invoke-virtual {v5, v12, v7, v6, v11}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v6, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->e:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    const/4 v11, 0x0

    invoke-virtual {v6, v5, v11, v11, v11}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->e:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v0, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static/range {v17 .. v17}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v5

    invoke-static {v13}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v6

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x2d

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v5, 0x37

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    new-instance v5, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->getContext()Landroid/content/Context;

    move-result-object v6

    iget-object v12, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->b:Landroid/view/View$OnClickListener;

    invoke-direct {v5, v6, v12}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;-><init>(Landroid/content/Context;Landroid/view/View$OnClickListener;)V

    iput-object v5, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->f:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setId(I)V

    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->f:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    const-string v6, " \u4f7f\u7528QQ\u8d26\u53f7\u767b\u5f55"

    invoke-virtual {v5, v6}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->f:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v5, v14}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setTextColor(I)V

    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->f:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v5, v15}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setTextSize(F)V

    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->f:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-static {v9, v10}, Lcom/xiaomi/gamecenter/sdk/ui/MiSelector;->b(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->f:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v5, v8}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setGravity(I)V

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->getContext()Landroid/content/Context;

    move-result-object v6

    const-string v8, "mio_login_third_account_qq_pure"

    invoke-static {v6, v8}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-static/range {v19 .. v19}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v6

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getMinimumWidth()I

    move-result v8

    invoke-static/range {v19 .. v19}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v9

    add-int/2addr v8, v9

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getMinimumHeight()I

    move-result v9

    invoke-virtual {v5, v6, v7, v8, v9}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v6, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->f:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v6, v5, v11, v11, v11}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->f:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-static/range {v16 .. v16}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v6

    neg-int v6, v6

    invoke-virtual {v5, v6}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setCompoundDrawablePadding(I)V

    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->f:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v0, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->getContext()Landroid/content/Context;

    move-result-object v5

    iget-object v6, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->b:Landroid/view/View$OnClickListener;

    invoke-direct {v3, v5, v6}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;-><init>(Landroid/content/Context;Landroid/view/View$OnClickListener;)V

    iput-object v3, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->g:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setId(I)V

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->g:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v3, v2}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setGravity(I)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->g:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->g:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    sget v3, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->e:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setTextSize(F)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->g:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->d:Ljava/lang/String;

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->setTextColor(I)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v14, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v3, 0x7

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/ui/MiLayout;->b(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->g:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v14, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public getGridViewId()I
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x21b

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
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->c:Landroid/widget/GridView;

    invoke-virtual {v0}, Landroid/widget/GridView;->getId()I

    move-result v0

    return v0
.end method

.method public getInfoId()I
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x21e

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
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->g:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    if-nez v0, :cond_1

    const/4 v0, -0x1

    return v0

    :cond_1
    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->getId()I

    move-result v0

    return v0
.end method

.method public getMiId()I
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x21c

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
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->e:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    if-nez v0, :cond_1

    const/4 v0, -0x1

    return v0

    :cond_1
    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->getId()I

    move-result v0

    return v0
.end method

.method public getQQId()I
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x21d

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
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/component/LoginSelectLoginAccount;->f:Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;

    if-nez v0, :cond_1

    const/4 v0, -0x1

    return v0

    :cond_1
    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/MiTextView;->getId()I

    move-result v0

    return v0
.end method
