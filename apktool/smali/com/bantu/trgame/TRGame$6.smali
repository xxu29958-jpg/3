.class Lcom/bantu/trgame/TRGame$6;
.super Ljava/lang/Object;
.source "TRGame.java"

# interfaces
.implements Lcom/netease/htprotect/HTPCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantu/trgame/TRGame;->YDInit(Ljava/lang/String;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 491
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(ILjava/lang/String;)V
    .locals 0

    const/16 p2, 0xc8

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    .line 498
    invoke-static {p1}, Lcom/bantu/trgame/TRGame;->access$202(Z)Z

    :cond_0
    return-void
.end method
