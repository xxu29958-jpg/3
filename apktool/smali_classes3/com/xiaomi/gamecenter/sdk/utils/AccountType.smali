.class public final enum Lcom/xiaomi/gamecenter/sdk/utils/AccountType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/xiaomi/gamecenter/sdk/utils/AccountType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AccountType_CANCEL:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

.field public static final enum AccountType_LOCAL:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

.field public static final enum AccountType_MI:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

.field public static final enum AccountType_MITALK:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

.field public static final enum AccountType_NOACCOUNT:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

.field public static final enum AccountType_QQ:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

.field public static final enum AccountType_WB:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

.field public static final enum AccountType_WX:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

.field public static final enum AccountType_XIAOMIClOUD:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

.field private static final synthetic a:[Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method static constructor <clinit>()V
    .locals 19

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    const-string v1, "AccountType_NOACCOUNT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_NOACCOUNT:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    const-string v3, "AccountType_XIAOMIClOUD"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_XIAOMIClOUD:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    const-string v5, "AccountType_MITALK"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_MITALK:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    new-instance v5, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    const-string v7, "AccountType_LOCAL"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_LOCAL:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    new-instance v7, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    const-string v9, "AccountType_MI"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_MI:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    new-instance v9, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    const-string v11, "AccountType_WX"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_WX:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    new-instance v11, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    const-string v13, "AccountType_QQ"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_QQ:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    new-instance v13, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    const-string v15, "AccountType_WB"

    move/from16 v16, v2

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_WB:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    new-instance v15, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    move/from16 v17, v2

    const-string v2, "AccountType_CANCEL"

    move/from16 v18, v4

    const/16 v4, 0x8

    invoke-direct {v15, v2, v4}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_CANCEL:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    const/16 v2, 0x9

    new-array v2, v2, [Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    aput-object v0, v2, v16

    aput-object v1, v2, v18

    aput-object v3, v2, v6

    aput-object v5, v2, v8

    aput-object v7, v2, v10

    aput-object v9, v2, v12

    aput-object v11, v2, v14

    aput-object v13, v2, v17

    aput-object v15, v2, v4

    sput-object v2, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->a:[Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromInt(I)Lcom/xiaomi/gamecenter/sdk/utils/AccountType;
    .locals 9

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p0}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v3

    const-class v8, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x6cd

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    return-object p0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_XIAOMIClOUD:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->ordinal()I

    move-result v1

    if-ne v1, p0, :cond_1

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_MITALK:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->ordinal()I

    move-result v2

    if-ne v2, p0, :cond_2

    return-object v1

    :cond_2
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_NOACCOUNT:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->ordinal()I

    move-result v2

    if-ne v2, p0, :cond_3

    return-object v1

    :cond_3
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_LOCAL:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->ordinal()I

    move-result v2

    if-ne v2, p0, :cond_4

    return-object v1

    :cond_4
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_MI:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->ordinal()I

    move-result v2

    if-ne v2, p0, :cond_5

    return-object v1

    :cond_5
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_WX:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->ordinal()I

    move-result v2

    if-ne v2, p0, :cond_6

    return-object v1

    :cond_6
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_QQ:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->ordinal()I

    move-result v2

    if-ne v2, p0, :cond_7

    return-object v1

    :cond_7
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_WB:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->ordinal()I

    move-result v2

    if-ne v2, p0, :cond_8

    return-object v1

    :cond_8
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->AccountType_CANCEL:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->ordinal()I

    move-result v2

    if-ne v2, p0, :cond_9

    return-object v1

    :cond_9
    :goto_0
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/utils/AccountType;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    const-class v7, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x6cc

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    :goto_0
    check-cast p0, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    return-object p0

    :cond_0
    const-class v0, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    goto :goto_0
.end method

.method public static values()[Lcom/xiaomi/gamecenter/sdk/utils/AccountType;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, [Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x6cb

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    :goto_0
    check-cast v0, [Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    return-object v0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->a:[Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    invoke-virtual {v0}, [Lcom/xiaomi/gamecenter/sdk/utils/AccountType;->clone()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0
.end method
