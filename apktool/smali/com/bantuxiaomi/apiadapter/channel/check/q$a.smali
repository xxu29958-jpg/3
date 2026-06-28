.class public final Lcom/bantuxiaomi/apiadapter/channel/check/q$a;
.super Ljava/lang/Object;
.source "LoginDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Lcom/bantuxiaomi/apiadapter/channel/check/r;

.field private f:Lcom/bantuxiaomi/apiadapter/channel/check/q;

.field private g:Landroid/content/DialogInterface$OnClickListener;

.field private h:Landroid/content/DialogInterface$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->a:Landroid/content/Context;

    .line 36
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/q;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/q;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/q;

    .line 37
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/r;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/r;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->e:Lcom/bantuxiaomi/apiadapter/channel/check/r;

    .line 38
    return-void
.end method

.method static synthetic a(Lcom/bantuxiaomi/apiadapter/channel/check/q$a;)Landroid/content/Context;
    .locals 1

    .prologue
    .line 18
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->a:Landroid/content/Context;

    return-object v0
.end method

.method private a(I)Lcom/bantuxiaomi/apiadapter/channel/check/q$a;
    .locals 1
    .param p1, "title"    # I

    .prologue
    .line 41
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->a:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->b:Ljava/lang/String;

    .line 42
    return-object p0
.end method

.method private a(ILandroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/q$a;
    .locals 1
    .param p1, "positiveButtonText"    # I
    .param p2, "listener"    # Landroid/content/DialogInterface$OnClickListener;

    .prologue
    .line 51
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->a:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->c:Ljava/lang/String;

    .line 52
    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->g:Landroid/content/DialogInterface$OnClickListener;

    .line 53
    return-object p0
.end method

.method private b(ILandroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/q$a;
    .locals 1
    .param p1, "negativeButtonText"    # I
    .param p2, "listener"    # Landroid/content/DialogInterface$OnClickListener;

    .prologue
    .line 63
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->a:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->d:Ljava/lang/String;

    .line 64
    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 65
    return-object p0
.end method

.method static synthetic b(Lcom/bantuxiaomi/apiadapter/channel/check/q$a;)Lcom/bantuxiaomi/apiadapter/channel/check/r;
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->e:Lcom/bantuxiaomi/apiadapter/channel/check/r;

    return-object v0
.end method

.method static synthetic c(Lcom/bantuxiaomi/apiadapter/channel/check/q$a;)Landroid/content/DialogInterface$OnClickListener;
    .locals 1

    .prologue
    .line 30
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->g:Landroid/content/DialogInterface$OnClickListener;

    return-object v0
.end method

.method static synthetic d(Lcom/bantuxiaomi/apiadapter/channel/check/q$a;)Lcom/bantuxiaomi/apiadapter/channel/check/q;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/q;

    return-object v0
.end method

.method static synthetic e(Lcom/bantuxiaomi/apiadapter/channel/check/q$a;)Landroid/content/DialogInterface$OnClickListener;
    .locals 1

    .prologue
    .line 32
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->h:Landroid/content/DialogInterface$OnClickListener;

    return-object v0
.end method


# virtual methods
.method public final a(Landroid/content/DialogInterface$OnCancelListener;)Lcom/bantuxiaomi/apiadapter/channel/check/q$a;
    .locals 1
    .param p1, "listener"    # Landroid/content/DialogInterface$OnCancelListener;

    .prologue
    .line 75
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/q;

    invoke-virtual {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/q;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 76
    return-object p0
.end method

.method public final a(Ljava/lang/String;)Lcom/bantuxiaomi/apiadapter/channel/check/q$a;
    .locals 0
    .param p1, "title"    # Ljava/lang/String;

    .prologue
    .line 46
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->b:Ljava/lang/String;

    .line 47
    return-object p0
.end method

.method public final a(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/q$a;
    .locals 0
    .param p1, "positiveButtonText"    # Ljava/lang/String;
    .param p2, "listener"    # Landroid/content/DialogInterface$OnClickListener;

    .prologue
    .line 57
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->c:Ljava/lang/String;

    .line 58
    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->g:Landroid/content/DialogInterface$OnClickListener;

    .line 59
    return-object p0
.end method

.method public final a()Lcom/bantuxiaomi/apiadapter/channel/check/q;
    .locals 3

    .prologue
    .line 81
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->e:Lcom/bantuxiaomi/apiadapter/channel/check/r;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->b:Ljava/lang/String;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->a:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 82
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->e:Lcom/bantuxiaomi/apiadapter/channel/check/r;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->c:Ljava/lang/String;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 83
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->e:Lcom/bantuxiaomi/apiadapter/channel/check/r;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->d:Landroid/widget/Button;

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$1;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$1;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/q$a;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->e:Lcom/bantuxiaomi/apiadapter/channel/check/r;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$2;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$2;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/q$a;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->e:Lcom/bantuxiaomi/apiadapter/channel/check/r;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/r;->a()Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a$3;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/q$a;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->e:Lcom/bantuxiaomi/apiadapter/channel/check/r;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->d:Ljava/lang/String;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/r;->c:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 117
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/q;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->e:Lcom/bantuxiaomi/apiadapter/channel/check/r;

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->e:Lcom/bantuxiaomi/apiadapter/channel/check/r;

    invoke-virtual {v2}, Lcom/bantuxiaomi/apiadapter/channel/check/r;->b()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/q;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/q;

    return-object v0
.end method

.method public final b(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/q$a;
    .locals 0
    .param p1, "negativeButtonText"    # Ljava/lang/String;
    .param p2, "listener"    # Landroid/content/DialogInterface$OnClickListener;

    .prologue
    .line 69
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->d:Ljava/lang/String;

    .line 70
    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 71
    return-object p0
.end method
