.class public Lcom/bantuxiaomi/entity/ShareInfo;
.super Ljava/lang/Object;
.source "ShareInfo.java"


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getContent()Ljava/lang/String;
    .locals 1

    .prologue
    .line 19
    iget-object v0, p0, Lcom/bantuxiaomi/entity/ShareInfo;->b:Ljava/lang/String;

    return-object v0
.end method

.method public getExtenal()Ljava/lang/String;
    .locals 1

    .prologue
    .line 55
    iget-object v0, p0, Lcom/bantuxiaomi/entity/ShareInfo;->h:Ljava/lang/String;

    return-object v0
.end method

.method public getImgPath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/bantuxiaomi/entity/ShareInfo;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getImgUrl()Ljava/lang/String;
    .locals 1

    .prologue
    .line 31
    iget-object v0, p0, Lcom/bantuxiaomi/entity/ShareInfo;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getShareTo()Ljava/lang/String;
    .locals 1

    .prologue
    .line 49
    iget-object v0, p0, Lcom/bantuxiaomi/entity/ShareInfo;->g:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .prologue
    .line 13
    iget-object v0, p0, Lcom/bantuxiaomi/entity/ShareInfo;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .prologue
    .line 43
    iget-object v0, p0, Lcom/bantuxiaomi/entity/ShareInfo;->f:Ljava/lang/String;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .prologue
    .line 37
    iget-object v0, p0, Lcom/bantuxiaomi/entity/ShareInfo;->e:Ljava/lang/String;

    return-object v0
.end method

.method public setContent(Ljava/lang/String;)V
    .locals 0
    .param p1, "content"    # Ljava/lang/String;

    .prologue
    .line 22
    iput-object p1, p0, Lcom/bantuxiaomi/entity/ShareInfo;->b:Ljava/lang/String;

    .line 23
    return-void
.end method

.method public setExtenal(Ljava/lang/String;)V
    .locals 0
    .param p1, "extenal"    # Ljava/lang/String;

    .prologue
    .line 58
    iput-object p1, p0, Lcom/bantuxiaomi/entity/ShareInfo;->h:Ljava/lang/String;

    .line 59
    return-void
.end method

.method public setImgPath(Ljava/lang/String;)V
    .locals 0
    .param p1, "imgPath"    # Ljava/lang/String;

    .prologue
    .line 28
    iput-object p1, p0, Lcom/bantuxiaomi/entity/ShareInfo;->c:Ljava/lang/String;

    .line 29
    return-void
.end method

.method public setImgUrl(Ljava/lang/String;)V
    .locals 0
    .param p1, "imgUrl"    # Ljava/lang/String;

    .prologue
    .line 34
    iput-object p1, p0, Lcom/bantuxiaomi/entity/ShareInfo;->d:Ljava/lang/String;

    .line 35
    return-void
.end method

.method public setShareTo(Ljava/lang/String;)V
    .locals 0
    .param p1, "shareTo"    # Ljava/lang/String;

    .prologue
    .line 52
    iput-object p1, p0, Lcom/bantuxiaomi/entity/ShareInfo;->g:Ljava/lang/String;

    .line 53
    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0
    .param p1, "title"    # Ljava/lang/String;

    .prologue
    .line 16
    iput-object p1, p0, Lcom/bantuxiaomi/entity/ShareInfo;->a:Ljava/lang/String;

    .line 17
    return-void
.end method

.method public setType(Ljava/lang/String;)V
    .locals 0
    .param p1, "type"    # Ljava/lang/String;

    .prologue
    .line 46
    iput-object p1, p0, Lcom/bantuxiaomi/entity/ShareInfo;->f:Ljava/lang/String;

    .line 47
    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0
    .param p1, "url"    # Ljava/lang/String;

    .prologue
    .line 40
    iput-object p1, p0, Lcom/bantuxiaomi/entity/ShareInfo;->e:Ljava/lang/String;

    .line 41
    return-void
.end method
