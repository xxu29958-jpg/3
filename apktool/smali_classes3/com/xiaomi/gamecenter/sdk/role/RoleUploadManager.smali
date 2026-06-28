.class public Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager$RoleHandler;,
        Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager$a;
    }
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

.field private static f:Lcom/xiaomi/gamecenter/sdk/entry/MiRoleInfo;


# instance fields
.field private final a:Ljava/lang/String;

.field private final b:I

.field private final c:Ljava/lang/String;

.field private d:Z

.field private e:Lcom/xiaomi/gamecenter/sdk/OnReportListener;

.field private final g:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "RoleUploadManager"

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->a:Ljava/lang/String;

    const/4 v1, 0x1

    iput v1, p0, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->b:I

    const-string v2, "AppEntry"

    iput-object v2, p0, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->c:Ljava/lang/String;

    iput-boolean v1, p0, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->d:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->e:Lcom/xiaomi/gamecenter/sdk/OnReportListener;

    new-instance v1, Landroid/os/HandlerThread;

    invoke-direct {v1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager$RoleHandler;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager$RoleHandler;-><init>(Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->g:Landroid/os/Handler;

    return-void
.end method

.method synthetic constructor <init>(Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;)Lcom/xiaomi/gamecenter/sdk/OnReportListener;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->e:Lcom/xiaomi/gamecenter/sdk/OnReportListener;

    return-object p0
.end method

.method public static a()Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x43f

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;

    return-object v0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager$a;->a()Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;

    move-result-object v0

    return-object v0
.end method

.method static synthetic c()Lcom/xiaomi/gamecenter/sdk/entry/MiRoleInfo;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->f:Lcom/xiaomi/gamecenter/sdk/entry/MiRoleInfo;

    return-object v0
.end method


# virtual methods
.method public a(Lcom/xiaomi/gamecenter/sdk/entry/MiRoleInfo;Lcom/xiaomi/gamecenter/sdk/OnReportListener;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)V
    .locals 10

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    const/4 v9, 0x1

    aput-object p2, v1, v9

    const/4 v2, 0x2

    aput-object p3, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/MiRoleInfo;

    aput-object v0, v6, v8

    const-class v0, Lcom/xiaomi/gamecenter/sdk/OnReportListener;

    aput-object v0, v6, v9

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x440

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RoleUploadManager_uploadRole_begin_firstUpload:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v3, v2, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->d:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "RoleUploadManager"

    invoke-static {v3, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->g:Landroid/os/Handler;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    if-eqz p2, :cond_2

    iput-object p2, v2, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->e:Lcom/xiaomi/gamecenter/sdk/OnReportListener;

    :cond_2
    sput-object p1, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->f:Lcom/xiaomi/gamecenter/sdk/entry/MiRoleInfo;

    iget-boolean p1, v2, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->d:Z

    if-nez p1, :cond_4

    invoke-virtual {v0, v9}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const-string p1, "RoleUploadManager_uploadRole_only_update_roleInfo"

    invoke-static {v3, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_4
    :goto_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/SocketTouch;->a()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->updateTrackId(Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/d;->a()Lcom/xiaomi/gamecenter/sdk/log/d;

    move-result-object p2

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v0

    const-string v4, "role"

    invoke-virtual {p2, v0, v4, p1}, Lcom/xiaomi/gamecenter/sdk/log/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->g:Landroid/os/Handler;

    invoke-virtual {p1, v9}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    const-string v0, "AppEntry"

    invoke-virtual {p2, v0, p3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    invoke-virtual {p1, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, v2, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->d:Z

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean p2, v2, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->d:Z

    if-eqz p2, :cond_5

    iput-boolean v8, v2, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->d:Z

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->g:Landroid/os/Handler;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :cond_5
    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->g:Landroid/os/Handler;

    invoke-virtual {p2, v9}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p2

    if-nez p2, :cond_6

    iget-object p2, v2, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->g:Landroid/os/Handler;

    const-wide/32 v0, 0x493e0

    invoke-virtual {p2, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_6
    :goto_1
    return-void
.end method

.method public b()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->d:Z

    return-void
.end method
