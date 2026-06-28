.class Lcom/bantu/trgame/TRGame$MyInfoReceiver;
.super Ljava/lang/Object;
.source "TRGame.java"

# interfaces
.implements Lcom/netease/htprotect/NetHeartBeat$InfoReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bantu/trgame/TRGame;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MyInfoReceiver"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 528
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bantu/trgame/TRGame$1;)V
    .locals 0

    .line 528
    invoke-direct {p0}, Lcom/bantu/trgame/TRGame$MyInfoReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(ILjava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 531
    invoke-static {p1, p2}, Lcom/bantu/trgame/TRGame;->nativeYDHeartInfoCallback(ILjava/lang/String;)V

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 534
    invoke-static {p1, p2}, Lcom/bantu/trgame/TRGame;->nativeYDHeartInfoCallback(ILjava/lang/String;)V

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 537
    invoke-static {p1, p2}, Lcom/bantu/trgame/TRGame;->nativeYDHeartInfoCallback(ILjava/lang/String;)V

    :cond_2
    return-void
.end method
