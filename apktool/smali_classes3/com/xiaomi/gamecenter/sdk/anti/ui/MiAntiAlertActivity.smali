.class public Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;
.super Landroid/app/Activity;


# static fields
.field public static a:Ljava/lang/String; = "package"

.field public static b:Ljava/lang/String; = "title_res"

.field public static c:Ljava/lang/String; = "title"

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect; = null

.field public static d:Ljava/lang/String; = "content"

.field public static e:Ljava/lang/String; = "ok_text"

.field public static f:Ljava/lang/String; = "onclick_type"

.field public static g:Ljava/lang/String; = "visitor_mode"

.field public static h:Ljava/lang/String; = "antitype_key"

.field public static i:Ljava/lang/String; = "remaintime_key"

.field public static final j:I = 0x1

.field public static final k:I = 0x2


# instance fields
.field l:I

.field m:Ljava/lang/String;

.field n:J

.field private o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->l:I

    const-string v0, "local"

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->m:Ljava/lang/String;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->n:J

    return-void
.end method


# virtual methods
.method public a()Landroid/view/View;
    .locals 18

    const/4 v7, 0x0

    new-array v0, v7, [Ljava/lang/Object;

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v5, v7, [Ljava/lang/Class;

    const-class v6, Landroid/view/View;

    const/4 v3, 0x0

    const/16 v4, 0x20f

    move-object/from16 v1, p0

    invoke-static/range {v0 .. v6}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v2, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    return-object v0

    :cond_0
    const-string v0, "mio_layout_anti_alert_new"

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    invoke-direct {v3, v0}, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;-><init>(Landroid/view/View;)V

    iput-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->a:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->a:Ljava/lang/String;

    const-string v3, "anti_time_limit_icon"

    invoke-static {v1, v3}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->getIntent()Landroid/content/Intent;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v6

    iget-object v8, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v8, v8, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->b:Landroid/widget/ImageView;

    invoke-virtual {v8, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v8, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v8, v8, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->h:Landroid/widget/TextView;

    const/16 v9, 0x8

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v8, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v8, v8, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->d:Landroid/widget/TextView;

    const v10, 0x3f19999a    # 0.6f

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setAlpha(F)V

    const-string v10, "server"

    const-string v11, "\u518d\u73a9\u4e00\u4f1a"

    const/4 v12, 0x4

    const/4 v14, 0x1

    if-eqz v6, :cond_13

    const-string v3, "titleRes"

    invoke-virtual {v6, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    :cond_1
    const-string v3, "title"

    invoke-virtual {v6, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "content"

    invoke-virtual {v6, v5}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v15, "okText"

    invoke-virtual {v6, v15}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v2, "clickType"

    invoke-virtual {v6, v2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v8, "antiType"

    invoke-virtual {v6, v8}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->m:Ljava/lang/String;

    const-string v8, "packageName"

    invoke-virtual {v6, v8}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v13, "remainTime"

    invoke-virtual {v6, v13}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_2

    invoke-static {v13}, Landroid/text/TextUtils;->isDigitsOnly(Ljava/lang/CharSequence;)Z

    move-result v16

    if-eqz v16, :cond_2

    move-object/from16 v17, v10

    invoke-static {v13}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    iput-wide v9, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->n:J

    goto :goto_0

    :cond_2
    move-object/from16 v17, v10

    :goto_0
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_3

    invoke-static {v2}, Landroid/text/TextUtils;->isDigitsOnly(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->l:I

    :cond_3
    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iput-object v8, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->a:Ljava/lang/String;

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->b:Landroid/widget/ImageView;

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->d:Landroid/widget/TextView;

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setMaxLines(I)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->d:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/ScrollingMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->k:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    if-eqz v2, :cond_5

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->k:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->c()Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

    move-result-object v2

    if-eqz v2, :cond_5

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->k:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->c()Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

    move-result-object v2

    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v4, v4, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->e:Landroid/widget/Button;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->d()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_4

    move-object v2, v11

    goto :goto_1

    :cond_4
    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->d()Ljava/lang/String;

    move-result-object v2

    :goto_1
    invoke-virtual {v4, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    :cond_5
    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->e:Landroid/widget/Button;

    invoke-virtual {v2, v15}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :goto_2
    :try_start_0
    const-string v2, "visitor"

    invoke-virtual {v6, v2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-static {v2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->f:Landroid/widget/TextView;

    const/16 v4, 0x8

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->i:Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_6
    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->m:Ljava/lang/String;

    move-object/from16 v4, v17

    invoke-static {v2, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_d

    :try_start_1
    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->b:Landroid/widget/ImageView;

    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->h:Landroid/widget/TextView;

    const/16 v4, 0x8

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->k:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    if-eqz v2, :cond_c

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->k:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->a()Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

    move-result-object v2

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v3, v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->c:Landroid/widget/TextView;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->d()Ljava/lang/String;

    move-result-object v4

    iget-wide v8, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->n:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    new-array v8, v14, [Ljava/lang/Object;

    aput-object v5, v8, v7

    invoke-static {v4, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->b()Z

    move-result v3

    if-eqz v3, :cond_7

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v3, v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->c:Landroid/widget/TextView;

    invoke-static {v14}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_7
    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->c()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_8

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v3, v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->c:Landroid/widget/TextView;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->c()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_8
    new-instance v2, Landroid/text/SpannableStringBuilder;

    invoke-direct {v2}, Landroid/text/SpannableStringBuilder;-><init>()V

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->k:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->b()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    move v4, v7

    :goto_3
    if-ge v4, v3, :cond_a

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->k:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->b()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v8

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->e()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v9

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->b()Z

    move-result v10

    if-eqz v10, :cond_9

    new-instance v10, Landroid/text/style/StyleSpan;

    invoke-direct {v10, v14}, Landroid/text/style/StyleSpan;-><init>(I)V

    const/16 v13, 0x21

    invoke-virtual {v2, v10, v8, v9, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_9
    new-instance v10, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->c()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-direct {v10, v5}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v13, 0x21

    invoke-virtual {v2, v10, v8, v9, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_a
    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v3, v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->d:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->k:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->c()Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

    move-result-object v2

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v3, v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->e:Landroid/widget/Button;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->d()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_b

    goto :goto_4

    :cond_b
    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->d()Ljava/lang/String;

    move-result-object v11

    :goto_4
    invoke-virtual {v3, v11}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5

    :cond_c
    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->c:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->d:Landroid/widget/TextView;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->e:Landroid/widget/Button;

    invoke-virtual {v2, v15}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_5

    :cond_d
    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->c:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->d:Landroid/widget/TextView;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->e:Landroid/widget/Button;

    invoke-virtual {v2, v15}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :catch_1
    :goto_5
    :try_start_2
    const-string v2, "us"

    invoke-virtual {v6, v2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "state"

    invoke-virtual {v6, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_12

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_12

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->fromInt(I)Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    move-result-object v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity$2;->a:[I

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->ordinal()I

    move-result v2

    aget v2, v3, v2

    if-eq v2, v14, :cond_11

    const/4 v3, 0x2

    if-eq v2, v3, :cond_10

    const/4 v3, 0x3

    if-eq v2, v3, :cond_f

    if-eq v2, v12, :cond_e

    const/4 v2, 0x0

    goto :goto_6

    :cond_e
    const-string v2, "view_dialog_10_left_dialog"

    goto :goto_6

    :cond_f
    const-string v2, "view_dialog_20_left_dialog"

    goto :goto_6

    :cond_10
    const-string v2, "view_show_10_min_forbidden_dialog"

    goto :goto_6

    :cond_11
    const-string v2, "view_show_20_min_forbidden_dialog"

    :goto_6
    new-instance v3, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    invoke-direct {v3}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;-><init>()V

    const-string v4, "view_show_anti_dialog"

    invoke-virtual {v3, v4}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageName(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventName(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    move-result-object v2

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackClick(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_12
    :goto_7
    const/16 v8, 0x8

    goto/16 :goto_11

    :cond_13
    move-object v4, v10

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->b:Ljava/lang/String;

    invoke-static {v1, v3}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v5, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->c:Ljava/lang/String;

    invoke-virtual {v5, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v6, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->d:Ljava/lang/String;

    invoke-virtual {v5, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v8, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->e:Ljava/lang/String;

    invoke-virtual {v5, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    sget-object v8, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->f:Ljava/lang/String;

    invoke-virtual {v5, v8, v14}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v8

    iput v8, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->l:I

    sget-object v8, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->h:Ljava/lang/String;

    invoke-virtual {v5, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->m:Ljava/lang/String;

    sget-object v8, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->i:Ljava/lang/String;

    const-wide/16 v9, 0x0

    invoke-virtual {v5, v8, v9, v10}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v8

    iput-wide v8, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->n:J

    sget-object v8, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->g:Ljava/lang/String;

    invoke-virtual {v5, v8, v7}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_14

    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v5, v5, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->f:Landroid/widget/TextView;

    const/16 v8, 0x8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v5, v5, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->i:Landroid/view/View;

    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_8

    :cond_14
    const/16 v8, 0x8

    :goto_8
    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->m:Ljava/lang/String;

    const-string v9, "normal"

    invoke-static {v5, v9}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1d

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->b:Landroid/widget/ImageView;

    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->h:Landroid/widget/TextView;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->d:Landroid/widget/TextView;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setAlpha(F)V

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->j:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    if-eqz v2, :cond_1b

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->j:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->a()Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

    move-result-object v2

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v3, v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->c:Landroid/widget/TextView;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->d()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->b()Z

    move-result v3

    if-eqz v3, :cond_15

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v3, v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->c:Landroid/widget/TextView;

    invoke-static {v14}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_15
    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->c()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_16

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v3, v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->c:Landroid/widget/TextView;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->c()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_16
    new-instance v2, Landroid/text/SpannableStringBuilder;

    invoke-direct {v2}, Landroid/text/SpannableStringBuilder;-><init>()V

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->j:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->b()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    move v4, v7

    :goto_9
    if-ge v4, v3, :cond_1a

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->j:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->b()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

    if-nez v4, :cond_18

    new-instance v6, Landroid/text/SpannableStringBuilder;

    invoke-direct {v6}, Landroid/text/SpannableStringBuilder;-><init>()V

    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v8

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->e()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v9

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->b()Z

    move-result v10

    if-eqz v10, :cond_17

    new-instance v10, Landroid/text/style/StyleSpan;

    invoke-direct {v10, v14}, Landroid/text/style/StyleSpan;-><init>(I)V

    const/16 v13, 0x21

    invoke-virtual {v6, v10, v8, v9, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_a

    :cond_17
    const/16 v13, 0x21

    :goto_a
    new-instance v10, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->c()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-direct {v10, v5}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v6, v10, v8, v9, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v5, v5, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->h:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_c

    :cond_18
    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->e()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v8

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->b()Z

    move-result v9

    if-eqz v9, :cond_19

    new-instance v9, Landroid/text/style/StyleSpan;

    invoke-direct {v9, v14}, Landroid/text/style/StyleSpan;-><init>(I)V

    const/16 v13, 0x21

    invoke-virtual {v2, v9, v6, v8, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_b

    :cond_19
    const/16 v13, 0x21

    :goto_b
    new-instance v9, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->c()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-direct {v9, v5}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v2, v9, v6, v8, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :goto_c
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_9

    :cond_1a
    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v3, v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->d:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_d

    :cond_1b
    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->c:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->d:Landroid/widget/TextView;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_d
    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->e:Landroid/widget/Button;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->h:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1c

    const-string v3, "\u4f11\u606f\u4e00\u4e0b"

    goto :goto_e

    :cond_1c
    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->h:Ljava/lang/String;

    :goto_e
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_7

    :cond_1d
    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v5, v5, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->b:Landroid/widget/ImageView;

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v5, v5, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->h:Landroid/widget/TextView;

    const/16 v8, 0x8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v5, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v5, v5, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->b:Landroid/widget/ImageView;

    invoke-virtual {v5, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->d:Landroid/widget/TextView;

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setMaxLines(I)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->d:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/ScrollingMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->m:Ljava/lang/String;

    invoke-static {v2, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_24

    :try_start_3
    sget-object v2, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->k:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    if-eqz v2, :cond_23

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->k:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->a()Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

    move-result-object v2

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v3, v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->c:Landroid/widget/TextView;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->d()Ljava/lang/String;

    move-result-object v4

    iget-wide v5, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->n:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    new-array v6, v14, [Ljava/lang/Object;

    aput-object v5, v6, v7

    invoke-static {v4, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->b()Z

    move-result v3

    if-eqz v3, :cond_1e

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v3, v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->c:Landroid/widget/TextView;

    invoke-static {v14}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_1e
    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->c()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1f

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v3, v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->c:Landroid/widget/TextView;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->c()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_1f
    new-instance v2, Landroid/text/SpannableStringBuilder;

    invoke-direct {v2}, Landroid/text/SpannableStringBuilder;-><init>()V

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->k:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->b()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    move v4, v7

    :goto_f
    if-ge v4, v3, :cond_21

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->k:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->b()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->e()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v9

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->b()Z

    move-result v10

    if-eqz v10, :cond_20

    new-instance v10, Landroid/text/style/StyleSpan;

    invoke-direct {v10, v14}, Landroid/text/style/StyleSpan;-><init>(I)V

    const/16 v13, 0x21

    invoke-virtual {v2, v10, v6, v9, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_20
    new-instance v10, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {v5}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->c()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-direct {v10, v5}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v13, 0x21

    invoke-virtual {v2, v10, v6, v9, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    :cond_21
    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v3, v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->d:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->k:Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiMsgInfo;->c()Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;

    move-result-object v2

    iget-object v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v3, v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->e:Landroid/widget/Button;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->d()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_22

    goto :goto_10

    :cond_22
    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/sdk/anti/bean/AntiText;->d()Ljava/lang/String;

    move-result-object v11

    :goto_10
    invoke-virtual {v3, v11}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_11

    :cond_23
    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->c:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->d:Landroid/widget/TextView;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->e:Landroid/widget/Button;

    invoke-virtual {v2, v15}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_11

    :cond_24
    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->c:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->d:Landroid/widget/TextView;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->e:Landroid/widget/Button;

    invoke-virtual {v2, v15}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :catch_3
    :goto_11
    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->e:Landroid/widget/Button;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity$1;

    invoke-direct {v3, v1, v15}, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity$1;-><init>(Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->o:Lcom/xiaomi/gamecenter/sdk/anti/ui/a;

    iget-object v2, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->g:Landroid/widget/TextView;

    iget v3, v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->l:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_25

    goto :goto_12

    :cond_25
    move v7, v8

    :goto_12
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setVisibility(I)V

    return-object v0
.end method

.method public onBackPressed()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x210

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->l:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->d(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Ljava/lang/String;)V

    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/os/Bundle;

    aput-object v0, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x20e

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->a()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->setContentView(Landroid/view/View;)V

    invoke-static {v8}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Z)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->c(Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x211

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->d(Ljava/lang/String;)V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onPause()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x213

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, v0, v0}, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->overridePendingTransition(II)V

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onStart()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x212

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setWindowAnimations(I)V

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    return-void
.end method
