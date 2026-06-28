.class Lcom/bantu/trgame/TRGame$3;
.super Ljava/lang/Object;
.source "TRGame.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantu/trgame/TRGame;->startGetServerCertificate(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 279
    iput-object p1, p0, Lcom/bantu/trgame/TRGame$3;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 283
    sget-object v0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sget-object v0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    iget-object v1, p0, Lcom/bantu/trgame/TRGame$3;->val$url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bantu/trgame/TRGame;->getCertificateFingerprint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bantu/trgame/TRGame;->access$002(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method
