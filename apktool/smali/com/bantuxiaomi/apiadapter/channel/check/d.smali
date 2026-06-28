.class Lcom/bantuxiaomi/apiadapter/channel/check/d;
.super Landroid/widget/Button;
.source "ToolBarButton.java"


# instance fields
.field private a:Landroid/graphics/drawable/GradientDrawable;

.field private b:Ljava/lang/String;

.field private c:I

.field private d:Ljava/lang/String;

.field private e:I

.field private f:I

.field private g:I

.field private h:Ljava/lang/String;

.field private i:I

.field private j:Ljava/lang/String;

.field private k:I

.field private l:F

.field private m:I

.field private n:Ljava/lang/Boolean;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v1, 0x0

    .line 49
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 34
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->b:Ljava/lang/String;

    .line 35
    iput v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->c:I

    .line 36
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->d:Ljava/lang/String;

    .line 37
    iput v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->e:I

    .line 38
    iput v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->f:I

    .line 39
    iput v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->g:I

    .line 40
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->h:Ljava/lang/String;

    .line 41
    iput v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->i:I

    .line 42
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->j:Ljava/lang/String;

    .line 43
    iput v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->k:I

    .line 44
    const/high16 v0, 0x41000000    # 8.0f

    iput v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->l:F

    .line 45
    iput v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->m:I

    .line 46
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->n:Ljava/lang/Boolean;

    .line 50
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->n:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_0

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :goto_0
    const/16 v0, 0x11

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setGravity(I)V

    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/d$1;

    invoke-direct {v0, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/d$1;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/d;)V

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 51
    return-void

    .line 50
    :cond_1
    invoke-virtual {p0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundColor(I)V

    goto :goto_0
.end method

.method private constructor <init>(Landroid/content/Context;B)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 54
    invoke-direct {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;-><init>(Landroid/content/Context;)V

    .line 55
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;C)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 58
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;-><init>(Landroid/content/Context;B)V

    .line 59
    return-void
.end method

.method private a()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 63
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->n:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 64
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_0

    .line 65
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    .line 67
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 72
    :goto_0
    const/16 v0, 0x11

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setGravity(I)V

    .line 74
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/d$1;

    invoke-direct {v0, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/d$1;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/d;)V

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 83
    return-void

    .line 69
    :cond_1
    invoke-virtual {p0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundColor(I)V

    goto :goto_0
.end method

.method static synthetic a(Lcom/bantuxiaomi/apiadapter/channel/check/d;I)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 85
    const-string v0, "quicksdk button"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "state:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p1, :cond_3

    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->e:I

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->n:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_0

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->e:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :cond_1
    :goto_0
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->k:I

    if-eqz v0, :cond_a

    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->k:I

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setTextColor(I)V

    :cond_2
    :goto_1
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->g:I

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->g:I

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundResource(I)V

    :cond_3
    const/4 v0, 0x1

    if-ne p1, v0, :cond_5

    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->c:I

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->b:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->n:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_4

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    :cond_4
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :goto_2
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->i:I

    if-nez v0, :cond_12

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->h:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/high16 v0, -0x1000000

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setTextColor(I)V

    :goto_3
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->f:I

    if-eqz v0, :cond_5

    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->f:I

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundResource(I)V

    :cond_5
    return-void

    :cond_6
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->e:I

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundColor(I)V

    goto :goto_0

    :cond_7
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->d:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->n:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_8

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    :cond_8
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->d:Ljava/lang/String;

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto/16 :goto_0

    :cond_9
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->d:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundColor(I)V

    goto/16 :goto_0

    :cond_a
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->j:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->j:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setTextColor(I)V

    goto/16 :goto_1

    :cond_b
    invoke-virtual {p0, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundColor(I)V

    goto :goto_2

    :cond_c
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->c:I

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->n:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_d

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    :cond_d
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->c:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto/16 :goto_2

    :cond_e
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->c:I

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundColor(I)V

    goto/16 :goto_2

    :cond_f
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->n:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_10

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    :cond_10
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->b:Ljava/lang/String;

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto/16 :goto_2

    :cond_11
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundColor(I)V

    goto/16 :goto_2

    :cond_12
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->i:I

    if-eqz v0, :cond_13

    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->i:I

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setTextColor(I)V

    goto/16 :goto_3

    :cond_13
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->h:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setTextColor(I)V

    goto/16 :goto_3
.end method

.method private h(I)V
    .locals 4
    .param p1, "state"    # I

    .prologue
    const/4 v3, 0x0

    .line 86
    const-string v0, "quicksdk button"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "state:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    if-nez p1, :cond_3

    .line 89
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->e:I

    if-eqz v0, :cond_7

    .line 91
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->n:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 92
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_0

    .line 93
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    .line 95
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->e:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 110
    :cond_1
    :goto_0
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->k:I

    if-eqz v0, :cond_a

    .line 111
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->k:I

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setTextColor(I)V

    .line 116
    :cond_2
    :goto_1
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->g:I

    if-eqz v0, :cond_3

    .line 117
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->g:I

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundResource(I)V

    .line 120
    :cond_3
    const/4 v0, 0x1

    if-ne p1, v0, :cond_5

    .line 122
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->c:I

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->b:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 124
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->n:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 125
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_4

    .line 126
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    .line 128
    :cond_4
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 152
    :goto_2
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->i:I

    if-nez v0, :cond_12

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->h:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 153
    const/high16 v0, -0x1000000

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setTextColor(I)V

    .line 159
    :goto_3
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->f:I

    if-eqz v0, :cond_5

    .line 160
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->f:I

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundResource(I)V

    .line 163
    :cond_5
    return-void

    .line 97
    :cond_6
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->e:I

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundColor(I)V

    goto :goto_0

    .line 99
    :cond_7
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->d:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 100
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->n:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 101
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_8

    .line 102
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    .line 104
    :cond_8
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->d:Ljava/lang/String;

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto/16 :goto_0

    .line 106
    :cond_9
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->d:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundColor(I)V

    goto/16 :goto_0

    .line 112
    :cond_a
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->j:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 113
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->j:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setTextColor(I)V

    goto/16 :goto_1

    .line 130
    :cond_b
    invoke-virtual {p0, v3}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundColor(I)V

    goto :goto_2

    .line 132
    :cond_c
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->c:I

    if-eqz v0, :cond_f

    .line 133
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->n:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 134
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_d

    .line 135
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    .line 137
    :cond_d
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->c:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto/16 :goto_2

    .line 139
    :cond_e
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->c:I

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundColor(I)V

    goto/16 :goto_2

    .line 142
    :cond_f
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->n:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 143
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_10

    .line 144
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    .line 146
    :cond_10
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->b:Ljava/lang/String;

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto/16 :goto_2

    .line 148
    :cond_11
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundColor(I)V

    goto/16 :goto_2

    .line 154
    :cond_12
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->i:I

    if-eqz v0, :cond_13

    .line 155
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->i:I

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setTextColor(I)V

    goto/16 :goto_3

    .line 157
    :cond_13
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->h:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setTextColor(I)V

    goto/16 :goto_3
.end method


# virtual methods
.method public a(F)V
    .locals 1
    .param p1, "radius"    # F

    .prologue
    .line 261
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_0

    .line 262
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    .line 264
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 265
    return-void
.end method

.method public a(I)V
    .locals 2
    .param p1, "backColor"    # I

    .prologue
    const/4 v1, 0x0

    .line 197
    iput p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->c:I

    .line 198
    iget v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->c:I

    if-nez v0, :cond_2

    .line 199
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->n:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 200
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_0

    .line 201
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    .line 203
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 217
    :goto_0
    return-void

    .line 205
    :cond_1
    invoke-virtual {p0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundColor(I)V

    goto :goto_0

    .line 208
    :cond_2
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->n:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 209
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_3

    .line 210
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    .line 212
    :cond_3
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto :goto_0

    .line 214
    :cond_4
    invoke-virtual {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundColor(I)V

    goto :goto_0
.end method

.method public a(Ljava/lang/Boolean;)V
    .locals 2
    .param p1, "fillet"    # Ljava/lang/Boolean;

    .prologue
    .line 315
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->n:Ljava/lang/Boolean;

    .line 316
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 317
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_0

    .line 318
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    .line 321
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->m:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 322
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->l:F

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 323
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 325
    :cond_1
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 2
    .param p1, "backColor"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x0

    .line 170
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->b:Ljava/lang/String;

    .line 171
    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 172
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->n:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 173
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_0

    .line 174
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    .line 176
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 190
    :goto_0
    return-void

    .line 178
    :cond_1
    invoke-virtual {p0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundColor(I)V

    goto :goto_0

    .line 181
    :cond_2
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->n:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 182
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_3

    .line 183
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    .line 185
    :cond_3
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->a:Landroid/graphics/drawable/GradientDrawable;

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto :goto_0

    .line 187
    :cond_4
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundColor(I)V

    goto :goto_0
.end method

.method public b(I)V
    .locals 0
    .param p1, "backColorSelected"    # I

    .prologue
    .line 224
    iput p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->e:I

    .line 225
    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 0
    .param p1, "backColorSelected"    # Ljava/lang/String;

    .prologue
    .line 232
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->d:Ljava/lang/String;

    .line 233
    return-void
.end method

.method public c(I)V
    .locals 0
    .param p1, "backGroundImage"    # I

    .prologue
    .line 242
    iput p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->f:I

    .line 243
    if-eqz p1, :cond_0

    .line 244
    invoke-virtual {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setBackgroundResource(I)V

    .line 246
    :cond_0
    return-void
.end method

.method public c(Ljava/lang/String;)V
    .locals 1
    .param p1, "textColor"    # Ljava/lang/String;

    .prologue
    .line 272
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->h:Ljava/lang/String;

    .line 273
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setTextColor(I)V

    .line 274
    return-void
.end method

.method public d(I)V
    .locals 0
    .param p1, "backGroundImageSeleted"    # I

    .prologue
    .line 253
    iput p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->g:I

    .line 254
    return-void
.end method

.method public d(Ljava/lang/String;)V
    .locals 0
    .param p1, "textColor"    # Ljava/lang/String;

    .prologue
    .line 290
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->j:Ljava/lang/String;

    .line 291
    return-void
.end method

.method public e(I)V
    .locals 0
    .param p1, "textColor"    # I

    .prologue
    .line 281
    iput p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->i:I

    .line 282
    invoke-virtual {p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/d;->setTextColor(I)V

    .line 283
    return-void
.end method

.method public f(I)V
    .locals 0
    .param p1, "textColor"    # I

    .prologue
    .line 298
    iput p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->k:I

    .line 299
    return-void
.end method

.method public g(I)V
    .locals 0
    .param p1, "shape"    # I

    .prologue
    .line 306
    iput p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/d;->m:I

    .line 307
    return-void
.end method
