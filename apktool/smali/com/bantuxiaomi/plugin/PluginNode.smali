.class public final enum Lcom/bantuxiaomi/plugin/PluginNode;
.super Ljava/lang/Enum;
.source "PluginNode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/bantuxiaomi/plugin/PluginNode;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AFTER_EXIT:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum AFTER_INIT:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum AFTER_LOGIN:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum AFTER_LOGOUT:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum AFTER_PAY:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum AFTER_SWITCH:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum AT_CALL_EXTEND_FUNCTION:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum BEFOER_CHANNEL_INIT:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum BEFOER_CHANNEL_PAY:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum BEFORE_CHANNEL_EXIT:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum BEFORE_CHANNEL_LOGIN:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum BEFORE_CHANNEL_LOGOUT:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum BEFORE_EXIT:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum BEFORE_INIT:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum BEFORE_LOGIN:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum BEFORE_LOGOUT:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum BEFORE_PAY:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum CALL_AD:Lcom/bantuxiaomi/plugin/PluginNode;

.field private static final synthetic ENUM$VALUES:[Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum ONAPPLICATION_ONCREATE:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum ON_ACTIVITY_RESULT:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum ON_CREATE:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum ON_DESTROY:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum ON_NEW_INTENT:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum ON_PAUSE:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum ON_RESTART:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum ON_RESUME:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum ON_START:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum ON_STOP:Lcom/bantuxiaomi/plugin/PluginNode;

.field public static final enum SET_GAME_ROLE:Lcom/bantuxiaomi/plugin/PluginNode;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 4
    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "CALL_AD"

    invoke-direct {v0, v1, v3}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->CALL_AD:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "AT_CALL_EXTEND_FUNCTION"

    invoke-direct {v0, v1, v4}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->AT_CALL_EXTEND_FUNCTION:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "ONAPPLICATION_ONCREATE"

    invoke-direct {v0, v1, v5}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->ONAPPLICATION_ONCREATE:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "BEFORE_INIT"

    invoke-direct {v0, v1, v6}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_INIT:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "BEFOER_CHANNEL_INIT"

    invoke-direct {v0, v1, v7}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->BEFOER_CHANNEL_INIT:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "AFTER_INIT"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_INIT:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "BEFORE_LOGIN"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_LOGIN:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "BEFORE_CHANNEL_LOGIN"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_CHANNEL_LOGIN:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "AFTER_LOGIN"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_LOGIN:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "AFTER_SWITCH"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_SWITCH:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "BEFORE_LOGOUT"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_LOGOUT:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "BEFORE_CHANNEL_LOGOUT"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_CHANNEL_LOGOUT:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "AFTER_LOGOUT"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_LOGOUT:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "BEFORE_PAY"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_PAY:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "BEFOER_CHANNEL_PAY"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->BEFOER_CHANNEL_PAY:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "AFTER_PAY"

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_PAY:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "BEFORE_EXIT"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_EXIT:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "BEFORE_CHANNEL_EXIT"

    const/16 v2, 0x11

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_CHANNEL_EXIT:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "AFTER_EXIT"

    const/16 v2, 0x12

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_EXIT:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "ON_CREATE"

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->ON_CREATE:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "ON_START"

    const/16 v2, 0x14

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->ON_START:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "ON_RESTART"

    const/16 v2, 0x15

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->ON_RESTART:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "ON_PAUSE"

    const/16 v2, 0x16

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->ON_PAUSE:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "ON_RESUME"

    const/16 v2, 0x17

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->ON_RESUME:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "ON_STOP"

    const/16 v2, 0x18

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->ON_STOP:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "ON_DESTROY"

    const/16 v2, 0x19

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->ON_DESTROY:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "ON_NEW_INTENT"

    const/16 v2, 0x1a

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->ON_NEW_INTENT:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "ON_ACTIVITY_RESULT"

    const/16 v2, 0x1b

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->ON_ACTIVITY_RESULT:Lcom/bantuxiaomi/plugin/PluginNode;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginNode;

    const-string v1, "SET_GAME_ROLE"

    const/16 v2, 0x1c

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginNode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->SET_GAME_ROLE:Lcom/bantuxiaomi/plugin/PluginNode;

    .line 3
    const/16 v0, 0x1d

    new-array v0, v0, [Lcom/bantuxiaomi/plugin/PluginNode;

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->CALL_AD:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v1, v0, v3

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->AT_CALL_EXTEND_FUNCTION:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v1, v0, v4

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->ONAPPLICATION_ONCREATE:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v1, v0, v5

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_INIT:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v1, v0, v6

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginNode;->BEFOER_CHANNEL_INIT:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v1, v0, v7

    const/4 v1, 0x5

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_INIT:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_LOGIN:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_CHANNEL_LOGIN:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_LOGIN:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_SWITCH:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_LOGOUT:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_CHANNEL_LOGOUT:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_LOGOUT:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_PAY:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->BEFOER_CHANNEL_PAY:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0xf

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_PAY:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0x10

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_EXIT:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0x11

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->BEFORE_CHANNEL_EXIT:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0x12

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->AFTER_EXIT:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0x13

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->ON_CREATE:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0x14

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->ON_START:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0x15

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->ON_RESTART:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0x16

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->ON_PAUSE:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0x17

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->ON_RESUME:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0x18

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->ON_STOP:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0x19

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->ON_DESTROY:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->ON_NEW_INTENT:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->ON_ACTIVITY_RESULT:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginNode;->SET_GAME_ROLE:Lcom/bantuxiaomi/plugin/PluginNode;

    aput-object v2, v0, v1

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->ENUM$VALUES:[Lcom/bantuxiaomi/plugin/PluginNode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bantuxiaomi/plugin/PluginNode;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/bantuxiaomi/plugin/PluginNode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/bantuxiaomi/plugin/PluginNode;

    return-object v0
.end method

.method public static values()[Lcom/bantuxiaomi/plugin/PluginNode;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/bantuxiaomi/plugin/PluginNode;->ENUM$VALUES:[Lcom/bantuxiaomi/plugin/PluginNode;

    array-length v1, v0

    new-array v2, v1, [Lcom/bantuxiaomi/plugin/PluginNode;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
