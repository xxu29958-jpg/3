.class Lcom/swpprotect/sdk/Ladder/JNILadder;
.super Ljava/lang/Object;


# static fields
.field private static a:Lcom/swpprotect/sdk/Ladder/JNILadder;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lcom/swpprotect/sdk/Ladder/JNILadder;
    .locals 1

    sget-object v0, Lcom/swpprotect/sdk/Ladder/JNILadder;->a:Lcom/swpprotect/sdk/Ladder/JNILadder;

    if-nez v0, :cond_0

    new-instance v0, Lcom/swpprotect/sdk/Ladder/JNILadder;

    invoke-direct {v0}, Lcom/swpprotect/sdk/Ladder/JNILadder;-><init>()V

    sput-object v0, Lcom/swpprotect/sdk/Ladder/JNILadder;->a:Lcom/swpprotect/sdk/Ladder/JNILadder;

    :cond_0
    sget-object v0, Lcom/swpprotect/sdk/Ladder/JNILadder;->a:Lcom/swpprotect/sdk/Ladder/JNILadder;

    return-object v0
.end method


# virtual methods
.method public native SA34AA01E60A4B128(II[Ljava/lang/String;)Ljava/lang/String;
.end method

.method public native SAA92271DA8EC9F0F9(II[Ljava/lang/String;)I
.end method
