.class public final Lcom/bantuxiaomi/entity/b;
.super Ljava/lang/Object;
.source "UpdateInfo.java"


# instance fields
.field private a:I

.field private b:Ljava/lang/String;

.field private c:Z

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    const/4 v0, 0x1

    iput v0, p0, Lcom/bantuxiaomi/entity/b;->a:I

    .line 6
    const-string v0, "1"

    iput-object v0, p0, Lcom/bantuxiaomi/entity/b;->b:Ljava/lang/String;

    .line 7
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bantuxiaomi/entity/b;->c:Z

    .line 8
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/b;->d:Ljava/lang/String;

    .line 9
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/b;->e:Ljava/lang/String;

    .line 3
    return-void
.end method

.method private e()Ljava/lang/String;
    .locals 1

    .prologue
    .line 20
    iget-object v0, p0, Lcom/bantuxiaomi/entity/b;->b:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public final a()I
    .locals 1

    .prologue
    .line 12
    iget v0, p0, Lcom/bantuxiaomi/entity/b;->a:I

    return v0
.end method

.method public final a(I)V
    .locals 0
    .param p1, "versionCode"    # I

    .prologue
    .line 16
    iput p1, p0, Lcom/bantuxiaomi/entity/b;->a:I

    .line 17
    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 0
    .param p1, "versionName"    # Ljava/lang/String;

    .prologue
    .line 24
    iput-object p1, p0, Lcom/bantuxiaomi/entity/b;->b:Ljava/lang/String;

    .line 25
    return-void
.end method

.method public final a(Z)V
    .locals 0
    .param p1, "isMustUpdate"    # Z

    .prologue
    .line 32
    iput-boolean p1, p0, Lcom/bantuxiaomi/entity/b;->c:Z

    .line 33
    return-void
.end method

.method public final b(Ljava/lang/String;)V
    .locals 0
    .param p1, "url"    # Ljava/lang/String;

    .prologue
    .line 40
    iput-object p1, p0, Lcom/bantuxiaomi/entity/b;->d:Ljava/lang/String;

    .line 41
    return-void
.end method

.method public final b()Z
    .locals 1

    .prologue
    .line 28
    iget-boolean v0, p0, Lcom/bantuxiaomi/entity/b;->c:Z

    return v0
.end method

.method public final c()Ljava/lang/String;
    .locals 1

    .prologue
    .line 36
    iget-object v0, p0, Lcom/bantuxiaomi/entity/b;->d:Ljava/lang/String;

    return-object v0
.end method

.method public final c(Ljava/lang/String;)V
    .locals 0
    .param p1, "updateTime"    # Ljava/lang/String;

    .prologue
    .line 48
    iput-object p1, p0, Lcom/bantuxiaomi/entity/b;->e:Ljava/lang/String;

    .line 49
    return-void
.end method

.method public final d()Ljava/lang/String;
    .locals 1

    .prologue
    .line 44
    iget-object v0, p0, Lcom/bantuxiaomi/entity/b;->e:Ljava/lang/String;

    return-object v0
.end method
