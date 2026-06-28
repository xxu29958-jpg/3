.class public final enum Lcom/bantuxiaomi/plugin/PluginStatus;
.super Ljava/lang/Enum;
.source "PluginStatus.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/bantuxiaomi/plugin/PluginStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lcom/bantuxiaomi/plugin/PluginStatus;

.field public static final enum EXIT_FAILED:Lcom/bantuxiaomi/plugin/PluginStatus;

.field public static final enum EXIT_SUCCESS:Lcom/bantuxiaomi/plugin/PluginStatus;

.field public static final enum INIT_FAILED:Lcom/bantuxiaomi/plugin/PluginStatus;

.field public static final enum INIT_SUCCESS:Lcom/bantuxiaomi/plugin/PluginStatus;

.field public static final enum LOGIN_CANCEL:Lcom/bantuxiaomi/plugin/PluginStatus;

.field public static final enum LOGIN_FAILED:Lcom/bantuxiaomi/plugin/PluginStatus;

.field public static final enum LOGIN_SUCCESS:Lcom/bantuxiaomi/plugin/PluginStatus;

.field public static final enum LOGOUT_FAILED:Lcom/bantuxiaomi/plugin/PluginStatus;

.field public static final enum LOGOUT_SUCCESS:Lcom/bantuxiaomi/plugin/PluginStatus;

.field public static final enum ONAPPLICATION_ONCREATE:Lcom/bantuxiaomi/plugin/PluginStatus;

.field public static final enum PAY_CANCEL:Lcom/bantuxiaomi/plugin/PluginStatus;

.field public static final enum PAY_FAILED:Lcom/bantuxiaomi/plugin/PluginStatus;

.field public static final enum PAY_SUCCESS:Lcom/bantuxiaomi/plugin/PluginStatus;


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
    new-instance v0, Lcom/bantuxiaomi/plugin/PluginStatus;

    const-string v1, "ONAPPLICATION_ONCREATE"

    invoke-direct {v0, v1, v3}, Lcom/bantuxiaomi/plugin/PluginStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginStatus;->ONAPPLICATION_ONCREATE:Lcom/bantuxiaomi/plugin/PluginStatus;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginStatus;

    const-string v1, "INIT_SUCCESS"

    invoke-direct {v0, v1, v4}, Lcom/bantuxiaomi/plugin/PluginStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginStatus;->INIT_SUCCESS:Lcom/bantuxiaomi/plugin/PluginStatus;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginStatus;

    const-string v1, "INIT_FAILED"

    invoke-direct {v0, v1, v5}, Lcom/bantuxiaomi/plugin/PluginStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginStatus;->INIT_FAILED:Lcom/bantuxiaomi/plugin/PluginStatus;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginStatus;

    const-string v1, "LOGIN_SUCCESS"

    invoke-direct {v0, v1, v6}, Lcom/bantuxiaomi/plugin/PluginStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginStatus;->LOGIN_SUCCESS:Lcom/bantuxiaomi/plugin/PluginStatus;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginStatus;

    const-string v1, "LOGIN_CANCEL"

    invoke-direct {v0, v1, v7}, Lcom/bantuxiaomi/plugin/PluginStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginStatus;->LOGIN_CANCEL:Lcom/bantuxiaomi/plugin/PluginStatus;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginStatus;

    const-string v1, "LOGIN_FAILED"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginStatus;->LOGIN_FAILED:Lcom/bantuxiaomi/plugin/PluginStatus;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginStatus;

    const-string v1, "LOGOUT_SUCCESS"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginStatus;->LOGOUT_SUCCESS:Lcom/bantuxiaomi/plugin/PluginStatus;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginStatus;

    const-string v1, "LOGOUT_FAILED"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginStatus;->LOGOUT_FAILED:Lcom/bantuxiaomi/plugin/PluginStatus;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginStatus;

    const-string v1, "PAY_SUCCESS"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginStatus;->PAY_SUCCESS:Lcom/bantuxiaomi/plugin/PluginStatus;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginStatus;

    const-string v1, "PAY_CANCEL"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginStatus;->PAY_CANCEL:Lcom/bantuxiaomi/plugin/PluginStatus;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginStatus;

    const-string v1, "PAY_FAILED"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginStatus;->PAY_FAILED:Lcom/bantuxiaomi/plugin/PluginStatus;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginStatus;

    const-string v1, "EXIT_SUCCESS"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginStatus;->EXIT_SUCCESS:Lcom/bantuxiaomi/plugin/PluginStatus;

    new-instance v0, Lcom/bantuxiaomi/plugin/PluginStatus;

    const-string v1, "EXIT_FAILED"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lcom/bantuxiaomi/plugin/PluginStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginStatus;->EXIT_FAILED:Lcom/bantuxiaomi/plugin/PluginStatus;

    .line 3
    const/16 v0, 0xd

    new-array v0, v0, [Lcom/bantuxiaomi/plugin/PluginStatus;

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginStatus;->ONAPPLICATION_ONCREATE:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v1, v0, v3

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginStatus;->INIT_SUCCESS:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v1, v0, v4

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginStatus;->INIT_FAILED:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v1, v0, v5

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginStatus;->LOGIN_SUCCESS:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v1, v0, v6

    sget-object v1, Lcom/bantuxiaomi/plugin/PluginStatus;->LOGIN_CANCEL:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v1, v0, v7

    const/4 v1, 0x5

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginStatus;->LOGIN_FAILED:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginStatus;->LOGOUT_SUCCESS:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginStatus;->LOGOUT_FAILED:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginStatus;->PAY_SUCCESS:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginStatus;->PAY_CANCEL:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginStatus;->PAY_FAILED:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginStatus;->EXIT_SUCCESS:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Lcom/bantuxiaomi/plugin/PluginStatus;->EXIT_FAILED:Lcom/bantuxiaomi/plugin/PluginStatus;

    aput-object v2, v0, v1

    sput-object v0, Lcom/bantuxiaomi/plugin/PluginStatus;->ENUM$VALUES:[Lcom/bantuxiaomi/plugin/PluginStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bantuxiaomi/plugin/PluginStatus;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/bantuxiaomi/plugin/PluginStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/bantuxiaomi/plugin/PluginStatus;

    return-object v0
.end method

.method public static values()[Lcom/bantuxiaomi/plugin/PluginStatus;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/bantuxiaomi/plugin/PluginStatus;->ENUM$VALUES:[Lcom/bantuxiaomi/plugin/PluginStatus;

    array-length v1, v0

    new-array v2, v1, [Lcom/bantuxiaomi/plugin/PluginStatus;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
