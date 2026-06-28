.class public final enum Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/ui/UiUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SchemeType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum GAMECENTER:Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

.field public static final enum HTTP:Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

.field public static final enum MIBICENTER:Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

.field public static final enum MIGAMESDK:Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

.field public static final enum MISERVICESDK:Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

.field public static final enum UNKNOW:Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

.field private static final synthetic a:[Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    const-string v1, "GAMECENTER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;->GAMECENTER:Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    const-string v3, "MIBICENTER"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;->MIBICENTER:Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    const-string v5, "HTTP"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;->HTTP:Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    new-instance v5, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    const-string v7, "UNKNOW"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;->UNKNOW:Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    new-instance v7, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    const-string v9, "MIGAMESDK"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;->MIGAMESDK:Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    new-instance v9, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    const-string v11, "MISERVICESDK"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;->MISERVICESDK:Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    const/4 v11, 0x6

    new-array v11, v11, [Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    aput-object v0, v11, v2

    aput-object v1, v11, v4

    aput-object v3, v11, v6

    aput-object v5, v11, v8

    aput-object v7, v11, v10

    aput-object v9, v11, v12

    sput-object v11, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;->a:[Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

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

.method public static valueOf(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v2

    const-class v7, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x515

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    :goto_0
    check-cast p0, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    return-object p0

    :cond_0
    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    goto :goto_0
.end method

.method public static values()[Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, [Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x514

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    :goto_0
    check-cast v0, [Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    return-object v0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;->a:[Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;

    invoke-virtual {v0}, [Lcom/xiaomi/gamecenter/sdk/ui/UiUtils$SchemeType;->clone()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0
.end method
