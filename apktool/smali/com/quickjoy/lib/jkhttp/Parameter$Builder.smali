.class public Lcom/quickjoy/lib/jkhttp/Parameter$Builder;
.super Ljava/lang/Object;
.source "Parameter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/quickjoy/lib/jkhttp/Parameter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/quickjoy/lib/jkhttp/Parameter$Builder;->a:Ljava/util/HashMap;

    .line 48
    return-void
.end method


# virtual methods
.method public addParameter(Ljava/lang/String;Ljava/lang/Object;)Lcom/quickjoy/lib/jkhttp/Parameter$Builder;
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;

    .prologue
    .line 51
    iget-object v0, p0, Lcom/quickjoy/lib/jkhttp/Parameter$Builder;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    return-object p0
.end method

.method public build()Lcom/quickjoy/lib/jkhttp/Parameter;
    .locals 1

    .prologue
    .line 56
    new-instance v0, Lcom/quickjoy/lib/jkhttp/Parameter;

    invoke-direct {v0, p0}, Lcom/quickjoy/lib/jkhttp/Parameter;-><init>(Lcom/quickjoy/lib/jkhttp/Parameter$Builder;)V

    return-object v0
.end method
