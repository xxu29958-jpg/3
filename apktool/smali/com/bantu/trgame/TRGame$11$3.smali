.class Lcom/bantu/trgame/TRGame$11$3;
.super Ljava/lang/Object;
.source "TRGame.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantu/trgame/TRGame$11;->InitCallback(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/bantu/trgame/TRGame$11;


# direct methods
.method constructor <init>(Lcom/bantu/trgame/TRGame$11;)V
    .locals 0

    .line 1097
    iput-object p1, p0, Lcom/bantu/trgame/TRGame$11$3;->this$1:Lcom/bantu/trgame/TRGame$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 1100
    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sget-object v0, Lcom/bantu/trgame/TRGame;->SDKAppId:Ljava/lang/String;

    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sget-object v1, Lcom/bantu/trgame/TRGame;->DeviceId:Ljava/lang/String;

    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sget v2, Lcom/bantu/trgame/TRGame;->SDKEnvType:I

    const/4 v3, 0x1

    const-string v4, ""

    const-string v5, ""

    invoke-static/range {v0 .. v5}, Lcom/bantu/trgame/TRGame;->initUserCenter(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
