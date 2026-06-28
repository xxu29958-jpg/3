.class public Lcom/bantuxiaomi/entity/UserCacheInfo;
.super Ljava/lang/Object;
.source "UserCacheInfo.java"


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserCacheInfo;->a:Ljava/lang/String;

    .line 6
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserCacheInfo;->b:Ljava/lang/String;

    .line 7
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserCacheInfo;->c:Ljava/lang/String;

    .line 8
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserCacheInfo;->d:Ljava/lang/String;

    .line 9
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserCacheInfo;->e:Ljava/lang/String;

    .line 3
    return-void
.end method


# virtual methods
.method public getExtraParams()Ljava/lang/String;
    .locals 1

    .prologue
    .line 44
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserCacheInfo;->e:Ljava/lang/String;

    return-object v0
.end method

.method public getGameRoleID()Ljava/lang/String;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserCacheInfo;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getGameRoleName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 36
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserCacheInfo;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getUid()Ljava/lang/String;
    .locals 1

    .prologue
    .line 12
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserCacheInfo;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getUserName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 20
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserCacheInfo;->b:Ljava/lang/String;

    return-object v0
.end method

.method public setExtraParams(Ljava/lang/String;)V
    .locals 0
    .param p1, "extraParams"    # Ljava/lang/String;

    .prologue
    .line 48
    iput-object p1, p0, Lcom/bantuxiaomi/entity/UserCacheInfo;->e:Ljava/lang/String;

    .line 49
    return-void
.end method

.method public setGameRoleID(Ljava/lang/String;)V
    .locals 0
    .param p1, "gameRoleID"    # Ljava/lang/String;

    .prologue
    .line 32
    iput-object p1, p0, Lcom/bantuxiaomi/entity/UserCacheInfo;->c:Ljava/lang/String;

    .line 33
    return-void
.end method

.method public setGameRoleName(Ljava/lang/String;)V
    .locals 0
    .param p1, "gameRoleName"    # Ljava/lang/String;

    .prologue
    .line 40
    iput-object p1, p0, Lcom/bantuxiaomi/entity/UserCacheInfo;->d:Ljava/lang/String;

    .line 41
    return-void
.end method

.method public setUid(Ljava/lang/String;)V
    .locals 0
    .param p1, "uid"    # Ljava/lang/String;

    .prologue
    .line 16
    iput-object p1, p0, Lcom/bantuxiaomi/entity/UserCacheInfo;->a:Ljava/lang/String;

    .line 17
    return-void
.end method

.method public setUserName(Ljava/lang/String;)V
    .locals 0
    .param p1, "userName"    # Ljava/lang/String;

    .prologue
    .line 24
    iput-object p1, p0, Lcom/bantuxiaomi/entity/UserCacheInfo;->b:Ljava/lang/String;

    .line 25
    return-void
.end method
