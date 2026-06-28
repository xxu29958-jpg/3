.class public Lcom/xiaomi/gamecenter/sdk/milink/LoginBase$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->a(IILcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;

.field final synthetic b:Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase$1;->b:Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase$1;->a:Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3c3

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    iget p1, p1, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;->d:I

    const/16 v0, 0x76

    if-ne p1, v0, :cond_1

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0x91f

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->b()Ljava/lang/String;

    move-result-object p1

    const-string v0, "startMessageVerify_Verify_Success"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase$1;->b:Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->a()V

    return-void

    :cond_1
    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0x920

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->b()Ljava/lang/String;

    move-result-object p1

    const-string v0, "startMessageVerify_Verify_Fail"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase$1;->b:Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    if-eqz p1, :cond_2

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase$1;->b:Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase$1;->a:Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->f()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase$1;->a:Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->a()I

    move-result v1

    invoke-interface {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/b;->a(Ljava/lang/String;I)V

    :cond_2
    :goto_0
    return-void
.end method
