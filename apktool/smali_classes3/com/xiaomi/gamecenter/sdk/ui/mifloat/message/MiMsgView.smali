.class public Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;
.super Landroid/widget/FrameLayout;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/ViewSwitcher$ViewFactory;


# static fields
.field private static final a:Ljava/lang/String;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private b:Landroid/content/Context;

.field private c:Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

.field private d:Landroid/widget/Button;

.field private e:Landroid/widget/RelativeLayout;

.field private f:Landroid/widget/ImageView;

.field private g:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;

.field private h:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".MiMsgView"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->b:Landroid/content/Context;

    const-string v0, "mio_float_new_msg_layout"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->f(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->a()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->b:Landroid/content/Context;

    const-string p2, "mio_float_new_msg_layout"

    invoke-static {p1, p2}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->f(Landroid/content/Context;Ljava/lang/String;)I

    move-result p2

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-virtual {p1, p2, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->a()V

    return-void
.end method

.method private a()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x621

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->b:Landroid/content/Context;

    const-string v1, "float_new_msg_win_message"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->c:Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->b:Landroid/content/Context;

    const-string v1, "float_new_msg_win_close_btn"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->d:Landroid/widget/Button;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->b:Landroid/content/Context;

    const-string v1, "float_newmsg_win_btnroot"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->e:Landroid/widget/RelativeLayout;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->b:Landroid/content/Context;

    const-string v1, "float_new_msg_win_icon"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->f:Landroid/widget/ImageView;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->e:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->c:Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

    invoke-virtual {v0, p0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public makeView()Landroid/view/View;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Landroid/view/View;

    const/4 v4, 0x0

    const/16 v5, 0x624

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    return-object v0

    :cond_0
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->b:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/view/View;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x623

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->b:Landroid/content/Context;

    const-string v1, "float_newmsg_win_btnroot"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-ne p1, v0, :cond_1

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->h:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/a;

    if-eqz p1, :cond_2

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->g:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;

    invoke-interface {p1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/a;->a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;)V

    return-void

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->b:Landroid/content/Context;

    const-string v1, "float_new_msg_win_message"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-ne p1, v0, :cond_2

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->h:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/a;

    if-eqz p1, :cond_2

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->g:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;

    invoke-interface {p1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/a;->b(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public setMessagInfo(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;

    aput-object v0, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x622

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->g:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;

    if-nez p1, :cond_1

    goto/16 :goto_2

    :cond_1
    :try_start_0
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;->getNotice()Ljava/lang/String;

    move-result-object p1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->g:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;->getIcon()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->g:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgEntity$MarqueeMsg;->isHideIcon()Z

    move-result v1

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->b:Landroid/content/Context;

    const-string v4, "float_new_msg_win_horn"

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    if-eqz v1, :cond_2

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->f:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    :cond_2
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->f:Landroid/widget/ImageView;

    invoke-virtual {v1, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->f:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    :cond_3
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a()Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;

    move-result-object v1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/entry/Image;->get(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/entry/Image;

    move-result-object v0

    invoke-virtual {v1, v4, v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/c;->a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/Image;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->f:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a(Landroid/widget/ImageView;)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->a(I)Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/utils/imgLoader/ImgLoadTask;->b()V

    :cond_4
    :goto_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    new-instance v0, Ljava/lang/String;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/a;->a(Ljava/lang/String;)[B

    move-result-object p1

    const-string v1, "utf-8"

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    goto :goto_1

    :cond_5
    const/4 v0, 0x0

    :goto_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_6

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->c:Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->c:Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->startScroll()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_6
    :goto_2
    return-void
.end method

.method public setMiMsgListener(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/a;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/MiMsgView;->h:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/message/a;

    return-void
.end method
