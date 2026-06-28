.class Lcom/bantu/trgame/TRGame$4$1;
.super Ljava/lang/Object;
.source "TRGame.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantu/trgame/TRGame$4;->checkServerTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bantu/trgame/TRGame$4;

.field final synthetic val$jsonStr:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/bantu/trgame/TRGame$4;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 439
    iput-object p1, p0, Lcom/bantu/trgame/TRGame$4$1;->this$0:Lcom/bantu/trgame/TRGame$4;

    iput-object p2, p0, Lcom/bantu/trgame/TRGame$4$1;->val$jsonStr:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 442
    iget-object v0, p0, Lcom/bantu/trgame/TRGame$4$1;->val$jsonStr:Ljava/lang/String;

    invoke-static {v0}, Lcom/bantu/trgame/TRGame;->nativeJavaCallCppBridge(Ljava/lang/String;)V

    return-void
.end method
