.class public final enum Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;
.super Ljava/lang/Enum;
.source "HwGameSDK.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/android/hwgamesdk/HwGameSDK;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "GameScene"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

.field public static final enum GAME_INSCENE:Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

.field public static final enum GAME_LAUNCH_BEGIN:Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

.field public static final enum GAME_LAUNCH_END:Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

.field public static final enum GAME_SCENECHANGE_BEGIN:Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

.field public static final enum GAME_SCENECHANGE_END:Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 149
    new-instance v0, Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

    const-string v1, "GAME_LAUNCH_BEGIN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;->GAME_LAUNCH_BEGIN:Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

    .line 150
    new-instance v1, Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

    const-string v2, "GAME_LAUNCH_END"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;->GAME_LAUNCH_END:Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

    .line 151
    new-instance v2, Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

    const-string v3, "GAME_SCENECHANGE_BEGIN"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;->GAME_SCENECHANGE_BEGIN:Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

    .line 152
    new-instance v3, Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

    const-string v4, "GAME_SCENECHANGE_END"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;->GAME_SCENECHANGE_END:Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

    .line 153
    new-instance v4, Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

    const-string v5, "GAME_INSCENE"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;->GAME_INSCENE:Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

    .line 147
    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

    move-result-object v0

    sput-object v0, Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;->ENUM$VALUES:[Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 147
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;
    .locals 1

    .line 1
    const-class v0, Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

    return-object p0
.end method

.method public static values()[Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;
    .locals 4

    .line 1
    sget-object v0, Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;->ENUM$VALUES:[Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

    array-length v1, v0

    new-array v2, v1, [Lcom/huawei/android/hwgamesdk/HwGameSDK$GameScene;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
