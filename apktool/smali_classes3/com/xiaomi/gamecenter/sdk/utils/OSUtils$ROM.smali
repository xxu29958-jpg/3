.class public final enum Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ROM"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AmigoOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum ColorOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum EMUI:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum EUI:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum Flyme:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum FuntouchOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum Google:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum H2OS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum HarmonyOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum JOYUI:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum LG:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum Lenovo:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum MIUI:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum NubiaUI:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum Other:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum Qiku360OS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum SamSung:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum Sense:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum SmartisanOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum Sony:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum YuLong:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static final enum YunOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field private static final synthetic c:[Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private a:I

.field private b:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 45

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    const-string v1, "MIUI"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->MIUI:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    const-string v3, "Flyme"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->Flyme:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    const-string v5, "EMUI"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->EMUI:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v5, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    const-string v7, "HarmonyOS"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->HarmonyOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v7, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    const-string v9, "ColorOS"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->ColorOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v9, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    const-string v11, "FuntouchOS"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->FuntouchOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v11, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    const-string v13, "SmartisanOS"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->SmartisanOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v13, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    const-string v15, "EUI"

    move/from16 v16, v2

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->EUI:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v15, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    move/from16 v17, v2

    const-string v2, "Sense"

    move/from16 v18, v4

    const/16 v4, 0x8

    invoke-direct {v15, v2, v4}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->Sense:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v2, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    move/from16 v19, v4

    const-string v4, "AmigoOS"

    move/from16 v20, v6

    const/16 v6, 0x9

    invoke-direct {v2, v4, v6}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->AmigoOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v4, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    move/from16 v21, v6

    const-string v6, "Qiku360OS"

    move/from16 v22, v8

    const/16 v8, 0xa

    invoke-direct {v4, v6, v8}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->Qiku360OS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v6, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    move/from16 v23, v8

    const-string v8, "NubiaUI"

    move/from16 v24, v10

    const/16 v10, 0xb

    invoke-direct {v6, v8, v10}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->NubiaUI:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    move/from16 v25, v10

    const-string v10, "H2OS"

    move/from16 v26, v12

    const/16 v12, 0xc

    invoke-direct {v8, v10, v12}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->H2OS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v10, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    move/from16 v27, v12

    const-string v12, "YunOS"

    move/from16 v28, v14

    const/16 v14, 0xd

    invoke-direct {v10, v12, v14}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->YunOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v12, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    move/from16 v29, v14

    const-string v14, "YuLong"

    move-object/from16 v30, v0

    const/16 v0, 0xe

    invoke-direct {v12, v14, v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v12, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->YuLong:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v14, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    move/from16 v31, v0

    const-string v0, "SamSung"

    move-object/from16 v32, v1

    const/16 v1, 0xf

    invoke-direct {v14, v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v14, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->SamSung:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    move/from16 v33, v1

    const-string v1, "Sony"

    move-object/from16 v34, v2

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->Sony:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    move/from16 v35, v2

    const-string v2, "Lenovo"

    move-object/from16 v36, v0

    const/16 v0, 0x11

    invoke-direct {v1, v2, v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->Lenovo:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v2, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    move/from16 v37, v0

    const-string v0, "LG"

    move-object/from16 v38, v1

    const/16 v1, 0x12

    invoke-direct {v2, v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->LG:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    move/from16 v39, v1

    const-string v1, "Google"

    move-object/from16 v40, v2

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->Google:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    move/from16 v41, v2

    const-string v2, "JOYUI"

    move-object/from16 v42, v0

    const/16 v0, 0x14

    invoke-direct {v1, v2, v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->JOYUI:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    new-instance v2, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    move/from16 v43, v0

    const-string v0, "Other"

    move-object/from16 v44, v1

    const/16 v1, 0x15

    invoke-direct {v2, v0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->Other:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    const/16 v0, 0x16

    new-array v0, v0, [Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    aput-object v30, v0, v16

    aput-object v32, v0, v18

    aput-object v3, v0, v20

    aput-object v5, v0, v22

    aput-object v7, v0, v24

    aput-object v9, v0, v26

    aput-object v11, v0, v28

    aput-object v13, v0, v17

    aput-object v15, v0, v19

    aput-object v34, v0, v21

    aput-object v4, v0, v23

    aput-object v6, v0, v25

    aput-object v8, v0, v27

    aput-object v10, v0, v29

    aput-object v12, v0, v31

    aput-object v14, v0, v33

    aput-object v36, v0, v35

    aput-object v38, v0, v37

    aput-object v40, v0, v39

    aput-object v42, v0, v41

    aput-object v44, v0, v43

    aput-object v2, v0, v1

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->c:[Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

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

    const/4 p1, -0x1

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->a:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    const-class v7, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x779

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    :goto_0
    check-cast p0, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    return-object p0

    :cond_0
    const-class v0, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    goto :goto_0
.end method

.method public static values()[Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, [Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x778

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    :goto_0
    check-cast v0, [Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    return-object v0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->c:[Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    invoke-virtual {v0}, [Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->clone()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0
.end method


# virtual methods
.method a(I)V
    .locals 0

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->a:I

    return-void
.end method

.method a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->b:Ljava/lang/String;

    return-void
.end method

.method public getBaseVersion()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->a:I

    return v0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->b:Ljava/lang/String;

    return-object v0
.end method
