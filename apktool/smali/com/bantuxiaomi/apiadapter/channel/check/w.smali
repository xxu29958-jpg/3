.class public final Lcom/bantuxiaomi/apiadapter/channel/check/w;
.super Landroid/widget/LinearLayout;
.source "PrivaceDialogLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bantuxiaomi/apiadapter/channel/check/w$a;
    }
.end annotation


# static fields
.field public static final l:I = 0x2712

.field public static final m:I = 0x2713


# instance fields
.field public a:I

.field public b:I

.field public c:Landroid/widget/ScrollView;

.field public d:Landroid/widget/LinearLayout;

.field public e:Landroid/widget/LinearLayout;

.field public f:Landroid/widget/LinearLayout;

.field public g:Landroid/widget/TextView;

.field public h:Landroid/widget/TextView;

.field public i:Landroid/widget/Button;

.field public j:Landroid/widget/Button;

.field public k:Landroid/webkit/WebView;

.field private n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

.field private o:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 14
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 75
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 76
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    .line 78
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    .line 79
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/w;->setOrientation(I)V

    .line 80
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x2

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/w;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->f()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/w;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 82
    invoke-virtual {p0}, Lcom/bantuxiaomi/apiadapter/channel/check/w;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    .line 84
    .local v7, "dm":Landroid/util/DisplayMetrics;
    iget v9, v7, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 86
    .local v9, "screenWidth":I
    iget v8, v7, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 87
    .local v8, "screenHeight":I
    const-string v0, "chenjia"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "W  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "    H    "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    check-cast p1, Landroid/app/Activity;

    .end local p1    # "context":Landroid/content/Context;
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 89
    int-to-double v0, v9

    const-wide v2, 0x3feccccccccccccdL    # 0.9

    mul-double/2addr v0, v2

    double-to-int v0, v0

    iput v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->a:I

    .line 90
    int-to-double v0, v8

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v0, v2

    double-to-int v0, v0

    iput v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->b:I

    .line 98
    :goto_0
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    iget-object v10, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    iget v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->b:I

    int-to-double v2, v2

    const-wide v4, 0x3fc70a3d70a3d70aL    # 0.18

    mul-double/2addr v2, v4

    double-to-int v2, v2

    const/4 v3, 0x0

    const/16 v4, 0xa

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->b(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    const-string v1, "\u7528\u6237\u534f\u8bae\u548c\u9690\u79c1\u653f\u7b56"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    const-string v1, "#303030"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/w;->addView(Landroid/view/View;)V

    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    iget v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->b:I

    int-to-double v2, v2

    const-wide v4, 0x3fe3333333333333L    # 0.6

    mul-double/2addr v2, v4

    double-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->b(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, v10}, Lcom/bantuxiaomi/apiadapter/channel/check/w;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->c:Landroid/widget/ScrollView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->c:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v2, -0x1

    iget v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->b:I

    int-to-double v3, v3

    const-wide v5, 0x3fe3333333333333L    # 0.6

    mul-double/2addr v3, v5

    double-to-int v3, v3

    invoke-virtual {v1, v2, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->b(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->c:Landroid/widget/ScrollView;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->c:Landroid/widget/ScrollView;

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v2, -0x2

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->c:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    iget-object v11, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    iget v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->b:I

    int-to-double v2, v2

    const-wide v4, 0x3fe3333333333333L    # 0.6

    mul-double/2addr v2, v4

    double-to-int v2, v2

    const/16 v3, 0x14

    const/16 v4, 0xa

    const/16 v5, 0x14

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->b(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    invoke-virtual {v2}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "QuickSDKAndroid"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/w$1;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/w$1;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/w;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->h:Landroid/widget/TextView;

    iget-object v10, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->h:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v3, 0x14

    const/16 v4, 0xa

    const/16 v5, 0x14

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "   \u4eb2\u7231\u7684\u73a9\u5bb6\uff0c\u6211\u4eec\u975e\u5e38\u91cd\u89c6\u60a8\u7684\u4e2a\u4eba\u4fe1\u606f\u548c\u9690\u79c1\u4fdd\u62a4,\u5728\u60a8\u8fdb\u5165\u6e38\u620f\u524d\uff0c\u8bf7\u60a8\u52a1\u5fc5\u8c28\u614e\u9605\u8bfb\u3010\u7528\u6237\u534f\u8bae\u3011\u548c\u3010\u9690\u79c1\u653f\u7b56\u3011,\u5e76\u8bf7\u70b9\u51fb\u201c\u540c\u610f\u201d\u5f00\u59cb\u4f7f\u7528\u6211\u4eec\u7684\u670d\u52a1,\u6211\u4eec\u5c06\u4e25\u683c\u6309\u7167\u60a8\u540c\u610f\u7684\u5404\u9879\u6761\u6b3e\u4f7f\u7528\u60a8\u7684\u4e2a\u4eba\u4fe1\u606f,\u4ee5\u4fbf\u4e3a\u60a8\u63d0\u4f9b\u66f4\u597d\u7684\u670d\u52a1\u3002\n\n\u6743\u9650\u4f7f\u7528\u76ee\u7684\u8bf4\u660e"

    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1, v0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/w$2;

    invoke-direct {v0, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/w$2;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/w;)V

    new-instance v2, Lcom/bantuxiaomi/apiadapter/channel/check/w$3;

    invoke-direct {v2, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/w$3;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/w;)V

    const/16 v3, 0x2b

    const/16 v4, 0x31

    const/4 v5, 0x0

    invoke-virtual {v1, v0, v3, v4, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    const/16 v0, 0x32

    const/16 v3, 0x38

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/w$a;

    invoke-direct {v0, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/w$a;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/w;)V

    const/16 v2, 0x2b

    const/16 v3, 0x31

    const/16 v4, 0x11

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/w$a;

    invoke-direct {v0, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/w$a;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/w;)V

    const/16 v2, 0x32

    const/16 v3, 0x38

    const/16 v4, 0x11

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    const-string v2, "#FF774e"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v2, 0x2b

    const/16 v3, 0x31

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    const-string v2, "#FF774e"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v2, 0x32

    const/16 v3, 0x38

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->h:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->h:Landroid/widget/TextView;

    const-string v2, "#000000"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->h:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->h:Landroid/widget/TextView;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->h:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->e:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->e:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v10, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->e:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v3, 0x14

    const/16 v4, 0xa

    const/16 v5, 0x14

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v10, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x2

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "permission_icon_phone"

    const-string v2, "drawable"

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v10, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v12, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v12, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v3, 0xa

    const/16 v4, 0xa

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "\u8bbe\u5907\u4fe1\u606f"

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v0, 0x41900000    # 18.0f

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v0, "#000000"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v12}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    new-instance v13, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v3, 0xa

    const/4 v4, 0x5

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "\u8bfb\u53d6\u552f\u4e00\u8bbe\u5907\u6807\u8bc6\u7b26,\u4fdd\u969c\u8d26\u53f7\u4f7f\u7528\u5b89\u5168"

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->e:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->e:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->e:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->d:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->d:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v10, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->d:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v3, 0x14

    const/16 v4, 0xf

    const/16 v5, 0x14

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v10, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x2

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "permission_icon_read"

    const-string v2, "drawable"

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v10, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v12, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v12, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v3, 0xa

    const/16 v4, 0xa

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "\u5b58\u50a8\u7a7a\u95f4"

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v0, 0x41900000    # 18.0f

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v0, "#000000"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v12}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    new-instance v13, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v3, 0xa

    const/4 v4, 0x5

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "\u5b9e\u73b0\u5e94\u7528\u7a0b\u5e8f\u76f8\u5173\u6587\u4ef6\u7684\u7f13\u5b58\u4e0e\u53d6\u7528"

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    const/16 v1, 0x2712

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setId(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    iget v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->a:I

    int-to-double v1, v1

    const-wide v3, 0x3fd6666666666666L    # 0.35

    mul-double/2addr v1, v3

    double-to-int v1, v1

    iget v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->b:I

    int-to-double v2, v2

    const-wide v4, 0x3fbc28f5c28f5c29L    # 0.11

    mul-double/2addr v2, v4

    double-to-int v2, v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x14

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->b(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/Button;->setPadding(IIII)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    const-string v1, "\u4e0d\u540c\u610f"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    const-string v1, "#cecfcf"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    invoke-direct {p0}, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f()I

    move-result v1

    const-string v2, "#969696"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    const-string v3, "#ffffff"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v2, v1

    invoke-virtual {v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v1, 0x1

    const-string v3, "#969696"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    new-instance v1, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const/4 v3, 0x1

    new-array v3, v3, [I

    const/4 v5, 0x0

    const v6, 0x10100a7

    aput v6, v3, v5

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v3, 0x1

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, -0x101009e

    aput v5, v3, v4

    invoke-virtual {v1, v3, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    const/16 v1, 0x2713

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setId(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    iget v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->a:I

    int-to-double v1, v1

    const-wide v3, 0x3fd6666666666666L    # 0.35

    mul-double/2addr v1, v3

    double-to-int v1, v1

    iget v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->b:I

    int-to-double v2, v2

    const-wide v4, 0x3fbc28f5c28f5c29L    # 0.11

    mul-double/2addr v2, v4

    double-to-int v2, v2

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->b(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    const-string v1, "\u6210\u529f"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/Button;->setPadding(IIII)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    const-string v1, "#FFFFFF"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    invoke-direct {p0}, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f()I

    move-result v1

    const-string v2, "#ff774e"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    const-string v3, "#ff774e"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v2, v1

    invoke-virtual {v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    new-instance v1, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const/4 v3, 0x1

    new-array v3, v3, [I

    const/4 v5, 0x0

    const v6, 0x10100a7

    aput v6, v3, v5

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v3, 0x1

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, -0x101009e

    aput v5, v3, v4

    invoke-virtual {v1, v3, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v1, -0x1

    iget v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->b:I

    int-to-double v2, v2

    const-wide v4, 0x3fcc28f5c28f5c29L    # 0.22

    mul-double/2addr v2, v4

    double-to-int v2, v2

    const/16 v3, 0x14

    const/4 v4, 0x5

    const/16 v5, 0x14

    const/4 v6, 0x3

    invoke-virtual/range {v0 .. v6}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->b(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p0, v10}, Lcom/bantuxiaomi/apiadapter/channel/check/w;->addView(Landroid/view/View;)V

    .line 99
    return-void

    .line 93
    :cond_0
    int-to-double v0, v9

    const-wide v2, 0x3fe3333333333333L    # 0.6

    mul-double/2addr v0, v2

    double-to-int v0, v0

    iput v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->a:I

    .line 94
    int-to-double v0, v8

    const-wide v2, 0x3feb333333333333L    # 0.85

    mul-double/2addr v0, v2

    double-to-int v0, v0

    iput v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->b:I

    goto/16 :goto_0
.end method

.method private a(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 317
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 318
    return-void
.end method

.method private b()V
    .locals 26

    .prologue
    .line 104
    new-instance v2, Landroid/widget/TextView;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    .line 105
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    move-object/from16 v25, v0

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v3, -0x1

    move-object/from16 v0, p0

    iget v4, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->b:I

    int-to-double v4, v4

    const-wide v6, 0x3fc70a3d70a3d70aL    # 0.18

    mul-double/2addr v4, v6

    double-to-int v4, v4

    const/4 v5, 0x0

    const/16 v6, 0xa

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->b(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    move-object/from16 v0, v25

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 106
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 107
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    const-string v3, "\u7528\u6237\u534f\u8bae\u548c\u9690\u79c1\u653f\u7b56"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 108
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    const-string v3, "#303030"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 109
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 110
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 111
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 112
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/w;->addView(Landroid/view/View;)V

    .line 114
    new-instance v15, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v15, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 115
    .local v15, "mainLayout":Landroid/widget/LinearLayout;
    const/4 v2, 0x1

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 116
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v3, -0x1

    move-object/from16 v0, p0

    iget v4, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->b:I

    int-to-double v4, v4

    const-wide v6, 0x3fe3333333333333L    # 0.6

    mul-double/2addr v4, v6

    double-to-int v4, v4

    invoke-virtual {v2, v3, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->b(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 117
    move-object/from16 v0, p0

    invoke-virtual {v0, v15}, Lcom/bantuxiaomi/apiadapter/channel/check/w;->addView(Landroid/view/View;)V

    .line 119
    new-instance v2, Landroid/widget/ScrollView;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->c:Landroid/widget/ScrollView;

    .line 120
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->c:Landroid/widget/ScrollView;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v4, -0x1

    move-object/from16 v0, p0

    iget v5, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->b:I

    int-to-double v5, v5

    const-wide v7, 0x3fe3333333333333L    # 0.6

    mul-double/2addr v5, v7

    double-to-int v5, v5

    invoke-virtual {v3, v4, v5}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->b(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->c:Landroid/widget/ScrollView;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 122
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->c:Landroid/widget/ScrollView;

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 124
    new-instance v2, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f:Landroid/widget/LinearLayout;

    .line 125
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 126
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f:Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v4, -0x2

    const/4 v5, -0x1

    invoke-virtual {v3, v4, v5}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->c:Landroid/widget/ScrollView;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 129
    new-instance v2, Landroid/webkit/WebView;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    .line 130
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    move-object/from16 v25, v0

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v3, -0x1

    move-object/from16 v0, p0

    iget v4, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->b:I

    int-to-double v4, v4

    const-wide v6, 0x3fe3333333333333L    # 0.6

    mul-double/2addr v4, v6

    double-to-int v4, v4

    const/16 v5, 0x14

    const/16 v6, 0xa

    const/16 v7, 0x14

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->b(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    move-object/from16 v0, v25

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 132
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    invoke-virtual {v4}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v4

    invoke-virtual {v4}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "QuickSDKAndroid"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 133
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 134
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 135
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 136
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 137
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    new-instance v3, Lcom/bantuxiaomi/apiadapter/channel/check/w$1;

    move-object/from16 v0, p0

    invoke-direct {v3, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/w$1;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/w;)V

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 144
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 145
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 147
    new-instance v2, Landroid/widget/TextView;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->h:Landroid/widget/TextView;

    .line 148
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->h:Landroid/widget/TextView;

    move-object/from16 v25, v0

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/16 v5, 0x14

    const/16 v6, 0xa

    const/16 v7, 0x14

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    move-object/from16 v0, v25

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    const-string v22, "   \u4eb2\u7231\u7684\u73a9\u5bb6\uff0c\u6211\u4eec\u975e\u5e38\u91cd\u89c6\u60a8\u7684\u4e2a\u4eba\u4fe1\u606f\u548c\u9690\u79c1\u4fdd\u62a4,\u5728\u60a8\u8fdb\u5165\u6e38\u620f\u524d\uff0c\u8bf7\u60a8\u52a1\u5fc5\u8c28\u614e\u9605\u8bfb\u3010\u7528\u6237\u534f\u8bae\u3011\u548c\u3010\u9690\u79c1\u653f\u7b56\u3011,\u5e76\u8bf7\u70b9\u51fb\u201c\u540c\u610f\u201d\u5f00\u59cb\u4f7f\u7528\u6211\u4eec\u7684\u670d\u52a1,\u6211\u4eec\u5c06\u4e25\u683c\u6309\u7167\u60a8\u540c\u610f\u7684\u5404\u9879\u6761\u6b3e\u4f7f\u7528\u60a8\u7684\u4e2a\u4eba\u4fe1\u606f,\u4ee5\u4fbf\u4e3a\u60a8\u63d0\u4f9b\u66f4\u597d\u7684\u670d\u52a1\u3002\n\n\u6743\u9650\u4f7f\u7528\u76ee\u7684\u8bf4\u660e"

    .line 157
    .local v22, "spanString":Ljava/lang/String;
    new-instance v11, Landroid/text/SpannableStringBuilder;

    move-object/from16 v0, v22

    invoke-direct {v11, v0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 159
    .local v11, "info":Landroid/text/SpannableStringBuilder;
    new-instance v13, Lcom/bantuxiaomi/apiadapter/channel/check/w$2;

    move-object/from16 v0, p0

    invoke-direct {v13, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/w$2;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/w;)V

    .line 181
    .local v13, "listener":Landroid/text/style/ClickableSpan;
    new-instance v14, Lcom/bantuxiaomi/apiadapter/channel/check/w$3;

    move-object/from16 v0, p0

    invoke-direct {v14, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/w$3;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/w;)V

    .line 199
    .local v14, "listener2":Landroid/text/style/ClickableSpan;
    const/16 v2, 0x2b

    const/16 v3, 0x31

    const/4 v4, 0x0

    invoke-virtual {v11, v13, v2, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 201
    const/16 v2, 0x32

    const/16 v3, 0x38

    const/4 v4, 0x0

    invoke-virtual {v11, v14, v2, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 204
    new-instance v2, Lcom/bantuxiaomi/apiadapter/channel/check/w$a;

    move-object/from16 v0, p0

    invoke-direct {v2, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/w$a;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/w;)V

    const/16 v3, 0x2b

    const/16 v4, 0x31

    const/16 v5, 0x11

    invoke-virtual {v11, v2, v3, v4, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 205
    new-instance v2, Lcom/bantuxiaomi/apiadapter/channel/check/w$a;

    move-object/from16 v0, p0

    invoke-direct {v2, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/w$a;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/w;)V

    const/16 v3, 0x32

    const/16 v4, 0x38

    const/16 v5, 0x11

    invoke-virtual {v11, v2, v3, v4, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 207
    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    const-string v3, "#FF774e"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-direct {v2, v3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v3, 0x2b

    const/16 v4, 0x31

    const/4 v5, 0x0

    invoke-virtual {v11, v2, v3, v4, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 208
    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    const-string v3, "#FF774e"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-direct {v2, v3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v3, 0x32

    const/16 v4, 0x38

    const/4 v5, 0x0

    invoke-virtual {v11, v2, v3, v4, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 216
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->h:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 217
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->h:Landroid/widget/TextView;

    const-string v3, "#000000"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 218
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->h:Landroid/widget/TextView;

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 221
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->h:Landroid/widget/TextView;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 222
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f:Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->h:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 224
    new-instance v2, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->e:Landroid/widget/LinearLayout;

    .line 225
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->e:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 226
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->e:Landroid/widget/LinearLayout;

    move-object/from16 v25, v0

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/16 v5, 0x14

    const/16 v6, 0xa

    const/16 v7, 0x14

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    move-object/from16 v0, v25

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    new-instance v9, Landroid/widget/ImageView;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v9, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 229
    .local v9, "iconPhone":Landroid/widget/ImageView;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-virtual {v2, v3, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 230
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "permission_icon_phone"

    const-string v4, "drawable"

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v9, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 232
    new-instance v24, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    move-object/from16 v0, v24

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 233
    .local v24, "textLinear2":Landroid/widget/LinearLayout;
    const/4 v2, 0x1

    move-object/from16 v0, v24

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 234
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v3, -0x1

    const/4 v4, -0x1

    invoke-virtual {v2, v3, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    move-object/from16 v0, v24

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    new-instance v19, Landroid/widget/TextView;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    move-object/from16 v0, v19

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 237
    .local v19, "pName2":Landroid/widget/TextView;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/16 v5, 0xa

    const/16 v6, 0xa

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    move-object/from16 v0, v19

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 238
    const-string v2, "\u8bbe\u5907\u4fe1\u606f"

    move-object/from16 v0, v19

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 239
    const/high16 v2, 0x41900000    # 18.0f

    move-object/from16 v0, v19

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 240
    const-string v2, "#000000"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    move-object/from16 v0, v19

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 241
    invoke-virtual/range {v19 .. v19}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 243
    new-instance v17, Landroid/widget/TextView;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    move-object/from16 v0, v17

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 244
    .local v17, "pDesc2":Landroid/widget/TextView;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/16 v5, 0xa

    const/4 v6, 0x5

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    move-object/from16 v0, v17

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 245
    const-string v2, "\u8bfb\u53d6\u552f\u4e00\u8bbe\u5907\u6807\u8bc6\u7b26,\u4fdd\u969c\u8d26\u53f7\u4f7f\u7528\u5b89\u5168"

    move-object/from16 v0, v17

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 246
    move-object/from16 v0, v24

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 247
    move-object/from16 v0, v24

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 249
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->e:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 250
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->e:Landroid/widget/LinearLayout;

    move-object/from16 v0, v24

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 251
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f:Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->e:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 254
    new-instance v2, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->d:Landroid/widget/LinearLayout;

    .line 255
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->d:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 256
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->d:Landroid/widget/LinearLayout;

    move-object/from16 v25, v0

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/16 v5, 0x14

    const/16 v6, 0xf

    const/16 v7, 0x14

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    move-object/from16 v0, v25

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    new-instance v10, Landroid/widget/ImageView;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v10, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 259
    .local v10, "iconRead":Landroid/widget/ImageView;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-virtual {v2, v3, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 260
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "permission_icon_read"

    const-string v4, "drawable"

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v10, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 262
    new-instance v23, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    move-object/from16 v0, v23

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 263
    .local v23, "textLinear":Landroid/widget/LinearLayout;
    const/4 v2, 0x1

    move-object/from16 v0, v23

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 264
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v3, -0x1

    const/4 v4, -0x1

    invoke-virtual {v2, v3, v4}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    move-object/from16 v0, v23

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 266
    new-instance v18, Landroid/widget/TextView;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    move-object/from16 v0, v18

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 267
    .local v18, "pName":Landroid/widget/TextView;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/16 v5, 0xa

    const/16 v6, 0xa

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    move-object/from16 v0, v18

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 268
    const-string v2, "\u5b58\u50a8\u7a7a\u95f4"

    move-object/from16 v0, v18

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 269
    const/high16 v2, 0x41900000    # 18.0f

    move-object/from16 v0, v18

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 270
    const-string v2, "#000000"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    move-object/from16 v0, v18

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 271
    invoke-virtual/range {v18 .. v18}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 273
    new-instance v16, Landroid/widget/TextView;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    move-object/from16 v0, v16

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 274
    .local v16, "pDesc":Landroid/widget/TextView;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/16 v5, 0xa

    const/4 v6, 0x5

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->a(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    move-object/from16 v0, v16

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    const-string v2, "\u5b9e\u73b0\u5e94\u7528\u7a0b\u5e8f\u76f8\u5173\u6587\u4ef6\u7684\u7f13\u5b58\u4e0e\u53d6\u7528"

    move-object/from16 v0, v16

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 276
    move-object/from16 v0, v23

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 277
    move-object/from16 v0, v23

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 279
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 280
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->d:Landroid/widget/LinearLayout;

    move-object/from16 v0, v23

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 281
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f:Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 286
    new-instance v2, Landroid/widget/Button;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    .line 287
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    const/16 v3, 0x2712

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setId(I)V

    .line 288
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    move-object/from16 v0, p0

    iget v3, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->a:I

    int-to-double v3, v3

    const-wide v5, 0x3fd6666666666666L    # 0.35

    mul-double/2addr v3, v5

    double-to-int v3, v3

    move-object/from16 v0, p0

    iget v4, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->b:I

    int-to-double v4, v4

    const-wide v6, 0x3fbc28f5c28f5c29L    # 0.11

    mul-double/2addr v4, v6

    double-to-int v4, v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x14

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->b(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v20

    .line 289
    .local v20, "params":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v2, 0x3f800000    # 1.0f

    move-object/from16 v0, v20

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 290
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    move-object/from16 v0, v20

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 291
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/Button;->setPadding(IIII)V

    .line 292
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    const-string v3, "\u4e0d\u540c\u610f"

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 293
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    const-string v3, "#cecfcf"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 294
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextSize(F)V

    .line 295
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    invoke-direct/range {p0 .. p0}, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f()I

    move-result v3

    const-string v4, "#969696"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    const-string v5, "#ffffff"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v6, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v4, v3

    invoke-virtual {v6, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v3, v3

    invoke-virtual {v4, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v3, 0x1

    const-string v5, "#969696"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    new-instance v3, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const/4 v5, 0x1

    new-array v5, v5, [I

    const/4 v7, 0x0

    const v8, 0x10100a7

    aput v8, v5, v7

    invoke-virtual {v3, v5, v6}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v5, 0x1

    new-array v5, v5, [I

    const/4 v6, 0x0

    const v7, -0x101009e

    aput v7, v5, v6

    invoke-virtual {v3, v5, v4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 297
    new-instance v2, Landroid/widget/Button;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    .line 298
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    const/16 v3, 0x2713

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setId(I)V

    .line 299
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    move-object/from16 v0, p0

    iget v3, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->a:I

    int-to-double v3, v3

    const-wide v5, 0x3fd6666666666666L    # 0.35

    mul-double/2addr v3, v5

    double-to-int v3, v3

    move-object/from16 v0, p0

    iget v4, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->b:I

    int-to-double v4, v4

    const-wide v6, 0x3fbc28f5c28f5c29L    # 0.11

    mul-double/2addr v4, v6

    double-to-int v4, v4

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->b(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v21

    .line 300
    .local v21, "params2":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v2, 0x3f800000    # 1.0f

    move-object/from16 v0, v21

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 301
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    move-object/from16 v0, v21

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 302
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    const-string v3, "\u6210\u529f"

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 303
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/Button;->setPadding(IIII)V

    .line 304
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    const-string v3, "#FFFFFF"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 305
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextSize(F)V

    .line 306
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    invoke-direct/range {p0 .. p0}, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f()I

    move-result v3

    const-string v4, "#ff774e"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    const-string v5, "#ff774e"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v6, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v4, v3

    invoke-virtual {v6, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v3, v3

    invoke-virtual {v4, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    new-instance v3, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const/4 v5, 0x1

    new-array v5, v5, [I

    const/4 v7, 0x0

    const v8, 0x10100a7

    aput v8, v5, v7

    invoke-virtual {v3, v5, v6}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v5, 0x1

    new-array v5, v5, [I

    const/4 v6, 0x0

    const v7, -0x101009e

    aput v7, v5, v6

    invoke-virtual {v3, v5, v4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 307
    new-instance v12, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-direct {v12, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 308
    .local v12, "layoutlayout":Landroid/widget/LinearLayout;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    const/4 v3, -0x1

    move-object/from16 v0, p0

    iget v4, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->b:I

    int-to-double v4, v4

    const-wide v6, 0x3fcc28f5c28f5c29L    # 0.22

    mul-double/2addr v4, v6

    double-to-int v4, v4

    const/16 v5, 0x14

    const/4 v6, 0x5

    const/16 v7, 0x14

    const/4 v8, 0x3

    invoke-virtual/range {v2 .. v8}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->b(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 309
    const/4 v2, 0x0

    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 310
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 311
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 312
    move-object/from16 v0, p0

    invoke-virtual {v0, v12}, Lcom/bantuxiaomi/apiadapter/channel/check/w;->addView(Landroid/view/View;)V

    .line 314
    return-void
.end method

.method private b(Ljava/lang/String;)V
    .locals 1
    .param p1, "content"    # Ljava/lang/String;

    .prologue
    .line 321
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->h:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 322
    return-void
.end method

.method private c()Landroid/widget/Button;
    .locals 1

    .prologue
    .line 333
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    return-object v0
.end method

.method private c(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 325
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 326
    return-void
.end method

.method private d()Landroid/widget/Button;
    .locals 1

    .prologue
    .line 337
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    return-object v0
.end method

.method private d(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 329
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 330
    return-void
.end method

.method private e()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 341
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    const-string v1, "\u7528\u6237\u534f\u8bae\u548c\u9690\u79c1\u653f\u7b56"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 342
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 343
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->e:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 344
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->c:Landroid/widget/ScrollView;

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 345
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 346
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->k:Landroid/webkit/WebView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 348
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    const-string v1, "\u540c\u610f"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 349
    return-void
.end method

.method private f()I
    .locals 3

    .prologue
    .line 372
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v0, v1, Landroid/util/DisplayMetrics;->density:F

    .line 376
    .local v0, "scale":F
    const/high16 v1, 0x41b80000    # 23.0f

    mul-float/2addr v1, v0

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    float-to-int v1, v1

    return v1
.end method

.method private g()Landroid/graphics/drawable/Drawable;
    .locals 10

    .prologue
    const/4 v9, 0x0

    const/4 v8, 0x1

    .line 396
    invoke-direct {p0}, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f()I

    move-result v5

    .line 398
    .local v5, "roundRadius":I
    const-string v6, "#969696"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    .line 399
    .local v4, "pressedColor":I
    const-string v6, "#ffffff"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 401
    .local v1, "nomarlColor":I
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 402
    .local v3, "pressDrawable":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 403
    int-to-float v6, v5

    invoke-virtual {v3, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 405
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 406
    .local v2, "nomarlDrawable":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 407
    int-to-float v6, v5

    invoke-virtual {v2, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 408
    const-string v6, "#969696"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v2, v8, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 409
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 410
    .local v0, "drawable":Landroid/graphics/drawable/StateListDrawable;
    new-array v6, v8, [I

    const v7, 0x10100a7

    aput v7, v6, v9

    invoke-virtual {v0, v6, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 411
    new-array v6, v8, [I

    const v7, -0x101009e

    aput v7, v6, v9

    invoke-virtual {v0, v6, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 413
    return-object v0
.end method

.method private h()Landroid/graphics/drawable/Drawable;
    .locals 10

    .prologue
    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 418
    invoke-direct {p0}, Lcom/bantuxiaomi/apiadapter/channel/check/w;->f()I

    move-result v5

    .line 420
    .local v5, "roundRadius":I
    const-string v6, "#ff774e"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    .line 421
    .local v4, "pressedColor":I
    const-string v6, "#ff774e"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 423
    .local v1, "nomarlColor":I
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 424
    .local v3, "pressDrawable":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 425
    int-to-float v6, v5

    invoke-virtual {v3, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 427
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 428
    .local v2, "nomarlDrawable":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 429
    int-to-float v6, v5

    invoke-virtual {v2, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 431
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 432
    .local v0, "drawable":Landroid/graphics/drawable/StateListDrawable;
    new-array v6, v9, [I

    const v7, 0x10100a7

    aput v7, v6, v8

    invoke-virtual {v0, v6, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 433
    new-array v6, v9, [I

    const v7, -0x101009e

    aput v7, v6, v8

    invoke-virtual {v0, v6, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 435
    return-object v0
.end method


# virtual methods
.method public final a()Landroid/widget/LinearLayout$LayoutParams;
    .locals 7

    .prologue
    .line 353
    invoke-virtual {p0}, Lcom/bantuxiaomi/apiadapter/channel/check/w;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 355
    .local v0, "dm":Landroid/util/DisplayMetrics;
    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 357
    .local v2, "screenWidth":I
    iget v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 359
    .local v1, "screenHeight":I
    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->o:Landroid/content/Context;

    check-cast v3, Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->orientation:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    .line 360
    int-to-double v3, v2

    const-wide v5, 0x3feccccccccccccdL    # 0.9

    mul-double/2addr v3, v5

    double-to-int v3, v3

    iput v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->a:I

    .line 361
    int-to-double v3, v1

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v3, v5

    double-to-int v3, v3

    iput v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->b:I

    .line 368
    :goto_0
    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->n:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    iget v4, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->a:I

    iget v5, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->b:I

    invoke-virtual {v3, v4, v5}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->b(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    return-object v3

    .line 364
    :cond_0
    int-to-double v3, v2

    const-wide v5, 0x3fe3333333333333L    # 0.6

    mul-double/2addr v3, v5

    double-to-int v3, v3

    iput v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->a:I

    .line 365
    int-to-double v3, v1

    const-wide v5, 0x3feb333333333333L    # 0.85

    mul-double/2addr v3, v5

    double-to-int v3, v3

    iput v3, p0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->b:I

    goto :goto_0
.end method
