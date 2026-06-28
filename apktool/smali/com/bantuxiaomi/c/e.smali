.class public final Lcom/bantuxiaomi/c/e;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Lcom/bantuxiaomi/c/c;


# instance fields
.field public a:Ljava/lang/String;

.field private b:I

.field private c:I

.field private d:Landroid/app/Activity;

.field private e:Landroid/app/ProgressDialog;

.field private f:Lcom/bantuxiaomi/c/a;

.field private g:Ljava/lang/String;

.field private h:Z

.field private i:Ljava/lang/String;

.field private j:Lcom/bantuxiaomi/c/d;


# direct methods
.method private constructor <init>(Landroid/app/Activity;)V
    .locals 5
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput v4, p0, Lcom/bantuxiaomi/c/e;->b:I

    .line 20
    iput v4, p0, Lcom/bantuxiaomi/c/e;->c:I

    .line 26
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/c/e;->g:Ljava/lang/String;

    .line 27
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/c/e;->a:Ljava/lang/String;

    .line 28
    iput-boolean v3, p0, Lcom/bantuxiaomi/c/e;->h:Z

    .line 29
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/c/e;->i:Ljava/lang/String;

    .line 34
    iput-object p1, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    .line 35
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    invoke-static {v0}, Lcom/bantuxiaomi/c/b;->a(Landroid/app/Activity;)I

    move-result v0

    iput v0, p0, Lcom/bantuxiaomi/c/e;->b:I

    new-instance v0, Lcom/bantuxiaomi/c/d;

    invoke-direct {v0, p0}, Lcom/bantuxiaomi/c/d;-><init>(Lcom/bantuxiaomi/c/e;)V

    iput-object v0, p0, Lcom/bantuxiaomi/c/e;->j:Lcom/bantuxiaomi/c/d;

    new-instance v0, Lcom/bantuxiaomi/c/a;

    iget-object v1, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    iget-object v2, p0, Lcom/bantuxiaomi/c/e;->j:Lcom/bantuxiaomi/c/d;

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/c/a;-><init>(Landroid/app/Activity;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/bantuxiaomi/c/e;->f:Lcom/bantuxiaomi/c/a;

    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    new-instance v1, Lcom/bantuxiaomi/c/e$1;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/c/e$1;-><init>(Lcom/bantuxiaomi/c/e;)V

    new-instance v2, Landroid/app/ProgressDialog;

    invoke-direct {v2, v0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    const-string v0, "\u6b63\u5728\u4e0b\u8f7d\u66f4\u65b0"

    invoke-virtual {v2, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v3}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    invoke-virtual {v2, v4}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    const/16 v0, 0x64

    invoke-virtual {v2, v0}, Landroid/app/ProgressDialog;->setMax(I)V

    invoke-virtual {v2, v3}, Landroid/app/ProgressDialog;->setProgress(I)V

    const-string v0, "%1d MB/%2d MB"

    invoke-virtual {v2, v0}, Landroid/app/ProgressDialog;->setProgressNumberFormat(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    const/4 v0, -0x2

    const-string v3, "\u53d6\u6d88"

    invoke-virtual {v2, v0, v3, v1}, Landroid/app/ProgressDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    iput-object v2, p0, Lcom/bantuxiaomi/c/e;->e:Landroid/app/ProgressDialog;

    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->f:Lcom/bantuxiaomi/c/a;

    invoke-virtual {v0}, Lcom/bantuxiaomi/c/a;->d()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/c/e;->i:Ljava/lang/String;

    .line 36
    return-void
.end method

.method static synthetic a(Lcom/bantuxiaomi/c/e;)Lcom/bantuxiaomi/c/a;
    .locals 1

    .prologue
    .line 24
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->f:Lcom/bantuxiaomi/c/a;

    return-object v0
.end method

.method static synthetic b(Lcom/bantuxiaomi/c/e;)Landroid/app/Activity;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic c(Lcom/bantuxiaomi/c/e;)V
    .locals 7

    .prologue
    .line 179
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getNetType()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->f:Lcom/bantuxiaomi/c/a;

    iget-object v1, p0, Lcom/bantuxiaomi/c/e;->g:Ljava/lang/String;

    iget-object v2, p0, Lcom/bantuxiaomi/c/e;->a:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/c/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void

    :pswitch_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getNetType()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    const-string v1, "Erro"

    const-string v2, "\u7f51\u7edc\u5f02\u5e38,\u8bf7\u68c0\u67e5\u5f53\u524d\u7f51\u7edc\u72b6\u51b5!"

    const-string v3, "\u9000\u51fa"

    new-instance v4, Lcom/bantuxiaomi/c/e$8;

    invoke-direct {v4, p0}, Lcom/bantuxiaomi/c/e$8;-><init>(Lcom/bantuxiaomi/c/e;)V

    const-string v5, "\u53d6\u6d88"

    new-instance v6, Lcom/bantuxiaomi/c/e$9;

    invoke-direct {v6, p0}, Lcom/bantuxiaomi/c/e$9;-><init>(Lcom/bantuxiaomi/c/e;)V

    invoke-static/range {v0 .. v6}, Lcom/bantuxiaomi/c/b;->a(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    const-string v1, "\u66f4\u65b0"

    const-string v2, "\u5f53\u524d\u4e3a2G/3G/4G\u7f51\u7edc\uff0c\u662f\u5426\u7ee7\u7eed\u66f4\u65b0\uff1f"

    const-string v3, "\u66f4\u65b0"

    new-instance v4, Lcom/bantuxiaomi/c/e$10;

    invoke-direct {v4, p0}, Lcom/bantuxiaomi/c/e$10;-><init>(Lcom/bantuxiaomi/c/e;)V

    const-string v5, "\u53d6\u6d88"

    new-instance v6, Lcom/bantuxiaomi/c/e$2;

    invoke-direct {v6, p0}, Lcom/bantuxiaomi/c/e$2;-><init>(Lcom/bantuxiaomi/c/e;)V

    invoke-static/range {v0 .. v6}, Lcom/bantuxiaomi/c/b;->a(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic d(Lcom/bantuxiaomi/c/e;)V
    .locals 0

    .prologue
    .line 215
    invoke-direct {p0}, Lcom/bantuxiaomi/c/e;->k()V

    return-void
.end method

.method static synthetic e(Lcom/bantuxiaomi/c/e;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->g:Ljava/lang/String;

    return-object v0
.end method

.method private g()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 42
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    invoke-static {v0}, Lcom/bantuxiaomi/c/b;->a(Landroid/app/Activity;)I

    move-result v0

    iput v0, p0, Lcom/bantuxiaomi/c/e;->b:I

    .line 43
    new-instance v0, Lcom/bantuxiaomi/c/d;

    invoke-direct {v0, p0}, Lcom/bantuxiaomi/c/d;-><init>(Lcom/bantuxiaomi/c/e;)V

    iput-object v0, p0, Lcom/bantuxiaomi/c/e;->j:Lcom/bantuxiaomi/c/d;

    .line 44
    new-instance v0, Lcom/bantuxiaomi/c/a;

    iget-object v1, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    iget-object v2, p0, Lcom/bantuxiaomi/c/e;->j:Lcom/bantuxiaomi/c/d;

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/c/a;-><init>(Landroid/app/Activity;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/bantuxiaomi/c/e;->f:Lcom/bantuxiaomi/c/a;

    .line 45
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    new-instance v1, Lcom/bantuxiaomi/c/e$1;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/c/e$1;-><init>(Lcom/bantuxiaomi/c/e;)V

    new-instance v2, Landroid/app/ProgressDialog;

    invoke-direct {v2, v0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    const-string v0, "\u6b63\u5728\u4e0b\u8f7d\u66f4\u65b0"

    invoke-virtual {v2, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v3}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    const/16 v0, 0x64

    invoke-virtual {v2, v0}, Landroid/app/ProgressDialog;->setMax(I)V

    invoke-virtual {v2, v3}, Landroid/app/ProgressDialog;->setProgress(I)V

    const-string v0, "%1d MB/%2d MB"

    invoke-virtual {v2, v0}, Landroid/app/ProgressDialog;->setProgressNumberFormat(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    const/4 v0, -0x2

    const-string v3, "\u53d6\u6d88"

    invoke-virtual {v2, v0, v3, v1}, Landroid/app/ProgressDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    iput-object v2, p0, Lcom/bantuxiaomi/c/e;->e:Landroid/app/ProgressDialog;

    .line 51
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->f:Lcom/bantuxiaomi/c/a;

    invoke-virtual {v0}, Lcom/bantuxiaomi/c/a;->d()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/c/e;->i:Ljava/lang/String;

    .line 52
    return-void
.end method

.method private h()V
    .locals 3

    .prologue
    .line 58
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->getInstance()Lcom/bantuxiaomi/net/Connect;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    iget-object v2, p0, Lcom/bantuxiaomi/c/e;->j:Lcom/bantuxiaomi/c/d;

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/net/Connect;->a(Landroid/content/Context;Landroid/os/Handler;)V

    .line 59
    return-void
.end method

.method private i()V
    .locals 7

    .prologue
    .line 163
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    const-string v1, "\u66f4\u65b0"

    const-string v2, "\u53d1\u73b0\u65b0\u7248\u672c,\u662f\u5426\u7acb\u5373\u66f4\u65b0\uff1f"

    const-string v3, "\u66f4\u65b0"

    new-instance v4, Lcom/bantuxiaomi/c/e$6;

    invoke-direct {v4, p0}, Lcom/bantuxiaomi/c/e$6;-><init>(Lcom/bantuxiaomi/c/e;)V

    .line 168
    const-string v5, "\u53d6\u6d88"

    new-instance v6, Lcom/bantuxiaomi/c/e$7;

    invoke-direct {v6, p0}, Lcom/bantuxiaomi/c/e$7;-><init>(Lcom/bantuxiaomi/c/e;)V

    .line 163
    invoke-static/range {v0 .. v6}, Lcom/bantuxiaomi/c/b;->a(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog;

    move-result-object v0

    .line 173
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 174
    return-void
.end method

.method private j()V
    .locals 7

    .prologue
    .line 180
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getNetType()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_0

    .line 181
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->f:Lcom/bantuxiaomi/c/a;

    iget-object v1, p0, Lcom/bantuxiaomi/c/e;->g:Ljava/lang/String;

    iget-object v2, p0, Lcom/bantuxiaomi/c/e;->a:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/c/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    :goto_1
    return-void

    .line 180
    :pswitch_0
    const/4 v0, 0x1

    goto :goto_0

    .line 183
    :cond_0
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getNetType()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 184
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    const-string v1, "Erro"

    const-string v2, "\u7f51\u7edc\u5f02\u5e38,\u8bf7\u68c0\u67e5\u5f53\u524d\u7f51\u7edc\u72b6\u51b5!"

    const-string v3, "\u9000\u51fa"

    new-instance v4, Lcom/bantuxiaomi/c/e$8;

    invoke-direct {v4, p0}, Lcom/bantuxiaomi/c/e$8;-><init>(Lcom/bantuxiaomi/c/e;)V

    .line 189
    const-string v5, "\u53d6\u6d88"

    new-instance v6, Lcom/bantuxiaomi/c/e$9;

    invoke-direct {v6, p0}, Lcom/bantuxiaomi/c/e$9;-><init>(Lcom/bantuxiaomi/c/e;)V

    .line 184
    invoke-static/range {v0 .. v6}, Lcom/bantuxiaomi/c/b;->a(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog;

    move-result-object v0

    .line 194
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    goto :goto_1

    .line 196
    :cond_1
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    const-string v1, "\u66f4\u65b0"

    const-string v2, "\u5f53\u524d\u4e3a2G/3G/4G\u7f51\u7edc\uff0c\u662f\u5426\u7ee7\u7eed\u66f4\u65b0\uff1f"

    const-string v3, "\u66f4\u65b0"

    new-instance v4, Lcom/bantuxiaomi/c/e$10;

    invoke-direct {v4, p0}, Lcom/bantuxiaomi/c/e$10;-><init>(Lcom/bantuxiaomi/c/e;)V

    .line 201
    const-string v5, "\u53d6\u6d88"

    new-instance v6, Lcom/bantuxiaomi/c/e$2;

    invoke-direct {v6, p0}, Lcom/bantuxiaomi/c/e$2;-><init>(Lcom/bantuxiaomi/c/e;)V

    .line 196
    invoke-static/range {v0 .. v6}, Lcom/bantuxiaomi/c/b;->a(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog;

    move-result-object v0

    .line 206
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    goto :goto_1

    .line 180
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method private k()V
    .locals 2

    .prologue
    .line 216
    iget-boolean v0, p0, Lcom/bantuxiaomi/c/e;->h:Z

    if-eqz v0, :cond_1

    .line 217
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getExitNotifier()Lcom/bantuxiaomi/notifier/ExitNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 218
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getExitNotifier()Lcom/bantuxiaomi/notifier/ExitNotifier;

    move-result-object v0

    invoke-interface {v0}, Lcom/bantuxiaomi/notifier/ExitNotifier;->onSuccess()V

    .line 223
    :cond_0
    :goto_0
    return-void

    .line 221
    :cond_1
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/User;->doLogin(Landroid/app/Activity;)V

    goto :goto_0
.end method

.method private static l()Z
    .locals 1

    .prologue
    .line 226
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->getNetType()I

    move-result v0

    .line 227
    packed-switch v0, :pswitch_data_0

    .line 231
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 229
    :pswitch_0
    const/4 v0, 0x1

    goto :goto_0

    .line 227
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public final a()V
    .locals 2

    .prologue
    .line 108
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->e:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    .line 109
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->e:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/bantuxiaomi/c/e;->f:Lcom/bantuxiaomi/c/a;

    invoke-virtual {v1}, Lcom/bantuxiaomi/c/a;->c()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMax(I)V

    .line 110
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->e:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 112
    :cond_0
    return-void
.end method

.method public final a(Lcom/bantuxiaomi/entity/b;)V
    .locals 8
    .param p1, "updateInfo"    # Lcom/bantuxiaomi/entity/b;

    .prologue
    .line 67
    :try_start_0
    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/b;->a()I

    move-result v0

    iput v0, p0, Lcom/bantuxiaomi/c/e;->c:I

    .line 68
    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/b;->c()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/c/e;->g:Ljava/lang/String;

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/b;->d()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ".apk"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/c/e;->a:Ljava/lang/String;

    .line 70
    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/b;->b()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bantuxiaomi/c/e;->h:Z

    .line 71
    iget v0, p0, Lcom/bantuxiaomi/c/e;->b:I

    iget v1, p0, Lcom/bantuxiaomi/c/e;->c:I

    if-lt v0, v1, :cond_0

    .line 72
    const-string v0, "base"

    const-string v1, "versionCode >= updateVersionCode"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/User;->doLogin(Landroid/app/Activity;)V

    .line 87
    :goto_0
    return-void

    .line 76
    :cond_0
    const-string v0, "base"

    const-string v1, "\u5224\u65ad\u672c\u5730\u662f\u5426\u6709\u6700\u65b0\u5305\uff0c\u6ca1\u6709\u5219\u4e0b\u8f7d\uff0c\u6709\u5c31\u5b89\u88c5"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    new-instance v7, Ljava/io/File;

    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->i:Ljava/lang/String;

    iget-object v1, p0, Lcom/bantuxiaomi/c/e;->a:Ljava/lang/String;

    invoke-direct {v7, v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    .local v7, "apkFile":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 79
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    invoke-static {v0, v7}, Lcom/bantuxiaomi/c/b;->a(Landroid/app/Activity;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 85
    .end local v7    # "apkFile":Ljava/io/File;
    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 81
    .restart local v7    # "apkFile":Ljava/io/File;
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    const-string v1, "\u66f4\u65b0"

    const-string v2, "\u53d1\u73b0\u65b0\u7248\u672c,\u662f\u5426\u7acb\u5373\u66f4\u65b0\uff1f"

    const-string v3, "\u66f4\u65b0"

    new-instance v4, Lcom/bantuxiaomi/c/e$6;

    invoke-direct {v4, p0}, Lcom/bantuxiaomi/c/e$6;-><init>(Lcom/bantuxiaomi/c/e;)V

    const-string v5, "\u53d6\u6d88"

    new-instance v6, Lcom/bantuxiaomi/c/e$7;

    invoke-direct {v6, p0}, Lcom/bantuxiaomi/c/e$7;-><init>(Lcom/bantuxiaomi/c/e;)V

    invoke-static/range {v0 .. v6}, Lcom/bantuxiaomi/c/b;->a(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0
.end method

.method public final b()V
    .locals 2

    .prologue
    .line 119
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->e:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->e:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 120
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->e:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/bantuxiaomi/c/e;->f:Lcom/bantuxiaomi/c/a;

    invoke-virtual {v1}, Lcom/bantuxiaomi/c/a;->b()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgress(I)V

    .line 122
    :cond_0
    return-void
.end method

.method public final c()V
    .locals 7

    .prologue
    .line 129
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->e:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 130
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    const-string v1, "\u9519\u8bef"

    const-string v2, "\u4e0b\u8f7d\u66f4\u65b0\u5931\u8d25\uff0c\u662f\u5426\u91cd\u8bd5\uff1f"

    const-string v3, "\u91cd\u65b0\u4e0b\u8f7d"

    new-instance v4, Lcom/bantuxiaomi/c/e$4;

    invoke-direct {v4, p0}, Lcom/bantuxiaomi/c/e$4;-><init>(Lcom/bantuxiaomi/c/e;)V

    .line 134
    const-string v5, "\u53d6\u6d88"

    new-instance v6, Lcom/bantuxiaomi/c/e$5;

    invoke-direct {v6, p0}, Lcom/bantuxiaomi/c/e$5;-><init>(Lcom/bantuxiaomi/c/e;)V

    .line 130
    invoke-static/range {v0 .. v6}, Lcom/bantuxiaomi/c/b;->a(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog;

    move-result-object v0

    .line 138
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 139
    return-void
.end method

.method public final d()V
    .locals 2

    .prologue
    .line 146
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->e:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgress(I)V

    .line 147
    invoke-direct {p0}, Lcom/bantuxiaomi/c/e;->k()V

    .line 148
    return-void
.end method

.method public final e()V
    .locals 4

    .prologue
    .line 155
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->e:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 156
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/bantuxiaomi/c/e;->i:Ljava/lang/String;

    iget-object v3, p0, Lcom/bantuxiaomi/c/e;->a:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/bantuxiaomi/c/b;->a(Landroid/app/Activity;Ljava/io/File;)V

    .line 157
    return-void
.end method

.method public final f()V
    .locals 2

    .prologue
    .line 94
    iget-object v0, p0, Lcom/bantuxiaomi/c/e;->d:Landroid/app/Activity;

    new-instance v1, Lcom/bantuxiaomi/c/e$3;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/c/e$3;-><init>(Lcom/bantuxiaomi/c/e;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 101
    return-void
.end method
