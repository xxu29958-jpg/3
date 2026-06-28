.class public Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper$ClientPkgInfo;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ClientPkgInfo"
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field a:Ljava/lang/String;

.field b:Ljava/lang/String;

.field c:Ljava/lang/String;

.field d:Z

.field e:I

.field final synthetic f:Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;


# direct methods
.method public constructor <init>(Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper$ClientPkgInfo;->f:Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_NOACCOUNT:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->ordinal()I

    move-result p1

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper$ClientPkgInfo;->e:I

    return-void
.end method


# virtual methods
.method a(Ljava/io/DataInputStream;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper$ClientPkgInfo;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/io/DataInputStream;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x788

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper$ClientPkgInfo;->a:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper$ClientPkgInfo;->b:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper$ClientPkgInfo;->c:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readBoolean()Z

    move-result v0

    iput-boolean v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper$ClientPkgInfo;->d:Z

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result p1

    iput p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper$ClientPkgInfo;->e:I

    return-void
.end method

.method a(Ljava/io/DataOutputStream;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper$ClientPkgInfo;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/io/DataOutputStream;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x787

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper$ClientPkgInfo;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper$ClientPkgInfo;->b:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_1

    iput-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper$ClientPkgInfo;->b:Ljava/lang/String;

    :cond_1
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper$ClientPkgInfo;->b:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper$ClientPkgInfo;->c:Ljava/lang/String;

    if-nez v0, :cond_2

    iput-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper$ClientPkgInfo;->c:Ljava/lang/String;

    :cond_2
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper$ClientPkgInfo;->c:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    iget-boolean v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper$ClientPkgInfo;->d:Z

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBoolean(Z)V

    iget v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/PackgeInfoHelper$ClientPkgInfo;->e:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    return-void
.end method
