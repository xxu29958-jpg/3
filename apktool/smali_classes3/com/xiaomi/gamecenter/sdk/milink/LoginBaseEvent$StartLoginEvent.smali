.class public Lcom/xiaomi/gamecenter/sdk/milink/LoginBaseEvent$StartLoginEvent;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/milink/LoginBaseEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StartLoginEvent"
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private a:I

.field private b:Z


# direct methods
.method public constructor <init>(IZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginBaseEvent$StartLoginEvent;->a:I

    iput-boolean p2, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginBaseEvent$StartLoginEvent;->b:Z

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginBaseEvent$StartLoginEvent;->a:I

    return v0
.end method

.method public b()Z
    .locals 1

    iget-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginBaseEvent$StartLoginEvent;->b:Z

    return v0
.end method
