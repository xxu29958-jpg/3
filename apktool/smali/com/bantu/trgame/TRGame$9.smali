.class Lcom/bantu/trgame/TRGame$9;
.super Ljava/lang/Object;
.source "TRGame.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantu/trgame/TRGame;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bantu/trgame/TRGame;


# direct methods
.method constructor <init>(Lcom/bantu/trgame/TRGame;)V
    .locals 0

    .line 661
    iput-object p1, p0, Lcom/bantu/trgame/TRGame$9;->this$0:Lcom/bantu/trgame/TRGame;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 664
    invoke-static {}, Lcom/bantu/trgame/TRGame;->requestPermissionSuccess()V

    return-void
.end method
