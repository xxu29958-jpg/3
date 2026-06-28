.class public Lcom/bantuxiaomi/entity/UserInfo;
.super Ljava/lang/Object;
.source "UserInfo.java"


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Ljava/lang/Boolean;

.field private k:Ljava/lang/Boolean;

.field private l:Ljava/lang/String;

.field private m:Ljava/lang/String;

.field private n:Ljava/lang/String;

.field private o:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->a:Ljava/lang/String;

    .line 11
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->b:Ljava/lang/String;

    .line 12
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->c:Ljava/lang/String;

    .line 13
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->d:Ljava/lang/String;

    .line 14
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->e:Ljava/lang/String;

    .line 15
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->f:Ljava/lang/String;

    .line 16
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->g:Ljava/lang/String;

    .line 17
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->h:Ljava/lang/String;

    .line 18
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->i:Ljava/lang/String;

    .line 19
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->j:Ljava/lang/Boolean;

    .line 20
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->k:Ljava/lang/Boolean;

    .line 21
    const-string v0, "-1"

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->l:Ljava/lang/String;

    .line 22
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->m:Ljava/lang/String;

    .line 23
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->n:Ljava/lang/String;

    .line 24
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->o:Ljava/lang/String;

    .line 7
    return-void
.end method


# virtual methods
.method public getAge()Ljava/lang/String;
    .locals 1

    .prologue
    .line 35
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->l:Ljava/lang/String;

    return-object v0
.end method

.method public getChannelToken()Ljava/lang/String;
    .locals 1

    .prologue
    .line 83
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getExtra()Ljava/lang/String;
    .locals 1

    .prologue
    .line 51
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->n:Ljava/lang/String;

    return-object v0
.end method

.method public getIsAdult()Ljava/lang/String;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->o:Ljava/lang/String;

    return-object v0
.end method

.method public getIsQGPay()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 139
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->k:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getPlatformPassword()Ljava/lang/String;
    .locals 1

    .prologue
    .line 107
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->g:Ljava/lang/String;

    return-object v0
.end method

.method public getPlatformStatus()Ljava/lang/String;
    .locals 1

    .prologue
    .line 115
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->h:Ljava/lang/String;

    return-object v0
.end method

.method public getPlatformUid()Ljava/lang/String;
    .locals 1

    .prologue
    .line 99
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->f:Ljava/lang/String;

    return-object v0
.end method

.method public getPlatformUsername()Ljava/lang/String;
    .locals 1

    .prologue
    .line 91
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->e:Ljava/lang/String;

    return-object v0
.end method

.method public getRealName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 43
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->m:Ljava/lang/String;

    return-object v0
.end method

.method public getStopCreateTime()Ljava/lang/String;
    .locals 1

    .prologue
    .line 123
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->i:Ljava/lang/String;

    return-object v0
.end method

.method public getToken()Ljava/lang/String;
    .locals 1

    .prologue
    .line 75
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getUID()Ljava/lang/String;
    .locals 1

    .prologue
    .line 59
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getUserName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 67
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->b:Ljava/lang/String;

    return-object v0
.end method

.method public isStopCreateRole()Z
    .locals 1

    .prologue
    .line 131
    iget-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->j:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public setAge(Ljava/lang/String;)V
    .locals 0
    .param p1, "age"    # Ljava/lang/String;

    .prologue
    .line 39
    iput-object p1, p0, Lcom/bantuxiaomi/entity/UserInfo;->l:Ljava/lang/String;

    .line 40
    return-void
.end method

.method public setChannelToken(Ljava/lang/String;)V
    .locals 0
    .param p1, "channelToken"    # Ljava/lang/String;

    .prologue
    .line 87
    iput-object p1, p0, Lcom/bantuxiaomi/entity/UserInfo;->d:Ljava/lang/String;

    .line 88
    return-void
.end method

.method public setExtra(Ljava/lang/String;)V
    .locals 0
    .param p1, "extra"    # Ljava/lang/String;

    .prologue
    .line 55
    iput-object p1, p0, Lcom/bantuxiaomi/entity/UserInfo;->n:Ljava/lang/String;

    .line 56
    return-void
.end method

.method public setIsAdult(Ljava/lang/String;)V
    .locals 0
    .param p1, "isAdult"    # Ljava/lang/String;

    .prologue
    .line 31
    iput-object p1, p0, Lcom/bantuxiaomi/entity/UserInfo;->o:Ljava/lang/String;

    .line 32
    return-void
.end method

.method public setIsQGPay(Ljava/lang/Boolean;)V
    .locals 0
    .param p1, "isQGPay"    # Ljava/lang/Boolean;

    .prologue
    .line 143
    iput-object p1, p0, Lcom/bantuxiaomi/entity/UserInfo;->k:Ljava/lang/Boolean;

    .line 144
    return-void
.end method

.method public setPlatformPassword(Ljava/lang/String;)V
    .locals 0
    .param p1, "platformPassword"    # Ljava/lang/String;

    .prologue
    .line 111
    iput-object p1, p0, Lcom/bantuxiaomi/entity/UserInfo;->g:Ljava/lang/String;

    .line 112
    return-void
.end method

.method public setPlatformStatus(Ljava/lang/String;)V
    .locals 0
    .param p1, "platformStatus"    # Ljava/lang/String;

    .prologue
    .line 119
    iput-object p1, p0, Lcom/bantuxiaomi/entity/UserInfo;->h:Ljava/lang/String;

    .line 120
    return-void
.end method

.method public setPlatformUid(Ljava/lang/String;)V
    .locals 0
    .param p1, "platformUid"    # Ljava/lang/String;

    .prologue
    .line 103
    iput-object p1, p0, Lcom/bantuxiaomi/entity/UserInfo;->f:Ljava/lang/String;

    .line 104
    return-void
.end method

.method public setPlatformUsername(Ljava/lang/String;)V
    .locals 0
    .param p1, "platformUsername"    # Ljava/lang/String;

    .prologue
    .line 95
    iput-object p1, p0, Lcom/bantuxiaomi/entity/UserInfo;->e:Ljava/lang/String;

    .line 96
    return-void
.end method

.method public setRealName(Ljava/lang/String;)V
    .locals 0
    .param p1, "realName"    # Ljava/lang/String;

    .prologue
    .line 47
    iput-object p1, p0, Lcom/bantuxiaomi/entity/UserInfo;->m:Ljava/lang/String;

    .line 48
    return-void
.end method

.method public setStopCreateRole(Z)V
    .locals 1
    .param p1, "stopCreateRole"    # Z

    .prologue
    .line 135
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/entity/UserInfo;->j:Ljava/lang/Boolean;

    .line 136
    return-void
.end method

.method public setStopCreateTime(Ljava/lang/String;)V
    .locals 0
    .param p1, "stopCreateTime"    # Ljava/lang/String;

    .prologue
    .line 127
    iput-object p1, p0, Lcom/bantuxiaomi/entity/UserInfo;->i:Ljava/lang/String;

    .line 128
    return-void
.end method

.method public setToken(Ljava/lang/String;)V
    .locals 0
    .param p1, "token"    # Ljava/lang/String;

    .prologue
    .line 79
    iput-object p1, p0, Lcom/bantuxiaomi/entity/UserInfo;->c:Ljava/lang/String;

    .line 80
    return-void
.end method

.method public setUID(Ljava/lang/String;)V
    .locals 0
    .param p1, "uID"    # Ljava/lang/String;

    .prologue
    .line 63
    iput-object p1, p0, Lcom/bantuxiaomi/entity/UserInfo;->a:Ljava/lang/String;

    .line 64
    return-void
.end method

.method public setUserName(Ljava/lang/String;)V
    .locals 0
    .param p1, "userName"    # Ljava/lang/String;

    .prologue
    .line 71
    iput-object p1, p0, Lcom/bantuxiaomi/entity/UserInfo;->b:Ljava/lang/String;

    .line 72
    return-void
.end method
