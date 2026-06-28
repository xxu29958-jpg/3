.class public Lcom/swpprotect/sdk/a/a;
.super Ljava/lang/Object;


# instance fields
.field public a:J

.field public b:B

.field public c:B

.field public d:B

.field public e:S

.field public f:S


# direct methods
.method public constructor <init>(JIIIFF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/swpprotect/sdk/a/a;->a:J

    int-to-byte p1, p3

    iput-byte p1, p0, Lcom/swpprotect/sdk/a/a;->b:B

    int-to-byte p1, p4

    iput-byte p1, p0, Lcom/swpprotect/sdk/a/a;->c:B

    int-to-byte p1, p5

    iput-byte p1, p0, Lcom/swpprotect/sdk/a/a;->d:B

    float-to-int p1, p6

    int-to-short p1, p1

    iput-short p1, p0, Lcom/swpprotect/sdk/a/a;->e:S

    float-to-int p1, p7

    int-to-short p1, p1

    iput-short p1, p0, Lcom/swpprotect/sdk/a/a;->f:S

    return-void
.end method
