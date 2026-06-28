.class public Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$SSOResultEvent;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SSOResultEvent"
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private a:I

.field private b:J

.field private c:Ljava/lang/String;

.field private d:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;


# direct methods
.method public constructor <init>(JLjava/lang/String;Lcom/xiaomi/gamecenter/sdk/utils/AccountType;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    iput v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$SSOResultEvent;->a:I

    iput-wide p1, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$SSOResultEvent;->b:J

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$SSOResultEvent;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$SSOResultEvent;->d:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$SSOResultEvent;->a:I

    return v0
.end method

.method public b()J
    .locals 2

    iget-wide v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$SSOResultEvent;->b:J

    return-wide v0
.end method

.method public c()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$SSOResultEvent;->c:Ljava/lang/String;

    return-object v0
.end method

.method public d()Lcom/xiaomi/gamecenter/sdk/utils/AccountType;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginEvent$SSOResultEvent;->d:Lcom/xiaomi/gamecenter/sdk/utils/AccountType;

    return-object v0
.end method
