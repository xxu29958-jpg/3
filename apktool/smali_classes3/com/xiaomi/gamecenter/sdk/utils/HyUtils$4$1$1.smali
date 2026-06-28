.class public Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p1, Landroid/view/View;

    aput-object p1, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x738

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    sget-object p1, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    const-string v0, "\u9000\u7ef4\u5f39\u7a97\u7528\u6237\u70b9\u51fb-\u5df2\u5b89\u88c5"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0x83b

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->exception(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/Client;->d(Landroid/content/Context;)I

    move-result p1

    int-to-long v0, p1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeConfig;->getInstance()Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeConfig;->getConfig()Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/SdkServiceUpgradeBean;->getMinVersion()J

    move-result-wide v3

    cmp-long p1, v0, v3

    if-lez p1, :cond_1

    const-wide/16 v3, 0x0

    cmp-long p1, v0, v3

    if-eqz p1, :cond_1

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;->d:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;->e:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$a;

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$a;->a()V

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    const-string v0, "\u9000\u7ef4\u7b56\u7565\u6e38\u620f\u670d\u52a1\u5347\u7ea7\u6210\u529f"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0x83c

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->exception(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    return-void

    :cond_1
    sget-object p1, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    const-string v0, "\u9000\u7ef4\u5f39\u7a97\u6e38\u620f\u670d\u52a1\u672a\u5347\u7ea7"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0x83d

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->exception(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;->b:Landroid/content/Context;

    const-string v0, "\u8bf7\u5347\u7ea7\u540e\u7ee7\u7eed"

    invoke-static {p1, v0, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->i(Landroid/content/Context;)V

    return-void
.end method
