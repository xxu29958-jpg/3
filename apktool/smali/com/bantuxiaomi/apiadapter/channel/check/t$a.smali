.class public final Lcom/bantuxiaomi/apiadapter/channel/check/t$a;
.super Ljava/lang/Object;
.source "PayDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bantuxiaomi/apiadapter/channel/check/t;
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

.field private f:Lcom/bantuxiaomi/apiadapter/channel/check/u;

.field private g:Lcom/bantuxiaomi/apiadapter/channel/check/t;

.field private h:Landroid/content/DialogInterface$OnClickListener;

.field private i:Landroid/content/DialogInterface$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->a:Landroid/content/Context;

    .line 40
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/t;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/t;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->g:Lcom/bantuxiaomi/apiadapter/channel/check/t;

    .line 41
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/u;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/u;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/u;

    .line 42
    return-void
.end method

.method static synthetic a(Lcom/bantuxiaomi/apiadapter/channel/check/t$a;)Landroid/content/DialogInterface$OnClickListener;
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->h:Landroid/content/DialogInterface$OnClickListener;

    return-object v0
.end method

.method private a(I)Lcom/bantuxiaomi/apiadapter/channel/check/t$a;
    .locals 1
    .param p1, "title"    # I

    .prologue
    .line 45
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->a:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->b:Ljava/lang/String;

    .line 46
    return-object p0
.end method

.method private a(ILandroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/t$a;
    .locals 1
    .param p1, "positiveButtonText"    # I
    .param p2, "listener"    # Landroid/content/DialogInterface$OnClickListener;

    .prologue
    .line 71
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->a:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->c:Ljava/lang/String;

    .line 72
    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 73
    return-object p0
.end method

.method private b(ILandroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/t$a;
    .locals 1
    .param p1, "negativeButtonText"    # I
    .param p2, "listener"    # Landroid/content/DialogInterface$OnClickListener;

    .prologue
    .line 83
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->a:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->d:Ljava/lang/String;

    .line 84
    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->i:Landroid/content/DialogInterface$OnClickListener;

    .line 85
    return-object p0
.end method

.method static synthetic b(Lcom/bantuxiaomi/apiadapter/channel/check/t$a;)Lcom/bantuxiaomi/apiadapter/channel/check/t;
    .locals 1

    .prologue
    .line 32
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->g:Lcom/bantuxiaomi/apiadapter/channel/check/t;

    return-object v0
.end method

.method static synthetic c(Lcom/bantuxiaomi/apiadapter/channel/check/t$a;)Landroid/content/DialogInterface$OnClickListener;
    .locals 1

    .prologue
    .line 36
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->i:Landroid/content/DialogInterface$OnClickListener;

    return-object v0
.end method

.method static synthetic d(Lcom/bantuxiaomi/apiadapter/channel/check/t$a;)Landroid/content/Context;
    .locals 1

    .prologue
    .line 20
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->a:Landroid/content/Context;

    return-object v0
.end method


# virtual methods
.method public final a(Landroid/content/DialogInterface$OnCancelListener;)Lcom/bantuxiaomi/apiadapter/channel/check/t$a;
    .locals 1
    .param p1, "listener"    # Landroid/content/DialogInterface$OnCancelListener;

    .prologue
    .line 95
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->g:Lcom/bantuxiaomi/apiadapter/channel/check/t;

    invoke-virtual {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/t;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 96
    return-object p0
.end method

.method public final a(Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)Lcom/bantuxiaomi/apiadapter/channel/check/t$a;
    .locals 5
    .param p1, "orderInfo"    # Lcom/bantuxiaomi/entity/OrderInfo;
    .param p2, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;

    .prologue
    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 57
    .local v0, "sb":Ljava/lang/StringBuilder;
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "goodsName="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/OrderInfo;->getGoodsName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 58
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "goodsID="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/OrderInfo;->getGoodsID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 59
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "count="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/OrderInfo;->getCount()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 60
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "amount="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bantuxiaomi/entity/OrderInfo;->getAmount()D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 61
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "gameRoleID="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 62
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "gameRoleName="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 63
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "gameRoleLevel="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getGameRoleLevel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 64
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "serverID="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getServerID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 65
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "serverName="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/bantuxiaomi/entity/GameRoleInfo;->getServerName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->e:Ljava/lang/String;

    .line 67
    return-object p0
.end method

.method public final a(Ljava/lang/String;)Lcom/bantuxiaomi/apiadapter/channel/check/t$a;
    .locals 0
    .param p1, "title"    # Ljava/lang/String;

    .prologue
    .line 50
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->b:Ljava/lang/String;

    .line 51
    return-object p0
.end method

.method public final a(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/t$a;
    .locals 0
    .param p1, "positiveButtonText"    # Ljava/lang/String;
    .param p2, "listener"    # Landroid/content/DialogInterface$OnClickListener;

    .prologue
    .line 77
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->c:Ljava/lang/String;

    .line 78
    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 79
    return-object p0
.end method

.method public final a()Lcom/bantuxiaomi/apiadapter/channel/check/t;
    .locals 3

    .prologue
    .line 101
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/u;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->b:Ljava/lang/String;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/u;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->c:Ljava/lang/String;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 103
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/u;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a(Ljava/lang/String;)V

    .line 104
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/u;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->c:Landroid/widget/Button;

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/t$a$1;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/t$a$1;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/t$a;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 112
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/u;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/t$a$2;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/t$a$2;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/t$a;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 121
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/u;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/u;->a()Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/channel/check/t$a$3;-><init>(Lcom/bantuxiaomi/apiadapter/channel/check/t$a;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 137
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/u;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->d:Ljava/lang/String;

    iget-object v0, v0, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 138
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->g:Lcom/bantuxiaomi/apiadapter/channel/check/t;

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/u;

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->f:Lcom/bantuxiaomi/apiadapter/channel/check/u;

    invoke-virtual {v2}, Lcom/bantuxiaomi/apiadapter/channel/check/u;->b()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/t;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->g:Lcom/bantuxiaomi/apiadapter/channel/check/t;

    return-object v0
.end method

.method public final b(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/t$a;
    .locals 0
    .param p1, "negativeButtonText"    # Ljava/lang/String;
    .param p2, "listener"    # Landroid/content/DialogInterface$OnClickListener;

    .prologue
    .line 89
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->d:Ljava/lang/String;

    .line 90
    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/channel/check/t$a;->i:Landroid/content/DialogInterface$OnClickListener;

    .line 91
    return-object p0
.end method
