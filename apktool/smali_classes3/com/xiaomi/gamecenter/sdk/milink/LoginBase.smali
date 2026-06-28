.class public abstract Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

.field private static final g:Ljava/lang/String;


# instance fields
.field public a:Landroid/content/Context;

.field public b:J

.field public c:Lcom/xiaomi/gamecenter/sdk/ui/b;

.field public d:Ljava/lang/String;

.field public e:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

.field public f:Z


# direct methods
.method public static synthetic $r8$lambda$fnDd93xGbARQF9H_esnDHuqTxVg(Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;)V
    .locals 0

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->c()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".LoginBase"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->g:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->b:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->d:Ljava/lang/String;

    return-void
.end method

.method static synthetic b()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->g:Ljava/lang/String;

    return-object v0
.end method

.method private synthetic c()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3c2

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->g:Ljava/lang/String;

    const-string v1, "startMessageVerify_continueLogin_begin"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->a:Landroid/content/Context;

    iget-wide v3, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->b:J

    iget-object v5, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->d:Ljava/lang/String;

    iget-object v6, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->e:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    invoke-static {v1, v3, v4, v5, v6}, Lcom/xiaomi/gamecenter/sdk/protocol/MessageFactory;->a(Landroid/content/Context;JLjava/lang/String;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "startMessageVerify_continueLogin_loginInfo\uff1a"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->a(Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3c1

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase$$ExternalSyntheticLambda0;-><init>(Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public a(IILcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;)V
    .locals 11

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v1, 0x2

    aput-object p3, v3, v1

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v2, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v8, v4

    aput-object v2, v8, v0

    const-class v0, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;

    aput-object v0, v8, v1

    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    const/16 v7, 0x3c0

    move-object v4, p0

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->g:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startMessageVerify_riskCode:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startMessageVerify_milinkUid:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, v4, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->b:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startMessageVerify_milinkServiceToken:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v4, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->d:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v2, 0x91d

    invoke-virtual {v1, v2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v1

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "riskCode"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "action"

    invoke-virtual {v1, p1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "uuid"

    iget-wide v2, v4, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->b:J

    invoke-virtual {v1, p1, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    const-string p1, "serviceToken"

    iget-object p2, v4, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->d:Ljava/lang/String;

    invoke-virtual {v1, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v7, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;

    invoke-direct {v7, v1}, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;-><init>(Landroid/os/Bundle;)V

    iget-object v5, v4, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->a:Landroid/content/Context;

    const-class v6, Lcom/xiaomi/gamecenter/sdk/ui/LoginRiskVerifyActivity;

    new-instance v8, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase$1;

    invoke-direct {v8, p0, p3}, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase$1;-><init>(Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;)V

    const/4 v9, 0x0

    iget-object v10, v4, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->e:Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    invoke-static/range {v5 .. v10}, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor;->a(Landroid/content/Context;Ljava/lang/Class;Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$a;ZLcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "startMessageVerify_startActivity_fail"

    invoke-static {v0, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 p2, 0x91e

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    iget-object p1, v4, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    if-eqz p1, :cond_1

    invoke-virtual {p3}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->f()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->a()I

    move-result p3

    invoke-interface {p1, p2, p3}, Lcom/xiaomi/gamecenter/sdk/ui/b;->a(Ljava/lang/String;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method abstract a(Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;)V
.end method

.method public b(Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x3bf

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->a()I

    move-result v0

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->h()I

    move-result v1

    const/16 v3, 0x1f41

    if-eq v0, v3, :cond_8

    const/16 v4, 0x1f42

    if-ne v0, v4, :cond_1

    goto :goto_1

    :cond_1
    const/16 v3, 0x1f44

    if-ne v0, v3, :cond_3

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->f()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string p1, "\u6bcf\u5929\u768422:00 \uff5e \u6b21\u65e58:00\u4e3a\u4f11\u606f\u65f6\u95f4\uff0c\u6839\u636e\u56fd\u5bb6\u76f8\u5173\u89c4\u5b9a\uff0c\u4eca\u5929\u60a8\u5c06\u65e0\u6cd5\u767b\u5f55\u6e38\u620f\uff0c\u8bf7\u6ce8\u610f\u4f11\u606f\u54e6"

    :cond_2
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    invoke-interface {v1, v0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/b;->a(ILjava/lang/String;)V

    return-void

    :cond_3
    const/16 v3, 0x232e

    if-ne v0, v3, :cond_5

    const/16 v3, 0x1b5b

    if-eq v1, v3, :cond_4

    const/16 v3, 0x1f49

    if-ne v1, v3, :cond_5

    :cond_4
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->j()I

    move-result v0

    invoke-virtual {p0, v1, v0, p1}, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->a(IILcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;)V

    return-void

    :cond_5
    iget-boolean v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->f:Z

    if-eqz v1, :cond_7

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->f()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6

    const-string p1, "\u767b\u5f55\u4fe1\u606f\u5f02\u5e38"

    goto :goto_0

    :cond_6
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->f()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-interface {v1, p1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/b;->b(Ljava/lang/String;I)V

    return-void

    :cond_7
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->a()I

    move-result p1

    invoke-interface {v0, v1, p1}, Lcom/xiaomi/gamecenter/sdk/ui/b;->a(Ljava/lang/String;I)V

    return-void

    :cond_8
    :goto_1
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/GameLastLoginInfo;->f()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a

    if-ne v0, v3, :cond_9

    const-string p1, "\u60a8\u4eca\u5929\u6e38\u620f\u65f6\u957f\u5df2\u8d85\u8fc790\u5206\u949f\uff0c\u6839\u636e\u56fd\u5bb6\u76f8\u5173\u89c4\u5b9a\uff0c\u4eca\u5929\u60a8\u5c06\u65e0\u6cd5\u767b\u5f55\u6e38\u620f\uff0c\u8bf7\u6ce8\u610f\u4f11\u606f\uff0c\u660e\u5929\u518d\u6765\u54e6"

    goto :goto_2

    :cond_9
    const-string p1, "\u60a8\u4eca\u5929\u6e38\u620f\u65f6\u957f\u5df2\u8d85\u8fc7180\u5206\u949f\uff0c\u6839\u636e\u56fd\u5bb6\u76f8\u5173\u89c4\u5b9a\uff0c\u4eca\u5929\u60a8\u5c06\u65e0\u6cd5\u767b\u5f55\u6e38\u620f\uff0c\u8bf7\u6ce8\u610f\u4f11\u606f\uff0c\u660e\u5929\u518d\u6765\u54e6"

    :cond_a
    :goto_2
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/milink/LoginBase;->c:Lcom/xiaomi/gamecenter/sdk/ui/b;

    invoke-interface {v1, v0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/b;->a(ILjava/lang/String;)V

    return-void
.end method
