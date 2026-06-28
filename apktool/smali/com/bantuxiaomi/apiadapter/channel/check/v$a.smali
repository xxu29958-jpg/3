.class public final Lcom/bantuxiaomi/apiadapter/channel/check/v$a;
.super Ljava/lang/Object;
.source "PrivaceDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/v;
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

.field private e:Lcom/bantuxiaomi/apiadapter/channel/check/w;

.field private f:Lcom/bantuxiaomi/apiadapter/channel/check/v;

.field private g:Landroid/content/DialogInterface$OnClickListener;

.field private h:Landroid/content/DialogInterface$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->a:Landroid/content/Context;

    .line 35
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/v;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/v;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/v;

    .line 36
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/w;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->e:Lcom/bantuxiaomi/apiadapter/channel/check/w;

    .line 37
    return-void
.end method

.method private a(I)Lcom/bantuxiaomi/apiadapter/channel/check/v$a;
    .locals 1
    .param p1, "title"    # I

    .prologue
    .line 40
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->a:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->b:Ljava/lang/String;

    .line 41
    return-object p0
.end method

.method private a(ILandroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/v$a;
    .locals 1
    .param p1, "positiveButtonText"    # I
    .param p2, "listener"    # Landroid/content/DialogInterface$OnClickListener;

    .prologue
    .line 50
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->a:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->c:Ljava/lang/String;

    .line 51
    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->g:Landroid/content/DialogInterface$OnClickListener;

    .line 52
    return-object p0
.end method

.method private a(Landroid/content/DialogInterface$OnCancelListener;)Lcom/bantuxiaomi/apiadapter/channel/check/v$a;
    .locals 1
    .param p1, "listener"    # Landroid/content/DialogInterface$OnCancelListener;

    .prologue
    .line 74
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/v;

    invoke-virtual {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/v;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 75
    return-object p0
.end method

.method static synthetic a(Lcom/bantuxiaomi/apiadapter/channel/check/v$a;)Lcom/bantuxiaomi/apiadapter/channel/check/w;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->e:Lcom/bantuxiaomi/apiadapter/channel/check/w;

    return-object v0
.end method

.method static synthetic b(Lcom/bantuxiaomi/apiadapter/channel/check/v$a;)Landroid/content/DialogInterface$OnClickListener;
    .locals 1

    .prologue
    .line 29
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->g:Landroid/content/DialogInterface$OnClickListener;

    return-object v0
.end method

.method private b(ILandroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/v$a;
    .locals 1
    .param p1, "negativeButtonText"    # I
    .param p2, "listener"    # Landroid/content/DialogInterface$OnClickListener;

    .prologue
    .line 62
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->a:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->d:Ljava/lang/String;

    .line 63
    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 64
    return-object p0
.end method

.method static synthetic c(Lcom/bantuxiaomi/apiadapter/channel/check/v$a;)Lcom/bantuxiaomi/apiadapter/channel/check/v;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/v;

    return-object v0
.end method

.method static synthetic d(Lcom/bantuxiaomi/apiadapter/channel/check/v$a;)Landroid/content/DialogInterface$OnClickListener;
    .locals 1

    .prologue
    .line 31
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->h:Landroid/content/DialogInterface$OnClickListener;

    return-object v0
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Lcom/bantuxiaomi/apiadapter/channel/check/v$a;
    .locals 0
    .param p1, "title"    # Ljava/lang/String;

    .prologue
    .line 45
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->b:Ljava/lang/String;

    .line 46
    return-object p0
.end method

.method public final a(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/v$a;
    .locals 0
    .param p1, "positiveButtonText"    # Ljava/lang/String;
    .param p2, "listener"    # Landroid/content/DialogInterface$OnClickListener;

    .prologue
    .line 56
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->c:Ljava/lang/String;

    .line 57
    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->g:Landroid/content/DialogInterface$OnClickListener;

    .line 58
    return-object p0
.end method

.method public final a()Lcom/bantuxiaomi/apiadapter/channel/check/v;
    .locals 3

    .prologue
    .line 80
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->e:Lcom/bantuxiaomi/apiadapter/channel/check/w;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->b:Ljava/lang/String;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->g:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 81
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->e:Lcom/bantuxiaomi/apiadapter/channel/check/w;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->c:Ljava/lang/String;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 82
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->e:Lcom/bantuxiaomi/apiadapter/channel/check/w;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->j:Landroid/widget/Button;

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/v$a$1;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/v$a$1;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/v$a;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 94
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->e:Lcom/bantuxiaomi/apiadapter/channel/check/w;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/v$a$2;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/v$a$2;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/v$a;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->e:Lcom/bantuxiaomi/apiadapter/channel/check/w;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->d:Ljava/lang/String;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/w;->i:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 106
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/v;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->e:Lcom/bantuxiaomi/apiadapter/channel/check/w;

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->e:Lcom/bantuxiaomi/apiadapter/channel/check/w;

    invoke-virtual {v2}, Lcom/bantuxiaomi/apiadapter/channel/check/w;->a()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/v;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/v;

    return-object v0
.end method

.method public final b(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/v$a;
    .locals 0
    .param p1, "negativeButtonText"    # Ljava/lang/String;
    .param p2, "listener"    # Landroid/content/DialogInterface$OnClickListener;

    .prologue
    .line 68
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->d:Ljava/lang/String;

    .line 69
    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/v$a;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 70
    return-object p0
.end method
