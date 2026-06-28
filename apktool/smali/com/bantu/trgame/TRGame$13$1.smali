.class Lcom/bantu/trgame/TRGame$13$1;
.super Ljava/lang/Object;
.source "TRGame.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantu/trgame/TRGame$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bantu/trgame/TRGame$13;


# direct methods
.method constructor <init>(Lcom/bantu/trgame/TRGame$13;)V
    .locals 0

    .line 1297
    iput-object p1, p0, Lcom/bantu/trgame/TRGame$13$1;->this$0:Lcom/bantu/trgame/TRGame$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1301
    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-static {}, Lcom/bantu/trgame/TRGame;->userCenterExit()V

    return-void
.end method
