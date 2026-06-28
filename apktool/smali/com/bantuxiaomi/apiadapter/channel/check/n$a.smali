.class public final Lcom/bantuxiaomi/apiadapter/channel/check/n$a;
.super Ljava/lang/Object;
.source "ExitDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/n;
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

.field private e:Ljava/lang/String;

.field private f:Lcom/bantuxiaomi/apiadapter/channel/check/o;

.field private g:Lcom/bantuxiaomi/apiadapter/channel/check/n;

.field private h:Landroid/content/DialogInterface$OnClickListener;

.field private i:Landroid/content/DialogInterface$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->a:Landroid/content/Context;

    .line 37
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/n;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/n;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->g:Lcom/bantuxiaomi/apiadapter/channel/check/n;

    .line 38
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/o;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/o;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/o;

    .line 39
    return-void
.end method

.method static synthetic a(Lcom/bantuxiaomi/apiadapter/channel/check/n$a;)Landroid/content/DialogInterface$OnClickListener;
    .locals 1

    .prologue
    .line 31
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->h:Landroid/content/DialogInterface$OnClickListener;

    return-object v0
.end method

.method private a(I)Lcom/bantuxiaomi/apiadapter/channel/check/n$a;
    .locals 1
    .param p1, "title"    # I

    .prologue
    .line 42
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->a:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->b:Ljava/lang/String;

    .line 43
    return-object p0
.end method

.method private a(ILandroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/n$a;
    .locals 1
    .param p1, "positiveButtonText"    # I
    .param p2, "listener"    # Landroid/content/DialogInterface$OnClickListener;

    .prologue
    .line 57
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->a:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->c:Ljava/lang/String;

    .line 58
    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 59
    return-object p0
.end method

.method private b(ILandroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/n$a;
    .locals 1
    .param p1, "negativeButtonText"    # I
    .param p2, "listener"    # Landroid/content/DialogInterface$OnClickListener;

    .prologue
    .line 69
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->a:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->d:Ljava/lang/String;

    .line 70
    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->i:Landroid/content/DialogInterface$OnClickListener;

    .line 71
    return-object p0
.end method

.method static synthetic b(Lcom/bantuxiaomi/apiadapter/channel/check/n$a;)Lcom/bantuxiaomi/apiadapter/channel/check/n;
    .locals 1

    .prologue
    .line 29
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->g:Lcom/bantuxiaomi/apiadapter/channel/check/n;

    return-object v0
.end method

.method static synthetic c(Lcom/bantuxiaomi/apiadapter/channel/check/n$a;)Landroid/content/DialogInterface$OnClickListener;
    .locals 1

    .prologue
    .line 33
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->i:Landroid/content/DialogInterface$OnClickListener;

    return-object v0
.end method


# virtual methods
.method public final a(Landroid/content/DialogInterface$OnCancelListener;)Lcom/bantuxiaomi/apiadapter/channel/check/n$a;
    .locals 1
    .param p1, "listener"    # Landroid/content/DialogInterface$OnCancelListener;

    .prologue
    .line 81
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->g:Lcom/bantuxiaomi/apiadapter/channel/check/n;

    invoke-virtual {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/n;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 82
    return-object p0
.end method

.method public final a(Ljava/lang/String;)Lcom/bantuxiaomi/apiadapter/channel/check/n$a;
    .locals 0
    .param p1, "title"    # Ljava/lang/String;

    .prologue
    .line 47
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->b:Ljava/lang/String;

    .line 48
    return-object p0
.end method

.method public final a(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/n$a;
    .locals 0
    .param p1, "positiveButtonText"    # Ljava/lang/String;
    .param p2, "listener"    # Landroid/content/DialogInterface$OnClickListener;

    .prologue
    .line 63
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->c:Ljava/lang/String;

    .line 64
    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 65
    return-object p0
.end method

.method public final a()Lcom/bantuxiaomi/apiadapter/channel/check/n;
    .locals 3

    .prologue
    .line 87
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/o;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->b:Ljava/lang/String;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 88
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/o;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->c:Ljava/lang/String;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 89
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/o;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a(Ljava/lang/String;)V

    .line 90
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/o;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->c:Landroid/widget/Button;

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/n$a$1;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/n$a$1;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/n$a;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 98
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/o;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/n$a$2;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/n$a$2;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/n$a;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 107
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/o;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->d:Ljava/lang/String;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/o;->b:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 108
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->g:Lcom/bantuxiaomi/apiadapter/channel/check/n;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/o;

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/o;

    invoke-virtual {v2}, Lcom/bantuxiaomi/apiadapter/channel/check/o;->a()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/n;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->g:Lcom/bantuxiaomi/apiadapter/channel/check/n;

    return-object v0
.end method

.method public final b(Ljava/lang/String;)Lcom/bantuxiaomi/apiadapter/channel/check/n$a;
    .locals 0
    .param p1, "info"    # Ljava/lang/String;

    .prologue
    .line 52
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->e:Ljava/lang/String;

    .line 53
    return-object p0
.end method

.method public final b(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/n$a;
    .locals 0
    .param p1, "negativeButtonText"    # Ljava/lang/String;
    .param p2, "listener"    # Landroid/content/DialogInterface$OnClickListener;

    .prologue
    .line 75
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->d:Ljava/lang/String;

    .line 76
    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/n$a;->i:Landroid/content/DialogInterface$OnClickListener;

    .line 77
    return-object p0
.end method
