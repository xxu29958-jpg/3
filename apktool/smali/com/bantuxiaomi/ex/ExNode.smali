.class public final enum Lcom/bantuxiaomi/ex/ExNode;
.super Ljava/lang/Enum;
.source "ExNode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/bantuxiaomi/ex/ExNode;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CHATFILTER:Lcom/bantuxiaomi/ex/ExNode;

.field private static final synthetic ENUM$VALUES:[Lcom/bantuxiaomi/ex/ExNode;

.field public static final enum EXIT:Lcom/bantuxiaomi/ex/ExNode;

.field public static final enum GAME:Lcom/bantuxiaomi/ex/ExNode;

.field public static final enum GAMESCENARIO:Lcom/bantuxiaomi/ex/ExNode;

.field public static final enum INIT:Lcom/bantuxiaomi/ex/ExNode;

.field public static final enum LOGIN:Lcom/bantuxiaomi/ex/ExNode;

.field public static final enum LOGOUT:Lcom/bantuxiaomi/ex/ExNode;

.field public static final enum PAY:Lcom/bantuxiaomi/ex/ExNode;

.field public static final enum UNCERTAIN:Lcom/bantuxiaomi/ex/ExNode;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .prologue
    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 5
    new-instance v0, Lcom/bantuxiaomi/ex/ExNode;

    const-string v1, "UNCERTAIN"

    invoke-direct {v0, v1, v4, v4}, Lcom/bantuxiaomi/ex/ExNode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bantuxiaomi/ex/ExNode;->UNCERTAIN:Lcom/bantuxiaomi/ex/ExNode;

    new-instance v0, Lcom/bantuxiaomi/ex/ExNode;

    const-string v1, "INIT"

    invoke-direct {v0, v1, v5, v5}, Lcom/bantuxiaomi/ex/ExNode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bantuxiaomi/ex/ExNode;->INIT:Lcom/bantuxiaomi/ex/ExNode;

    new-instance v0, Lcom/bantuxiaomi/ex/ExNode;

    const-string v1, "LOGIN"

    invoke-direct {v0, v1, v6, v6}, Lcom/bantuxiaomi/ex/ExNode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bantuxiaomi/ex/ExNode;->LOGIN:Lcom/bantuxiaomi/ex/ExNode;

    new-instance v0, Lcom/bantuxiaomi/ex/ExNode;

    const-string v1, "PAY"

    invoke-direct {v0, v1, v7, v7}, Lcom/bantuxiaomi/ex/ExNode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bantuxiaomi/ex/ExNode;->PAY:Lcom/bantuxiaomi/ex/ExNode;

    new-instance v0, Lcom/bantuxiaomi/ex/ExNode;

    const-string v1, "GAME"

    invoke-direct {v0, v1, v8, v8}, Lcom/bantuxiaomi/ex/ExNode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bantuxiaomi/ex/ExNode;->GAME:Lcom/bantuxiaomi/ex/ExNode;

    new-instance v0, Lcom/bantuxiaomi/ex/ExNode;

    const-string v1, "LOGOUT"

    const/4 v2, 0x5

    const/4 v3, 0x5

    invoke-direct {v0, v1, v2, v3}, Lcom/bantuxiaomi/ex/ExNode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bantuxiaomi/ex/ExNode;->LOGOUT:Lcom/bantuxiaomi/ex/ExNode;

    new-instance v0, Lcom/bantuxiaomi/ex/ExNode;

    const-string v1, "EXIT"

    const/4 v2, 0x6

    const/4 v3, 0x6

    invoke-direct {v0, v1, v2, v3}, Lcom/bantuxiaomi/ex/ExNode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bantuxiaomi/ex/ExNode;->EXIT:Lcom/bantuxiaomi/ex/ExNode;

    new-instance v0, Lcom/bantuxiaomi/ex/ExNode;

    const-string v1, "GAMESCENARIO"

    const/4 v2, 0x7

    .line 6
    const/4 v3, 0x7

    invoke-direct {v0, v1, v2, v3}, Lcom/bantuxiaomi/ex/ExNode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bantuxiaomi/ex/ExNode;->GAMESCENARIO:Lcom/bantuxiaomi/ex/ExNode;

    new-instance v0, Lcom/bantuxiaomi/ex/ExNode;

    const-string v1, "CHATFILTER"

    const/16 v2, 0x8

    const/16 v3, 0x8

    invoke-direct {v0, v1, v2, v3}, Lcom/bantuxiaomi/ex/ExNode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bantuxiaomi/ex/ExNode;->CHATFILTER:Lcom/bantuxiaomi/ex/ExNode;

    .line 4
    const/16 v0, 0x9

    new-array v0, v0, [Lcom/bantuxiaomi/ex/ExNode;

    sget-object v1, Lcom/bantuxiaomi/ex/ExNode;->UNCERTAIN:Lcom/bantuxiaomi/ex/ExNode;

    aput-object v1, v0, v4

    sget-object v1, Lcom/bantuxiaomi/ex/ExNode;->INIT:Lcom/bantuxiaomi/ex/ExNode;

    aput-object v1, v0, v5

    sget-object v1, Lcom/bantuxiaomi/ex/ExNode;->LOGIN:Lcom/bantuxiaomi/ex/ExNode;

    aput-object v1, v0, v6

    sget-object v1, Lcom/bantuxiaomi/ex/ExNode;->PAY:Lcom/bantuxiaomi/ex/ExNode;

    aput-object v1, v0, v7

    sget-object v1, Lcom/bantuxiaomi/ex/ExNode;->GAME:Lcom/bantuxiaomi/ex/ExNode;

    aput-object v1, v0, v8

    const/4 v1, 0x5

    sget-object v2, Lcom/bantuxiaomi/ex/ExNode;->LOGOUT:Lcom/bantuxiaomi/ex/ExNode;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/bantuxiaomi/ex/ExNode;->EXIT:Lcom/bantuxiaomi/ex/ExNode;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/bantuxiaomi/ex/ExNode;->GAMESCENARIO:Lcom/bantuxiaomi/ex/ExNode;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/bantuxiaomi/ex/ExNode;->CHATFILTER:Lcom/bantuxiaomi/ex/ExNode;

    aput-object v2, v0, v1

    sput-object v0, Lcom/bantuxiaomi/ex/ExNode;->ENUM$VALUES:[Lcom/bantuxiaomi/ex/ExNode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .param p3, "_value"    # I

    .prologue
    .line 12
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 13
    iput p3, p0, Lcom/bantuxiaomi/ex/ExNode;->value:I

    .line 14
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bantuxiaomi/ex/ExNode;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/bantuxiaomi/ex/ExNode;

    return-object v0
.end method

.method public static values()[Lcom/bantuxiaomi/ex/ExNode;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/bantuxiaomi/ex/ExNode;->ENUM$VALUES:[Lcom/bantuxiaomi/ex/ExNode;

    array-length v1, v0

    new-array v2, v1, [Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 19
    iget v0, p0, Lcom/bantuxiaomi/ex/ExNode;->value:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final value()I
    .locals 1

    .prologue
    .line 23
    iget v0, p0, Lcom/bantuxiaomi/ex/ExNode;->value:I

    return v0
.end method
