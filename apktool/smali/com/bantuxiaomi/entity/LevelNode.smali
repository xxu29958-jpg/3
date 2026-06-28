.class public final enum Lcom/bantuxiaomi/entity/LevelNode;
.super Ljava/lang/Enum;
.source "LevelNode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/bantuxiaomi/entity/LevelNode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lcom/bantuxiaomi/entity/LevelNode;

.field public static final enum LEVEL_FAIL:Lcom/bantuxiaomi/entity/LevelNode;

.field public static final enum LEVEL_START:Lcom/bantuxiaomi/entity/LevelNode;

.field public static final enum LEVEL_SUCCESS:Lcom/bantuxiaomi/entity/LevelNode;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x0

    const/4 v3, 0x2

    const/4 v2, 0x1

    .line 4
    new-instance v0, Lcom/bantuxiaomi/entity/LevelNode;

    const-string v1, "LEVEL_START"

    invoke-direct {v0, v1, v4, v2}, Lcom/bantuxiaomi/entity/LevelNode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bantuxiaomi/entity/LevelNode;->LEVEL_START:Lcom/bantuxiaomi/entity/LevelNode;

    new-instance v0, Lcom/bantuxiaomi/entity/LevelNode;

    const-string v1, "LEVEL_SUCCESS"

    invoke-direct {v0, v1, v2, v3}, Lcom/bantuxiaomi/entity/LevelNode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bantuxiaomi/entity/LevelNode;->LEVEL_SUCCESS:Lcom/bantuxiaomi/entity/LevelNode;

    new-instance v0, Lcom/bantuxiaomi/entity/LevelNode;

    const-string v1, "LEVEL_FAIL"

    invoke-direct {v0, v1, v3, v5}, Lcom/bantuxiaomi/entity/LevelNode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bantuxiaomi/entity/LevelNode;->LEVEL_FAIL:Lcom/bantuxiaomi/entity/LevelNode;

    .line 3
    new-array v0, v5, [Lcom/bantuxiaomi/entity/LevelNode;

    sget-object v1, Lcom/bantuxiaomi/entity/LevelNode;->LEVEL_START:Lcom/bantuxiaomi/entity/LevelNode;

    aput-object v1, v0, v4

    sget-object v1, Lcom/bantuxiaomi/entity/LevelNode;->LEVEL_SUCCESS:Lcom/bantuxiaomi/entity/LevelNode;

    aput-object v1, v0, v2

    sget-object v1, Lcom/bantuxiaomi/entity/LevelNode;->LEVEL_FAIL:Lcom/bantuxiaomi/entity/LevelNode;

    aput-object v1, v0, v3

    sput-object v0, Lcom/bantuxiaomi/entity/LevelNode;->ENUM$VALUES:[Lcom/bantuxiaomi/entity/LevelNode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .param p3, "_value"    # I

    .prologue
    .line 10
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 11
    iput p3, p0, Lcom/bantuxiaomi/entity/LevelNode;->value:I

    .line 12
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bantuxiaomi/entity/LevelNode;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/bantuxiaomi/entity/LevelNode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/bantuxiaomi/entity/LevelNode;

    return-object v0
.end method

.method public static values()[Lcom/bantuxiaomi/entity/LevelNode;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/bantuxiaomi/entity/LevelNode;->ENUM$VALUES:[Lcom/bantuxiaomi/entity/LevelNode;

    array-length v1, v0

    new-array v2, v1, [Lcom/bantuxiaomi/entity/LevelNode;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 17
    iget v0, p0, Lcom/bantuxiaomi/entity/LevelNode;->value:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final value()I
    .locals 1

    .prologue
    .line 21
    iget v0, p0, Lcom/bantuxiaomi/entity/LevelNode;->value:I

    return v0
.end method
