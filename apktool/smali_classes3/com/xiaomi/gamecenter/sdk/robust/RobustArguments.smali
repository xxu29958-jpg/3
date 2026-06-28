.class public Lcom/xiaomi/gamecenter/sdk/robust/RobustArguments;
.super Ljava/lang/Object;


# instance fields
.field public current:Ljava/lang/Object;

.field public isStatic:Z

.field public methodNumber:I

.field public paramsArray:[Ljava/lang/Object;

.field public paramsClassTypes:[Ljava/lang/Class;

.field public returnType:Ljava/lang/Class;


# direct methods
.method public constructor <init>([Ljava/lang/Object;Ljava/lang/Object;ZI[Ljava/lang/Class;Ljava/lang/Class;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/robust/RobustArguments;->paramsArray:[Ljava/lang/Object;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/robust/RobustArguments;->current:Ljava/lang/Object;

    iput-boolean p3, p0, Lcom/xiaomi/gamecenter/sdk/robust/RobustArguments;->isStatic:Z

    iput p4, p0, Lcom/xiaomi/gamecenter/sdk/robust/RobustArguments;->methodNumber:I

    iput-object p5, p0, Lcom/xiaomi/gamecenter/sdk/robust/RobustArguments;->paramsClassTypes:[Ljava/lang/Class;

    iput-object p6, p0, Lcom/xiaomi/gamecenter/sdk/robust/RobustArguments;->returnType:Ljava/lang/Class;

    return-void
.end method
