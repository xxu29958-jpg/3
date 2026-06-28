.class public final enum Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum STATE_10_MIN_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

.field public static final enum STATE_10_MIN_TO_10_PM:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

.field public static final enum STATE_20_MIN_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

.field public static final enum STATE_20_MIN_TO_10_PM:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

.field public static final enum STATE_5_MIN_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

.field public static final enum STATE_5_MIN_TO_10_PM:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

.field public static final enum STATE_APP_BACKGROUND:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

.field public static final enum STATE_APP_FOREGROUND:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

.field public static final enum STATE_CAN_NOT_PLAY:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

.field public static final enum STATE_NO_TIME_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

.field public static final enum STATE_VISITOR_NO_TIME_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

.field private static final synthetic b:[Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private a:I


# direct methods
.method static constructor <clinit>()V
    .locals 24

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    const-string v1, "STATE_APP_BACKGROUND"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_APP_BACKGROUND:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    const-string v4, "STATE_APP_FOREGROUND"

    const/4 v5, 0x2

    invoke-direct {v1, v4, v3, v5}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_APP_FOREGROUND:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    new-instance v4, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    const-string v6, "STATE_5_MIN_LEFT"

    const/4 v7, 0x3

    invoke-direct {v4, v6, v5, v7}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_5_MIN_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    new-instance v6, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    const-string v8, "STATE_10_MIN_LEFT"

    const/4 v9, 0x4

    invoke-direct {v6, v8, v7, v9}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_10_MIN_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    new-instance v8, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    const-string v10, "STATE_20_MIN_LEFT"

    const/4 v11, 0x5

    invoke-direct {v8, v10, v9, v11}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_20_MIN_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    new-instance v10, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    const-string v12, "STATE_NO_TIME_LEFT"

    const/4 v13, 0x6

    invoke-direct {v10, v12, v11, v13}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;-><init>(Ljava/lang/String;II)V

    sput-object v10, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_NO_TIME_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    new-instance v12, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    const-string v14, "STATE_5_MIN_TO_10_PM"

    const/4 v15, 0x7

    invoke-direct {v12, v14, v13, v15}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;-><init>(Ljava/lang/String;II)V

    sput-object v12, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_5_MIN_TO_10_PM:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    new-instance v14, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    move/from16 v16, v2

    const-string v2, "STATE_10_MIN_TO_10_PM"

    move/from16 v17, v3

    const/16 v3, 0x8

    invoke-direct {v14, v2, v15, v3}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;-><init>(Ljava/lang/String;II)V

    sput-object v14, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_10_MIN_TO_10_PM:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    new-instance v2, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    move/from16 v18, v5

    const-string v5, "STATE_20_MIN_TO_10_PM"

    move/from16 v19, v7

    const/16 v7, 0x9

    invoke-direct {v2, v5, v3, v7}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_20_MIN_TO_10_PM:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    new-instance v5, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    move/from16 v20, v3

    const-string v3, "STATE_CAN_NOT_PLAY"

    move/from16 v21, v9

    const/16 v9, 0xa

    invoke-direct {v5, v3, v7, v9}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_CAN_NOT_PLAY:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    move/from16 v22, v7

    const-string v7, "STATE_VISITOR_NO_TIME_LEFT"

    move/from16 v23, v11

    const/16 v11, 0xc

    invoke-direct {v3, v7, v9, v11}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_VISITOR_NO_TIME_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    const/16 v7, 0xb

    new-array v7, v7, [Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    aput-object v0, v7, v16

    aput-object v1, v7, v17

    aput-object v4, v7, v18

    aput-object v6, v7, v19

    aput-object v8, v7, v21

    aput-object v10, v7, v23

    aput-object v12, v7, v13

    aput-object v14, v7, v15

    aput-object v2, v7, v20

    aput-object v5, v7, v22

    aput-object v3, v7, v9

    sput-object v7, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->b:[Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->a:I

    return-void
.end method

.method public static fromInt(I)Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;
    .locals 10

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p0}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v0, v2, v9

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v9

    const-class v8, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x1a4

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    return-object p0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->values()[Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    move-result-object v0

    array-length v1, v0

    :goto_0
    if-ge v9, v1, :cond_2

    aget-object v2, v0, v9

    iget v3, v2, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->a:I

    if-ne v3, p0, :cond_1

    return-object v2

    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " is not a type of MiAntiState"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    const-class v7, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x1a3

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    :goto_0
    check-cast p0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    return-object p0

    :cond_0
    const-class v0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    goto :goto_0
.end method

.method public static values()[Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, [Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x1a2

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    :goto_0
    check-cast v0, [Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    return-object v0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->b:[Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-virtual {v0}, [Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->clone()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0
.end method


# virtual methods
.method public toInt()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->a:I

    return v0
.end method
