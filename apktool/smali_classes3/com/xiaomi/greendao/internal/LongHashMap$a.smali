.class public final Lcom/xiaomi/greendao/internal/LongHashMap$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/greendao/internal/LongHashMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final a:J

.field public b:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field public c:Lcom/xiaomi/greendao/internal/LongHashMap$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/xiaomi/greendao/internal/LongHashMap$a<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(JLjava/lang/Object;Lcom/xiaomi/greendao/internal/LongHashMap$a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JTT;",
            "Lcom/xiaomi/greendao/internal/LongHashMap$a<",
            "TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/xiaomi/greendao/internal/LongHashMap$a;->a:J

    iput-object p3, p0, Lcom/xiaomi/greendao/internal/LongHashMap$a;->b:Ljava/lang/Object;

    iput-object p4, p0, Lcom/xiaomi/greendao/internal/LongHashMap$a;->c:Lcom/xiaomi/greendao/internal/LongHashMap$a;

    return-void
.end method
