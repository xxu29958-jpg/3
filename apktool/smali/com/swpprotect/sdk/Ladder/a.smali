.class public Lcom/swpprotect/sdk/Ladder/a;
.super Ljava/lang/Object;


# instance fields
.field private a:Lcom/swpprotect/sdk/Ladder/JNILadder;

.field private final b:I

.field private final c:I

.field private final d:I

.field private final e:I

.field private final f:I

.field private final g:I

.field private final h:I

.field private final i:I

.field private final j:I

.field private final k:I

.field private final l:I

.field private final m:I

.field private final n:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x65

    iput v0, p0, Lcom/swpprotect/sdk/Ladder/a;->b:I

    const/16 v0, 0x66

    iput v0, p0, Lcom/swpprotect/sdk/Ladder/a;->c:I

    const/16 v0, 0x67

    iput v0, p0, Lcom/swpprotect/sdk/Ladder/a;->d:I

    const/16 v0, 0x68

    iput v0, p0, Lcom/swpprotect/sdk/Ladder/a;->e:I

    const/16 v0, 0xc9

    iput v0, p0, Lcom/swpprotect/sdk/Ladder/a;->f:I

    const/16 v0, 0xca

    iput v0, p0, Lcom/swpprotect/sdk/Ladder/a;->g:I

    const/16 v0, 0x12d

    iput v0, p0, Lcom/swpprotect/sdk/Ladder/a;->h:I

    const/16 v0, 0x321

    iput v0, p0, Lcom/swpprotect/sdk/Ladder/a;->i:I

    const/16 v0, 0x385

    iput v0, p0, Lcom/swpprotect/sdk/Ladder/a;->j:I

    const/16 v0, 0xd2

    iput v0, p0, Lcom/swpprotect/sdk/Ladder/a;->k:I

    const/16 v0, 0xdc

    iput v0, p0, Lcom/swpprotect/sdk/Ladder/a;->l:I

    const/16 v0, 0xdd

    iput v0, p0, Lcom/swpprotect/sdk/Ladder/a;->m:I

    const/16 v0, 0xde

    iput v0, p0, Lcom/swpprotect/sdk/Ladder/a;->n:I

    invoke-static {}, Lcom/swpprotect/sdk/Ladder/JNILadder;->a()Lcom/swpprotect/sdk/Ladder/JNILadder;

    move-result-object v0

    iput-object v0, p0, Lcom/swpprotect/sdk/Ladder/a;->a:Lcom/swpprotect/sdk/Ladder/JNILadder;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 4

    iget-object v0, p0, Lcom/swpprotect/sdk/Ladder/a;->a:Lcom/swpprotect/sdk/Ladder/JNILadder;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/16 v3, 0x321

    invoke-virtual {v0, v3, v1, v2}, Lcom/swpprotect/sdk/Ladder/JNILadder;->SAA92271DA8EC9F0F9(II[Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public final a(Ljava/lang/String;)I
    .locals 3

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/swpprotect/sdk/Ladder/a;->a:Lcom/swpprotect/sdk/Ladder/JNILadder;

    const/16 v1, 0x65

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1}, Lcom/swpprotect/sdk/Ladder/JNILadder;->SAA92271DA8EC9F0F9(II[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    filled-new-array {p1, p2, p3, p4}, [Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/swpprotect/sdk/Ladder/a;->a:Lcom/swpprotect/sdk/Ladder/JNILadder;

    const/16 p3, 0x66

    const/4 p4, 0x0

    invoke-virtual {p2, p3, p4, p1}, Lcom/swpprotect/sdk/Ladder/JNILadder;->SAA92271DA8EC9F0F9(II[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 6

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    move-object v3, p6

    move-object v4, p4

    move-object v5, p5

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/swpprotect/sdk/Ladder/a;->a:Lcom/swpprotect/sdk/Ladder/JNILadder;

    const/16 p3, 0x67

    const/4 p4, 0x0

    invoke-virtual {p2, p3, p4, p1}, Lcom/swpprotect/sdk/Ladder/JNILadder;->SAA92271DA8EC9F0F9(II[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public final a(I)Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/swpprotect/sdk/Ladder/a;->a:Lcom/swpprotect/sdk/Ladder/JNILadder;

    const/16 v1, 0xca

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lcom/swpprotect/sdk/Ladder/JNILadder;->SA34AA01E60A4B128(II[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final a(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/swpprotect/sdk/Ladder/a;->a:Lcom/swpprotect/sdk/Ladder/JNILadder;

    const/16 v1, 0xc9

    invoke-virtual {v0, v1, p2, p1}, Lcom/swpprotect/sdk/Ladder/JNILadder;->SA34AA01E60A4B128(II[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    filled-new-array {p1, p2}, [Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/swpprotect/sdk/Ladder/a;->a:Lcom/swpprotect/sdk/Ladder/JNILadder;

    const/16 v0, 0xd2

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1, p1}, Lcom/swpprotect/sdk/Ladder/JNILadder;->SA34AA01E60A4B128(II[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final b(Ljava/lang/String;)I
    .locals 3

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/swpprotect/sdk/Ladder/a;->a:Lcom/swpprotect/sdk/Ladder/JNILadder;

    const/16 v1, 0x68

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1}, Lcom/swpprotect/sdk/Ladder/JNILadder;->SAA92271DA8EC9F0F9(II[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public final b()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/swpprotect/sdk/Ladder/a;->a:Lcom/swpprotect/sdk/Ladder/JNILadder;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/16 v3, 0xca

    invoke-virtual {v0, v3, v1, v2}, Lcom/swpprotect/sdk/Ladder/JNILadder;->SA34AA01E60A4B128(II[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final c(Ljava/lang/String;)I
    .locals 3

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/swpprotect/sdk/Ladder/a;->a:Lcom/swpprotect/sdk/Ladder/JNILadder;

    const/16 v1, 0xde

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1}, Lcom/swpprotect/sdk/Ladder/JNILadder;->SAA92271DA8EC9F0F9(II[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public final c()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/swpprotect/sdk/Ladder/a;->a:Lcom/swpprotect/sdk/Ladder/JNILadder;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/16 v3, 0xdc

    invoke-virtual {v0, v3, v1, v2}, Lcom/swpprotect/sdk/Ladder/JNILadder;->SA34AA01E60A4B128(II[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final d()I
    .locals 4

    iget-object v0, p0, Lcom/swpprotect/sdk/Ladder/a;->a:Lcom/swpprotect/sdk/Ladder/JNILadder;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/16 v3, 0xdd

    invoke-virtual {v0, v3, v1, v2}, Lcom/swpprotect/sdk/Ladder/JNILadder;->SAA92271DA8EC9F0F9(II[Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public final d(Ljava/lang/String;)I
    .locals 3

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/swpprotect/sdk/Ladder/a;->a:Lcom/swpprotect/sdk/Ladder/JNILadder;

    const/16 v1, 0x385

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1}, Lcom/swpprotect/sdk/Ladder/JNILadder;->SAA92271DA8EC9F0F9(II[Ljava/lang/String;)I

    move-result p1

    return p1
.end method
