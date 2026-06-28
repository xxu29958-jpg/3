.class public final Lcom/bantuxiaomi/c/d;
.super Landroid/os/Handler;
.source "UpdateHandler.java"


# static fields
.field public static final a:I = 0x1

.field public static final b:I = 0x2

.field public static final c:I = 0x3

.field public static final d:I = 0x4

.field public static final e:I = 0x5

.field public static final f:I = 0x6

.field public static final g:I = 0x7

.field public static final h:Ljava/lang/String; = "1"


# instance fields
.field private i:Lcom/bantuxiaomi/entity/b;

.field private j:Lcom/bantuxiaomi/c/e;


# direct methods
.method public constructor <init>(Lcom/bantuxiaomi/c/e;)V
    .locals 1
    .param p1, "updateManager"    # Lcom/bantuxiaomi/c/e;

    .prologue
    .line 25
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/bantuxiaomi/c/d;->j:Lcom/bantuxiaomi/c/e;

    .line 27
    new-instance v0, Lcom/bantuxiaomi/entity/b;

    invoke-direct {v0}, Lcom/bantuxiaomi/entity/b;-><init>()V

    iput-object v0, p0, Lcom/bantuxiaomi/c/d;->i:Lcom/bantuxiaomi/entity/b;

    .line 28
    return-void
.end method

.method private a(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 67
    iget-object v1, p0, Lcom/bantuxiaomi/c/d;->i:Lcom/bantuxiaomi/entity/b;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "versionCode"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/entity/b;->a(I)V

    .line 68
    iget-object v1, p0, Lcom/bantuxiaomi/c/d;->i:Lcom/bantuxiaomi/entity/b;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "versionUrl"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/entity/b;->b(Ljava/lang/String;)V

    .line 69
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "isMust"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 70
    .local v0, "isMust":Ljava/lang/String;
    iget-object v1, p0, Lcom/bantuxiaomi/c/d;->i:Lcom/bantuxiaomi/entity/b;

    const-string v2, "1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/entity/b;->a(Z)V

    .line 71
    iget-object v1, p0, Lcom/bantuxiaomi/c/d;->i:Lcom/bantuxiaomi/entity/b;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "updateTime"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/entity/b;->c(Ljava/lang/String;)V

    .line 72
    iget-object v1, p0, Lcom/bantuxiaomi/c/d;->i:Lcom/bantuxiaomi/entity/b;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "versionName"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/entity/b;->a(Ljava/lang/String;)V

    .line 84
    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 32
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 54
    :goto_0
    return-void

    .line 34
    :pswitch_0
    iget-object v0, p0, Lcom/bantuxiaomi/c/d;->i:Lcom/bantuxiaomi/entity/b;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "versionCode"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/b;->a(I)V

    iget-object v0, p0, Lcom/bantuxiaomi/c/d;->i:Lcom/bantuxiaomi/entity/b;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "versionUrl"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/b;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "isMust"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/c/d;->i:Lcom/bantuxiaomi/entity/b;

    const-string v2, "1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/bantuxiaomi/entity/b;->a(Z)V

    iget-object v0, p0, Lcom/bantuxiaomi/c/d;->i:Lcom/bantuxiaomi/entity/b;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "updateTime"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/b;->c(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bantuxiaomi/c/d;->i:Lcom/bantuxiaomi/entity/b;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "versionName"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/b;->a(Ljava/lang/String;)V

    .line 35
    iget-object v0, p0, Lcom/bantuxiaomi/c/d;->j:Lcom/bantuxiaomi/c/e;

    iget-object v1, p0, Lcom/bantuxiaomi/c/d;->i:Lcom/bantuxiaomi/entity/b;

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/c/e;->a(Lcom/bantuxiaomi/entity/b;)V

    goto :goto_0

    .line 38
    :pswitch_1
    iget-object v0, p0, Lcom/bantuxiaomi/c/d;->j:Lcom/bantuxiaomi/c/e;

    invoke-virtual {v0}, Lcom/bantuxiaomi/c/e;->a()V

    goto :goto_0

    .line 41
    :pswitch_2
    iget-object v0, p0, Lcom/bantuxiaomi/c/d;->j:Lcom/bantuxiaomi/c/e;

    invoke-virtual {v0}, Lcom/bantuxiaomi/c/e;->b()V

    goto :goto_0

    .line 44
    :pswitch_3
    iget-object v0, p0, Lcom/bantuxiaomi/c/d;->j:Lcom/bantuxiaomi/c/e;

    invoke-virtual {v0}, Lcom/bantuxiaomi/c/e;->c()V

    goto :goto_0

    .line 47
    :pswitch_4
    iget-object v0, p0, Lcom/bantuxiaomi/c/d;->j:Lcom/bantuxiaomi/c/e;

    invoke-virtual {v0}, Lcom/bantuxiaomi/c/e;->e()V

    goto :goto_0

    .line 50
    :pswitch_5
    iget-object v0, p0, Lcom/bantuxiaomi/c/d;->j:Lcom/bantuxiaomi/c/e;

    invoke-virtual {v0}, Lcom/bantuxiaomi/c/e;->d()V

    goto :goto_0

    .line 53
    :pswitch_6
    iget-object v0, p0, Lcom/bantuxiaomi/c/d;->j:Lcom/bantuxiaomi/c/e;

    invoke-virtual {v0}, Lcom/bantuxiaomi/c/e;->f()V

    goto/16 :goto_0

    .line 32
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
    .end packed-switch
.end method
