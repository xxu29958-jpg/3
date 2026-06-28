.class public Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;
.super Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$a;
    }
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private e:Landroid/content/Context;

.field private f:Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

.field private g:Landroid/widget/TextView;

.field private h:Landroid/widget/TextView;

.field private i:Landroid/widget/CheckBox;

.field private j:Landroid/widget/TextView;

.field private k:Landroid/widget/LinearLayout;

.field private l:Landroid/widget/TextView;

.field private m:Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

.field private n:Z

.field private o:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->n:Z

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->e:Landroid/content/Context;

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->c()V

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->c:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;

    return-object p0
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->n:Z

    return p1
.end method

.method static synthetic b(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->m:Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    return-object p0
.end method

.method private c()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x6ac

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "mio_notice_text_dialog"

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0xd

    const/4 v5, -0x1

    invoke-virtual {v3, v4, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "mio_notice_title"

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

    iput-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->f:Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "mio_notice_content"

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->g:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "mio_notice_close"

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->h:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "mio_notice_checkbox"

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    iput-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->i:Landroid/widget/CheckBox;

    invoke-virtual {v3, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->i:Landroid/widget/CheckBox;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$1;

    invoke-direct {v3, p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$1;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)V

    invoke-virtual {v0, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->h:Landroid/widget/TextView;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$2;

    invoke-direct {v3, p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$2;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "mio_notice_checkbox_tip"

    invoke-static {v0, v3}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->j:Landroid/widget/TextView;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$3;

    invoke-direct {v3, p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$3;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "mio_notice_btn_parent"

    invoke-static {v0, v3}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->k:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "mio_notice_btn"

    invoke-static {v0, v3}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->l:Landroid/widget/TextView;

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$4;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$4;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic c(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->n:Z

    return p0
.end method

.method static synthetic d(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->c:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;

    return-object p0
.end method

.method private d()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x6b0

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->a:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->c:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->a:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->a:Landroid/app/AlertDialog;

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic e(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->d:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    return-object p0
.end method

.method static synthetic f(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->d:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    return-object p0
.end method

.method static synthetic g(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x6b1

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->d()V

    return-void
.end method

.method static synthetic h(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)Landroid/widget/CheckBox;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->i:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic i(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->d:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    return-object p0
.end method

.method static synthetic j(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->d:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    return-object p0
.end method

.method static synthetic k(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->f:Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

    return-object p0
.end method

.method private setContentText(Ljava/lang/String;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x6ae

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->g:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->g:Landroid/widget/TextView;

    const/high16 v1, -0x4d000000

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->g:Landroid/widget/TextView;

    const/high16 v1, 0x3f800000    # 1.0f

    const v3, 0x3fc66666    # 1.55f

    invoke-virtual {v0, v1, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->g:Landroid/widget/TextView;

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->g:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    instance-of v1, v0, Landroid/text/Spannable;

    if-eqz v1, :cond_2

    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1, v0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->g:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/Spannable;

    const-class v3, Landroid/text/style/URLSpan;

    invoke-interface {v0, v8, p1, v3}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/text/style/URLSpan;

    if-eqz p1, :cond_1

    array-length v3, p1

    if-lez v3, :cond_1

    array-length v3, p1

    :goto_0
    if-ge v8, v3, :cond_1

    aget-object v4, p1, v8

    invoke-virtual {v1, v4}, Landroid/text/SpannableStringBuilder;->removeSpan(Ljava/lang/Object;)V

    new-instance v5, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$a;

    invoke-virtual {v4}, Landroid/text/style/URLSpan;->getURL()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$a;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v4}, Landroid/text/Spannable;->getSpanStart(Ljava/lang/Object;)I

    move-result v6

    invoke-interface {v0, v4}, Landroid/text/Spannable;->getSpanEnd(Ljava/lang/Object;)I

    move-result v4

    const/16 v7, 0x22

    invoke-virtual {v1, v5, v6, v4, v7}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_1
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->g:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method public a(Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    aput-object v0, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x6ad

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->m:Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;->b()I

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;->b()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;->b()I

    move-result v0

    iput v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->o:I

    if-nez v0, :cond_3

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->k:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;->d()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_3
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->k:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->l:Landroid/widget/TextView;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->m:Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;->o()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;->m()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;->n()Ljava/lang/String;

    move-result-object v1

    :goto_0
    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->d:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    if-eqz v3, :cond_4

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->d:Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;

    invoke-interface {v3, p1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/b;->a(Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;)V

    :cond_4
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->f:Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->setText(Ljava/lang/CharSequence;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$5;

    invoke-direct {p1, p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView$5;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;)V

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->post(Ljava/lang/Runnable;)Z

    :cond_5
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_6

    invoke-direct {p0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->setContentText(Ljava/lang/String;)V

    :cond_6
    :goto_1
    return-void
.end method

.method public a()Z
    .locals 1

    iget-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->n:Z

    return v0
.end method

.method public b()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x6af

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/dialog/BaseDialog;->b()V

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->d()V

    return-void
.end method

.method public getNoticeConfig()Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeTextDialogView;->m:Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    return-object v0
.end method
