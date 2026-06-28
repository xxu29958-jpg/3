.class Lcom/bantu/trgame/TRGame$14$4;
.super Ljava/lang/Object;
.source "TRGame.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantu/trgame/TRGame$14;->GetProductListCallback(ILjava/lang/String;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bantu/trgame/TRGame$14;

.field final synthetic val$jsonStr:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/bantu/trgame/TRGame$14;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1421
    iput-object p1, p0, Lcom/bantu/trgame/TRGame$14$4;->this$0:Lcom/bantu/trgame/TRGame$14;

    iput-object p2, p0, Lcom/bantu/trgame/TRGame$14$4;->val$jsonStr:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1424
    iget-object v0, p0, Lcom/bantu/trgame/TRGame$14$4;->val$jsonStr:Ljava/lang/String;

    invoke-static {v0}, Lcom/bantu/trgame/TRGame;->nativeJavaCallCppBridge(Ljava/lang/String;)V

    return-void
.end method
