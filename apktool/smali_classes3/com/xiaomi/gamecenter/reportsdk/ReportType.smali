.class public final enum Lcom/xiaomi/gamecenter/reportsdk/ReportType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/xiaomi/gamecenter/reportsdk/ReportType;",
        ">;"
    }
.end annotation


# static fields
.field public static final synthetic $VALUES:[Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum BBS:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum BIND:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum COUPON:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum CUSTOM:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum DOWNLOAD:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum FLOATWIN:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum H5GAME:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum HTTP:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum JARCRASH:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum LINK:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum LOGIN:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum MESS:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum MILINK:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum PAY:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum PAYRESULT:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum SDKPUSH:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum SPEEDUP:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum STATISTICS:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum STRATEGY:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum UPDATE:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum VIEW:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum WEBVIEW:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

.field public static final enum WXAPPPAY:Lcom/xiaomi/gamecenter/reportsdk/ReportType;


# direct methods
.method public static constructor <clinit>()V
    .locals 47

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    const-string v1, "STATISTICS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->STATISTICS:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v1, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    const-string v3, "DOWNLOAD"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->DOWNLOAD:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v3, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    const-string v5, "HTTP"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->HTTP:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v5, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    const-string v7, "H5GAME"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->H5GAME:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v7, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    const-string v9, "VIEW"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->VIEW:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v9, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    const-string v11, "LOGIN"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->LOGIN:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v11, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    const-string v13, "PAY"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->PAY:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v13, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    const-string v15, "MESS"

    move/from16 v16, v2

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->MESS:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v15, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    move/from16 v17, v2

    const-string v2, "LINK"

    move/from16 v18, v4

    const/16 v4, 0x8

    invoke-direct {v15, v2, v4}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->LINK:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v2, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    move/from16 v19, v4

    const-string v4, "UPDATE"

    move/from16 v20, v6

    const/16 v6, 0x9

    invoke-direct {v2, v4, v6}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->UPDATE:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v4, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    move/from16 v21, v6

    const-string v6, "FLOATWIN"

    move/from16 v22, v8

    const/16 v8, 0xa

    invoke-direct {v4, v6, v8}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->FLOATWIN:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v6, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    move/from16 v23, v8

    const-string v8, "CUSTOM"

    move/from16 v24, v10

    const/16 v10, 0xb

    invoke-direct {v6, v8, v10}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->CUSTOM:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v8, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    move/from16 v25, v10

    const-string v10, "BBS"

    move/from16 v26, v12

    const/16 v12, 0xc

    invoke-direct {v8, v10, v12}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->BBS:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v10, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    move/from16 v27, v12

    const-string v12, "STRATEGY"

    move/from16 v28, v14

    const/16 v14, 0xd

    invoke-direct {v10, v12, v14}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->STRATEGY:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v12, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    move/from16 v29, v14

    const-string v14, "COUPON"

    move-object/from16 v30, v0

    const/16 v0, 0xe

    invoke-direct {v12, v14, v0}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v12, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->COUPON:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v14, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    move/from16 v31, v0

    const-string v0, "WEBVIEW"

    move-object/from16 v32, v1

    const/16 v1, 0xf

    invoke-direct {v14, v0, v1}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v14, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->WEBVIEW:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    move/from16 v33, v1

    const-string v1, "PAYRESULT"

    move-object/from16 v34, v2

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->PAYRESULT:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v1, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    move/from16 v35, v2

    const-string v2, "SPEEDUP"

    move-object/from16 v36, v0

    const/16 v0, 0x11

    invoke-direct {v1, v2, v0}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->SPEEDUP:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v2, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    move/from16 v37, v0

    const-string v0, "JARCRASH"

    move-object/from16 v38, v1

    const/16 v1, 0x12

    invoke-direct {v2, v0, v1}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->JARCRASH:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    move/from16 v39, v1

    const-string v1, "BIND"

    move-object/from16 v40, v2

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->BIND:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v1, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    move/from16 v41, v2

    const-string v2, "SDKPUSH"

    move-object/from16 v42, v0

    const/16 v0, 0x14

    invoke-direct {v1, v2, v0}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->SDKPUSH:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v2, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    move/from16 v43, v0

    const-string v0, "WXAPPPAY"

    move-object/from16 v44, v1

    const/16 v1, 0x15

    invoke-direct {v2, v0, v1}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->WXAPPPAY:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    move/from16 v45, v1

    const-string v1, "MILINK"

    move-object/from16 v46, v2

    const/16 v2, 0x16

    invoke-direct {v0, v1, v2}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->MILINK:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    const/16 v1, 0x17

    new-array v1, v1, [Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    aput-object v30, v1, v16

    aput-object v32, v1, v18

    aput-object v3, v1, v20

    aput-object v5, v1, v22

    aput-object v7, v1, v24

    aput-object v9, v1, v26

    aput-object v11, v1, v28

    aput-object v13, v1, v17

    aput-object v15, v1, v19

    aput-object v34, v1, v21

    aput-object v4, v1, v23

    aput-object v6, v1, v25

    aput-object v8, v1, v27

    aput-object v10, v1, v29

    aput-object v12, v1, v31

    aput-object v14, v1, v33

    aput-object v36, v1, v35

    aput-object v38, v1, v37

    aput-object v40, v1, v39

    aput-object v42, v1, v41

    aput-object v44, v1, v43

    aput-object v46, v1, v45

    aput-object v0, v1, v2

    sput-object v1, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->$VALUES:[Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromInt(I)Lcom/xiaomi/gamecenter/reportsdk/ReportType;
    .locals 3

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->STATISTICS:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ne p0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->DOWNLOAD:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ne p0, v1, :cond_1

    return-object v0

    :cond_1
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->HTTP:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ne p0, v1, :cond_2

    return-object v0

    :cond_2
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->H5GAME:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ne p0, v1, :cond_3

    return-object v0

    :cond_3
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->VIEW:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ne p0, v1, :cond_4

    return-object v0

    :cond_4
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->LOGIN:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ne p0, v1, :cond_5

    goto :goto_0

    :cond_5
    sget-object v1, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->PAY:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    if-ne p0, v2, :cond_6

    return-object v1

    :cond_6
    sget-object v1, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->MESS:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    if-ne p0, v2, :cond_7

    return-object v1

    :cond_7
    sget-object v1, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->LINK:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    if-ne p0, v2, :cond_8

    return-object v1

    :cond_8
    sget-object v1, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->UPDATE:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    if-ne p0, v2, :cond_9

    return-object v1

    :cond_9
    sget-object v1, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->FLOATWIN:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    if-ne p0, v2, :cond_a

    return-object v1

    :cond_a
    sget-object v1, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->CUSTOM:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    if-ne p0, v2, :cond_b

    return-object v1

    :cond_b
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ne p0, v1, :cond_c

    :goto_0
    return-object v0

    :cond_c
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->BBS:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ne p0, v1, :cond_d

    return-object v0

    :cond_d
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->STRATEGY:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ne p0, v1, :cond_e

    return-object v0

    :cond_e
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->COUPON:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ne p0, v1, :cond_f

    return-object v0

    :cond_f
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->WEBVIEW:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ne p0, v1, :cond_10

    return-object v0

    :cond_10
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->PAYRESULT:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ne p0, v1, :cond_11

    return-object v0

    :cond_11
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->SPEEDUP:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ne p0, v1, :cond_12

    return-object v0

    :cond_12
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->JARCRASH:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ne p0, v1, :cond_13

    return-object v0

    :cond_13
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->BIND:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ne p0, v1, :cond_14

    return-object v0

    :cond_14
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->SDKPUSH:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ne p0, v1, :cond_15

    return-object v0

    :cond_15
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->WXAPPPAY:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ne p0, v1, :cond_16

    return-object v0

    :cond_16
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->MILINK:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ne p0, v1, :cond_17

    return-object v0

    :cond_17
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Create ReportType Illegal value="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/xiaomi/gamecenter/reportsdk/ReportType;
    .locals 1

    const-class v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    return-object p0
.end method

.method public static values()[Lcom/xiaomi/gamecenter/reportsdk/ReportType;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->$VALUES:[Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v0}, [Lcom/xiaomi/gamecenter/reportsdk/ReportType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->DOWNLOAD:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_0

    const-string v0, "download"

    return-object v0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->HTTP:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_1

    const-string v0, "http"

    return-object v0

    :cond_1
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->H5GAME:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_2

    const-string v0, "h5game"

    return-object v0

    :cond_2
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->VIEW:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_3

    const-string v0, "view"

    return-object v0

    :cond_3
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->LOGIN:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_4

    const-string v0, "login"

    return-object v0

    :cond_4
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->PAY:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_5

    const-string v0, "pay"

    return-object v0

    :cond_5
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->MESS:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_6

    const-string v0, "mess"

    return-object v0

    :cond_6
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->LINK:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_7

    const-string v0, "link"

    return-object v0

    :cond_7
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->UPDATE:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_8

    const-string v0, "update"

    return-object v0

    :cond_8
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->FLOATWIN:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_9

    const-string v0, "floatwin"

    return-object v0

    :cond_9
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->CUSTOM:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_a

    const-string v0, "custom"

    return-object v0

    :cond_a
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->BBS:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_b

    const-string v0, "bbs"

    return-object v0

    :cond_b
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->STRATEGY:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_c

    const-string v0, "strategy"

    return-object v0

    :cond_c
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->COUPON:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_d

    const-string v0, "coupon"

    return-object v0

    :cond_d
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->WEBVIEW:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_e

    const-string v0, "webview"

    return-object v0

    :cond_e
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->PAYRESULT:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_f

    const-string v0, "payresult"

    return-object v0

    :cond_f
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->SPEEDUP:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_10

    const-string v0, "speedup"

    return-object v0

    :cond_10
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->JARCRASH:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_11

    const-string v0, "jarcrash"

    return-object v0

    :cond_11
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->BIND:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_12

    const-string v0, "bind"

    return-object v0

    :cond_12
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->SDKPUSH:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_13

    const-string v0, "sdkpush"

    return-object v0

    :cond_13
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->WXAPPPAY:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_14

    const-string v0, "wxapppay"

    return-object v0

    :cond_14
    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->MILINK:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-ne p0, v0, :cond_15

    const-string v0, "milink"

    return-object v0

    :cond_15
    const-string v0, "statistics"

    return-object v0
.end method
