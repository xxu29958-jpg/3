.class public Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;
.super Ljava/lang/Object;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private id:J

.field private isServiceUsr:Z

.field private memInfo:Lcom/xiaomi/gamecenter/sdk/entry/MemInfo;

.field private vipLevelInfo:Lcom/xiaomi/gamecenter/sdk/entry/VipInfo;


# direct methods
.method public constructor <init>(JZLcom/xiaomi/gamecenter/sdk/entry/VipInfo;Lcom/xiaomi/gamecenter/sdk/entry/MemInfo;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;->id:J

    iput-boolean p3, p0, Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;->isServiceUsr:Z

    iput-object p4, p0, Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;->vipLevelInfo:Lcom/xiaomi/gamecenter/sdk/entry/VipInfo;

    iput-object p5, p0, Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;->memInfo:Lcom/xiaomi/gamecenter/sdk/entry/MemInfo;

    return-void
.end method


# virtual methods
.method public getId()J
    .locals 2

    iget-wide v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;->id:J

    return-wide v0
.end method

.method public getMemInfo()Lcom/xiaomi/gamecenter/sdk/entry/MemInfo;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;->memInfo:Lcom/xiaomi/gamecenter/sdk/entry/MemInfo;

    return-object v0
.end method

.method public getVipLevelInfo()Lcom/xiaomi/gamecenter/sdk/entry/VipInfo;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;->vipLevelInfo:Lcom/xiaomi/gamecenter/sdk/entry/VipInfo;

    return-object v0
.end method

.method public isServiceUsr()Z
    .locals 1

    iget-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;->isServiceUsr:Z

    return v0
.end method

.method public setId(J)V
    .locals 0

    iput-wide p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;->id:J

    return-void
.end method

.method public setMemInfo(Lcom/xiaomi/gamecenter/sdk/entry/MemInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;->memInfo:Lcom/xiaomi/gamecenter/sdk/entry/MemInfo;

    return-void
.end method

.method public setServiceUsr(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;->isServiceUsr:Z

    return-void
.end method

.method public setVipLevelInfo(Lcom/xiaomi/gamecenter/sdk/entry/VipInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;->vipLevelInfo:Lcom/xiaomi/gamecenter/sdk/entry/VipInfo;

    return-void
.end method
