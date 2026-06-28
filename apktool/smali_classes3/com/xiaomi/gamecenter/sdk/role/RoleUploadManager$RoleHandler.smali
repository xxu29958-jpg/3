.class public Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager$RoleHandler;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RoleHandler"
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;


# direct methods
.method public constructor <init>(Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager$RoleHandler;->a:Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public dispatchMessage(Landroid/os/Message;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager$RoleHandler;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v4, Landroid/os/Message;

    aput-object v4, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x441

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget v1, p1, Landroid/os/Message;->what:I

    if-ne v1, v0, :cond_7

    const-string v0, "Role_upload_start"

    const-string v1, "RoleUploadManager"

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v3, "AppEntry"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;

    if-eqz p1, :cond_6

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->c()Lcom/xiaomi/gamecenter/sdk/entry/MiRoleInfo;

    move-result-object v0

    if-eqz v0, :cond_6

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v3, 0x915

    invoke-virtual {v0, v3}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    const-string v0, "RoleHandler_uploadRole_by_local_begin"

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->c()Lcom/xiaomi/gamecenter/sdk/entry/MiRoleInfo;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/xiaomi/gamecenter/sdk/protocol/MessageFactory;->a(Lcom/xiaomi/gamecenter/sdk/entry/MiRoleInfo;Lcom/xiaomi/gamecenter/sdk/entry/MiAppEntry;)I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "RoleHandler_uploadRole_by_local_end_ret:"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0xc8

    if-ne p1, v0, :cond_2

    const-string p1, "RoleHandler_uploadRole_by_local_success_return_to_CP"

    invoke-static {v1, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager$RoleHandler;->a:Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->a(Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;)Lcom/xiaomi/gamecenter/sdk/OnReportListener;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager$RoleHandler;->a:Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->a(Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;)Lcom/xiaomi/gamecenter/sdk/OnReportListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/OnReportListener;->onSuccess()V

    :cond_1
    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0x918

    :goto_0
    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    :goto_1
    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    goto :goto_2

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "RoleHandler_uploadRole_by_local_fail_return_to_CP_retCode="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_4

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager$RoleHandler;->a:Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->a(Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;)Lcom/xiaomi/gamecenter/sdk/OnReportListener;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager$RoleHandler;->a:Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->a(Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;)Lcom/xiaomi/gamecenter/sdk/OnReportListener;

    move-result-object p1

    const/16 v0, -0x7c

    invoke-interface {p1, v0}, Lcom/xiaomi/gamecenter/sdk/OnReportListener;->onFailure(I)V

    :cond_3
    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0x924

    goto :goto_0

    :cond_4
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager$RoleHandler;->a:Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->a(Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;)Lcom/xiaomi/gamecenter/sdk/OnReportListener;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager$RoleHandler;->a:Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;->a(Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;)Lcom/xiaomi/gamecenter/sdk/OnReportListener;

    move-result-object v0

    const/16 v3, -0x7a

    invoke-interface {v0, v3}, Lcom/xiaomi/gamecenter/sdk/OnReportListener;->onFailure(I)V

    :cond_5
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v3, 0x919

    invoke-virtual {v0, v3}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->trackId(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    goto :goto_1

    :cond_6
    :goto_2
    const-string p1, "RoleHandler_MSG_ROLO_UPLOAD_end"

    invoke-static {v1, p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/d;->a()Lcom/xiaomi/gamecenter/sdk/log/d;

    move-result-object p1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->appInfo:Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "role"

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/d;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_7
    invoke-super {p0, p1}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    return-void
.end method
