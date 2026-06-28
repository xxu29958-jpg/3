.class public final Lcom/bantuxiaomi/apiadapter/channel/check/z;
.super Ljava/lang/Object;
.source "ToolBar.java"


# static fields
.field private static c:Lcom/bantuxiaomi/apiadapter/channel/check/z;


# instance fields
.field a:F

.field b:F

.field private final d:Ljava/lang/String;

.field private e:Landroid/app/Activity;

.field private f:Landroid/widget/LinearLayout;

.field private g:Landroid/view/WindowManager$LayoutParams;

.field private h:Landroid/view/WindowManager;

.field private i:Z

.field private j:Lcom/bantuxiaomi/apiadapter/channel/check/a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 27
    const/4 v0, 0x0

    sput-object v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->c:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    const-string v0, "quicksdk ToolBar"

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->d:Ljava/lang/String;

    .line 34
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->i:Z

    .line 40
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->e:Landroid/app/Activity;

    .line 41
    return-void
.end method

.method static synthetic a(Lcom/bantuxiaomi/apiadapter/channel/check/z;)Landroid/view/WindowManager$LayoutParams;
    .locals 1

    .prologue
    .line 32
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->g:Landroid/view/WindowManager$LayoutParams;

    return-object v0
.end method

.method public static a()V
    .locals 3

    .prologue
    .line 51
    sget-object v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->c:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    if-eqz v0, :cond_0

    .line 52
    sget-object v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->c:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    iget-boolean v1, v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->i:Z

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->f:Landroid/widget/LinearLayout;

    if-nez v1, :cond_1

    const-string v0, "quicksdk ToolBar"

    const-string v1, "mFloatLayout is null,maybe should restart application"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    :cond_0
    :goto_0
    return-void

    .line 52
    :cond_1
    :try_start_0
    iget-object v1, v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->h:Landroid/view/WindowManager;

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->f:Landroid/widget/LinearLayout;

    invoke-interface {v1, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->i:Z

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_1
.end method

.method public static a(Landroid/app/Activity;)V
    .locals 1
    .param p0, "activity"    # Landroid/app/Activity;

    .prologue
    .line 44
    sget-object v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->c:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    if-nez v0, :cond_0

    .line 45
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;

    invoke-direct {v0, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/z;-><init>(Landroid/app/Activity;)V

    .line 46
    sput-object v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->c:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    invoke-direct {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->d()V

    .line 48
    :cond_0
    return-void
.end method

.method static synthetic a(Lcom/bantuxiaomi/apiadapter/channel/check/z;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 206
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->e:Landroid/app/Activity;

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/z$4;

    invoke-direct {v1, p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/z$4;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/z;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 2
    .param p1, "str"    # Ljava/lang/String;

    .prologue
    .line 207
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->e:Landroid/app/Activity;

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/z$4;

    invoke-direct {v1, p0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/z$4;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/z;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 214
    return-void
.end method

.method static synthetic b(Lcom/bantuxiaomi/apiadapter/channel/check/z;)Landroid/view/WindowManager;
    .locals 1

    .prologue
    .line 33
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->h:Landroid/view/WindowManager;

    return-object v0
.end method

.method public static b()V
    .locals 4

    .prologue
    .line 57
    sget-object v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->c:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    if-eqz v0, :cond_1

    .line 58
    sget-object v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->c:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    iget-boolean v1, v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->i:Z

    if-nez v1, :cond_1

    iget-object v1, v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->h:Landroid/view/WindowManager;

    if-eqz v1, :cond_0

    invoke-direct {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->d()V

    :cond_0
    iget-object v1, v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->f:Landroid/widget/LinearLayout;

    if-nez v1, :cond_2

    const-string v0, "quicksdk ToolBar"

    const-string v1, "mFloatLayout is null,maybe should restart application"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    :cond_1
    :goto_0
    return-void

    .line 58
    :cond_2
    :try_start_0
    iget-object v1, v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->h:Landroid/view/WindowManager;

    iget-object v2, v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->f:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->g:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v1, v2, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->i:Z

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_1
.end method

.method static synthetic c(Lcom/bantuxiaomi/apiadapter/channel/check/z;)Landroid/widget/LinearLayout;
    .locals 1

    .prologue
    .line 31
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->f:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public static c()V
    .locals 1

    .prologue
    .line 63
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->a()V

    .line 64
    const/4 v0, 0x0

    sput-object v0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->c:Lcom/bantuxiaomi/apiadapter/channel/check/z;

    .line 65
    return-void
.end method

.method private d()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    const/4 v3, -0x2

    .line 69
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v1}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->g:Landroid/view/WindowManager$LayoutParams;

    .line 70
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->e:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v1

    const-string v2, "window"

    invoke-virtual {v1, v2}, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    iput-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->h:Landroid/view/WindowManager;

    .line 71
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_0

    .line 72
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->g:Landroid/view/WindowManager$LayoutParams;

    const/16 v2, 0x7f6

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 76
    :goto_0
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->g:Landroid/view/WindowManager$LayoutParams;

    const/4 v2, 0x1

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 77
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->g:Landroid/view/WindowManager$LayoutParams;

    const/16 v2, 0x8

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 78
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->g:Landroid/view/WindowManager$LayoutParams;

    const/16 v2, 0x33

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 79
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->g:Landroid/view/WindowManager$LayoutParams;

    iput v4, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 80
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->g:Landroid/view/WindowManager$LayoutParams;

    iput v4, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 81
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->g:Landroid/view/WindowManager$LayoutParams;

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 82
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->g:Landroid/view/WindowManager$LayoutParams;

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 84
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->e:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->f:Landroid/widget/LinearLayout;

    .line 85
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->f:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->f:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 87
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/aa;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->e:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/aa;-><init>(Landroid/content/Context;)V

    .line 88
    .local v0, "mFloatView":Landroid/widget/Button;
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->f:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 89
    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/z$1;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/z$1;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/z;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 116
    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/z$2;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/z$2;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/z;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 124
    return-void

    .line 74
    .end local v0    # "mFloatView":Landroid/widget/Button;
    :cond_0
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->g:Landroid/view/WindowManager$LayoutParams;

    const/16 v2, 0x7d3

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_0
.end method

.method static synthetic d(Lcom/bantuxiaomi/apiadapter/channel/check/z;)V
    .locals 2

    .prologue
    .line 127
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->j:Lcom/bantuxiaomi/apiadapter/channel/check/a;

    if-nez v0, :cond_0

    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/a;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->e:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/a;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->j:Lcom/bantuxiaomi/apiadapter/channel/check/a;

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->j:Lcom/bantuxiaomi/apiadapter/channel/check/a;

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/z$3;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/z$3;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/z;)V

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/a;->a(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->j:Lcom/bantuxiaomi/apiadapter/channel/check/a;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/a;->show()V

    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->j:Lcom/bantuxiaomi/apiadapter/channel/check/a;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/a;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->j:Lcom/bantuxiaomi/apiadapter/channel/check/a;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/a;->show()V

    :cond_1
    return-void
.end method

.method static synthetic e(Lcom/bantuxiaomi/apiadapter/channel/check/z;)Landroid/app/Activity;
    .locals 1

    .prologue
    .line 30
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->e:Landroid/app/Activity;

    return-object v0
.end method

.method private e()V
    .locals 2

    .prologue
    .line 128
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->j:Lcom/bantuxiaomi/apiadapter/channel/check/a;

    if-nez v0, :cond_0

    .line 129
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/a;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->e:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/a;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->j:Lcom/bantuxiaomi/apiadapter/channel/check/a;

    .line 130
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->j:Lcom/bantuxiaomi/apiadapter/channel/check/a;

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/z$3;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/z$3;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/z;)V

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/a;->a(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 163
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->j:Lcom/bantuxiaomi/apiadapter/channel/check/a;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/a;->show()V

    .line 165
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->j:Lcom/bantuxiaomi/apiadapter/channel/check/a;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/a;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 166
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->j:Lcom/bantuxiaomi/apiadapter/channel/check/a;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/a;->show()V

    .line 168
    :cond_1
    return-void
.end method

.method private f()V
    .locals 2

    .prologue
    .line 171
    iget-boolean v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->i:Z

    if-eqz v0, :cond_0

    .line 173
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->f:Landroid/widget/LinearLayout;

    if-nez v0, :cond_1

    .line 174
    const-string v0, "quicksdk ToolBar"

    const-string v1, "mFloatLayout is null,maybe should restart application"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    :cond_0
    :goto_0
    return-void

    .line 179
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->h:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->f:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 182
    :goto_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->i:Z

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method private g()V
    .locals 3

    .prologue
    .line 187
    iget-boolean v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->i:Z

    if-nez v0, :cond_1

    .line 189
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->h:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    .line 190
    invoke-direct {p0}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->d()V

    .line 193
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->f:Landroid/widget/LinearLayout;

    if-nez v0, :cond_2

    .line 194
    const-string v0, "quicksdk ToolBar"

    const-string v1, "mFloatLayout is null,maybe should restart application"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    :cond_1
    :goto_0
    return-void

    .line 199
    :cond_2
    :try_start_0
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->h:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->f:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->g:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 202
    :goto_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/z;->i:Z

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_1
.end method
