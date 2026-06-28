.class public Lcom/bantuxiaomi/entity/OrderInfo;
.super Ljava/lang/Object;
.source "OrderInfo.java"


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:D

.field private g:I

.field private h:D

.field private i:Ljava/lang/String;

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/OrderInfo;->a:Ljava/lang/String;

    .line 7
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/OrderInfo;->b:Ljava/lang/String;

    .line 8
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/OrderInfo;->c:Ljava/lang/String;

    .line 9
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/OrderInfo;->d:Ljava/lang/String;

    .line 10
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/OrderInfo;->e:Ljava/lang/String;

    .line 14
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/OrderInfo;->i:Ljava/lang/String;

    .line 15
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/OrderInfo;->j:Ljava/lang/String;

    .line 16
    const-string v0, ""

    iput-object v0, p0, Lcom/bantuxiaomi/entity/OrderInfo;->k:Ljava/lang/String;

    .line 3
    return-void
.end method


# virtual methods
.method public getAmount()D
    .locals 2

    .prologue
    .line 130
    iget-wide v0, p0, Lcom/bantuxiaomi/entity/OrderInfo;->h:D

    return-wide v0
.end method

.method public getCallbackUrl()Ljava/lang/String;
    .locals 1

    .prologue
    .line 148
    iget-object v0, p0, Lcom/bantuxiaomi/entity/OrderInfo;->i:Ljava/lang/String;

    return-object v0
.end method

.method public getCount()I
    .locals 1

    .prologue
    .line 112
    iget v0, p0, Lcom/bantuxiaomi/entity/OrderInfo;->g:I

    return v0
.end method

.method public getCpOrderID()Ljava/lang/String;
    .locals 1

    .prologue
    .line 76
    iget-object v0, p0, Lcom/bantuxiaomi/entity/OrderInfo;->e:Ljava/lang/String;

    return-object v0
.end method

.method public getExternalParams()Ljava/lang/String;
    .locals 1

    .prologue
    .line 200
    iget-object v0, p0, Lcom/bantuxiaomi/entity/OrderInfo;->k:Ljava/lang/String;

    return-object v0
.end method

.method public getExtrasParams()Ljava/lang/String;
    .locals 1

    .prologue
    .line 164
    iget-object v0, p0, Lcom/bantuxiaomi/entity/OrderInfo;->j:Ljava/lang/String;

    return-object v0
.end method

.method public getGoodsDesc()Ljava/lang/String;
    .locals 1

    .prologue
    .line 58
    iget-object v0, p0, Lcom/bantuxiaomi/entity/OrderInfo;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getGoodsID()Ljava/lang/String;
    .locals 1

    .prologue
    .line 24
    iget-object v0, p0, Lcom/bantuxiaomi/entity/OrderInfo;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getGoodsName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 40
    iget-object v0, p0, Lcom/bantuxiaomi/entity/OrderInfo;->b:Ljava/lang/String;

    return-object v0
.end method

.method public getPrice()D
    .locals 2

    .prologue
    .line 94
    iget-wide v0, p0, Lcom/bantuxiaomi/entity/OrderInfo;->f:D

    return-wide v0
.end method

.method public getQuantifier()Ljava/lang/String;
    .locals 1

    .prologue
    .line 182
    iget-object v0, p0, Lcom/bantuxiaomi/entity/OrderInfo;->d:Ljava/lang/String;

    return-object v0
.end method

.method public setAmount(D)V
    .locals 0
    .param p1, "amount"    # D

    .prologue
    .line 139
    iput-wide p1, p0, Lcom/bantuxiaomi/entity/OrderInfo;->h:D

    .line 140
    return-void
.end method

.method public setCallbackUrl(Ljava/lang/String;)V
    .locals 0
    .param p1, "callbackUrl"    # Ljava/lang/String;

    .prologue
    .line 155
    iput-object p1, p0, Lcom/bantuxiaomi/entity/OrderInfo;->i:Ljava/lang/String;

    .line 156
    return-void
.end method

.method public setCount(I)V
    .locals 0
    .param p1, "count"    # I

    .prologue
    .line 121
    iput p1, p0, Lcom/bantuxiaomi/entity/OrderInfo;->g:I

    .line 122
    return-void
.end method

.method public setCpOrderID(Ljava/lang/String;)V
    .locals 0
    .param p1, "cpOrderID"    # Ljava/lang/String;

    .prologue
    .line 85
    iput-object p1, p0, Lcom/bantuxiaomi/entity/OrderInfo;->e:Ljava/lang/String;

    .line 86
    return-void
.end method

.method public setExternalParams(Ljava/lang/String;)V
    .locals 0
    .param p1, "externalParams"    # Ljava/lang/String;

    .prologue
    .line 209
    iput-object p1, p0, Lcom/bantuxiaomi/entity/OrderInfo;->k:Ljava/lang/String;

    .line 210
    return-void
.end method

.method public setExtrasParams(Ljava/lang/String;)V
    .locals 0
    .param p1, "extrasParams"    # Ljava/lang/String;

    .prologue
    .line 173
    iput-object p1, p0, Lcom/bantuxiaomi/entity/OrderInfo;->j:Ljava/lang/String;

    .line 174
    return-void
.end method

.method public setGoodsDesc(Ljava/lang/String;)V
    .locals 0
    .param p1, "goodsDesc"    # Ljava/lang/String;

    .prologue
    .line 67
    iput-object p1, p0, Lcom/bantuxiaomi/entity/OrderInfo;->c:Ljava/lang/String;

    .line 68
    return-void
.end method

.method public setGoodsID(Ljava/lang/String;)V
    .locals 0
    .param p1, "goodsID"    # Ljava/lang/String;

    .prologue
    .line 33
    iput-object p1, p0, Lcom/bantuxiaomi/entity/OrderInfo;->a:Ljava/lang/String;

    .line 34
    return-void
.end method

.method public setGoodsName(Ljava/lang/String;)V
    .locals 0
    .param p1, "goodsName"    # Ljava/lang/String;

    .prologue
    .line 49
    iput-object p1, p0, Lcom/bantuxiaomi/entity/OrderInfo;->b:Ljava/lang/String;

    .line 50
    return-void
.end method

.method public setPrice(D)V
    .locals 0
    .param p1, "price"    # D

    .prologue
    .line 103
    iput-wide p1, p0, Lcom/bantuxiaomi/entity/OrderInfo;->f:D

    .line 104
    return-void
.end method

.method public setQuantifier(Ljava/lang/String;)V
    .locals 0
    .param p1, "quantifier"    # Ljava/lang/String;

    .prologue
    .line 191
    iput-object p1, p0, Lcom/bantuxiaomi/entity/OrderInfo;->d:Ljava/lang/String;

    .line 192
    return-void
.end method
