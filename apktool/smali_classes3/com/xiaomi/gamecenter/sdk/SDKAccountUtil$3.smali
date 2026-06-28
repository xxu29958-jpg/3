.class public Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->b(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Landroid/app/Activity;

.field final synthetic b:Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;Landroid/app/Activity;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3;->b:Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3;->a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x126

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v1

    const/16 v3, 0xd

    iput v3, v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginStep:I

    sput-boolean v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->IS_LOGGED_IN:Z

    new-array v1, v0, [B

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;

    invoke-direct {v3}, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;-><init>()V

    iget-object v4, v3, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;->c:Landroid/os/Bundle;

    const-string v5, "islogout"

    invoke-virtual {v4, v5, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object v4, v3, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;->c:Landroid/os/Bundle;

    const-string v5, "uploadindex"

    sget-object v6, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil;->a:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "MiGameSDK"

    const-string v5, "open_login_account_page"

    invoke-static {v4, v5}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/MiClassKey;->d:Ljava/lang/String;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/ui/c;->b(Ljava/lang/String;)V

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3;->a:Landroid/app/Activity;

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/ui/MiClassKey;->d:Ljava/lang/String;

    new-instance v6, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3$1;

    invoke-direct {v6, p0, v3, v1}, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3$1;-><init>(Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3;Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;[B)V

    const/4 v7, 0x1

    invoke-static {v4, v5, v3, v6, v7}, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransferUtils;->a(Landroid/content/Context;Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$a;Z)V

    monitor-enter v1

    :try_start_0
    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_4

    :catch_0
    :goto_0
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/ui/MiClassKey;->d:Ljava/lang/String;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/c;->a(Ljava/lang/String;)V

    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;->c:Landroid/os/Bundle;

    const-string v4, "account"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;

    iget-object v4, v3, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;->c:Landroid/os/Bundle;

    const-string v5, "accountType"

    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    iget-object v5, v3, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;->c:Landroid/os/Bundle;

    const-string v6, "uid"

    invoke-virtual {v5, v6}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    const-string v8, "MiGameSDK"

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "end_login_account_page_info="

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, "|accountType="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "|errcode="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, v3, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;->d:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x0

    if-nez v1, :cond_4

    iget v4, v3, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;->d:I

    const/16 v5, -0xf

    if-ne v4, v5, :cond_1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v1

    iput v0, v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginStep:I

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3;->a:Landroid/app/Activity;

    const-string v3, "wechat"

    invoke-virtual {v0, v1, v3}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->miLoginAsync(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    :cond_1
    iget v4, v3, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;->d:I

    const/16 v5, -0x10

    if-ne v4, v5, :cond_2

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v1

    iput v0, v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginStep:I

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3;->a:Landroid/app/Activity;

    const-string v3, "weibo"

    invoke-virtual {v0, v1, v3}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->miLoginAsync(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    :cond_2
    iget v4, v3, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;->d:I

    const/16 v5, -0x11

    if-ne v4, v5, :cond_3

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v1

    iput v0, v1, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->lastLoginStep:I

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v0

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3;->a:Landroid/app/Activity;

    invoke-virtual {v0, v1, v8}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->miLoginAsync(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    :cond_3
    new-instance v4, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v4}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v5, 0x7ff

    goto/16 :goto_1

    :cond_4
    iget v9, v3, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;->d:I

    if-nez v9, :cond_5

    const-string v9, "MiGameSDK"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "pkgName:"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v11, v2, Lcom/xiaomi/gamecenter/sdk/SDKAccountUtil$3;->a:Landroid/app/Activity;

    invoke-virtual {v11}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ",code:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v11, v3, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;->d:I

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v9, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v9}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v10, 0x14

    invoke-virtual {v9, v10}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v9

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->step(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v4

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->fuid(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v4

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v4

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    new-instance v4, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v4}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v5, 0x7fd

    invoke-virtual {v4, v5}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v4

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v4

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    new-instance v4, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v4}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v5, 0x834

    invoke-virtual {v4, v5}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v4

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v4

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v4

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getMiAppInfo()Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->setAccount(Lcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->b()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;

    move-result-object v4

    invoke-virtual {v4, v8}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/b;->a(Lcom/xiaomi/gamecenter/sdk/entry/UserLevelAndVipInfo;)V

    sput-boolean v7, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->IS_LOGGED_IN:Z

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->getInstance()Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->l()V

    goto :goto_2

    :cond_5
    iget v4, v3, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;->d:I

    const/16 v5, -0xc

    if-ne v4, v5, :cond_6

    new-instance v4, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v4}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v5, 0xa

    goto :goto_1

    :cond_6
    new-instance v4, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v4}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v5, 0x7fe

    :goto_1
    invoke-virtual {v4, v5}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v4

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v4

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    :goto_2
    if-nez v1, :cond_7

    sput-boolean v0, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->IS_LOGGED_IN:Z

    const-string v0, "MIO-LoginInfo"

    const-string v4, "Login_failed:MiAccountInfo_is_null"

    goto :goto_3

    :cond_7
    sput-boolean v7, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->IS_LOGGED_IN:Z

    const-string v0, "MIO-LoginInfo"

    const-string v4, "Login_success"

    :goto_3
    invoke-static {v0, v4}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget v0, v3, Lcom/xiaomi/gamecenter/sdk/ui/ActionTransfor$DataAction;->d:I

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->finishLoginProcess(ILcom/xiaomi/gamecenter/sdk/entry/MiAccountInfo;)V

    return-void

    :goto_4
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method
