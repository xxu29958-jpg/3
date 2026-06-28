.class public Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$17;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/MiFloatPosition;

.field final synthetic b:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/MiFloatPosition;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$17;->b:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$17;->a:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/MiFloatPosition;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    const-string v0, "mifloat_logic"

    const-string v1, "game_main"

    const-string v2, "showFloat"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    sget-object v6, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$17;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v9, v3, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x0

    const/16 v8, 0x5bd

    move-object v5, p0

    invoke-static/range {v4 .. v10}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v4

    iget-boolean v4, v4, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v4, :cond_0

    goto/16 :goto_0

    :cond_0
    :try_start_0
    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->mFloatView:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatView;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/e;->a(Landroid/view/View;)V

    iget-object v4, v5, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$17;->b:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->f(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;)Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$MiFloatHandler;

    move-result-object v4

    const/16 v6, 0x3eb

    invoke-virtual {v4, v6}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$MiFloatHandler;->removeMessages(I)V

    iget-object v4, v5, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$17;->b:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->f(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;)Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$MiFloatHandler;

    move-result-object v4

    const/16 v6, 0x3e9

    invoke-virtual {v4, v6}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$MiFloatHandler;->removeMessages(I)V

    iget-object v4, v5, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$17;->b:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->f(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;)Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$MiFloatHandler;

    move-result-object v4

    const/16 v6, 0x3f4

    invoke-virtual {v4, v6}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$MiFloatHandler;->removeMessages(I)V

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->mFloatView:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatView;

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatView;->e()V

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->mFloatView:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatView;

    invoke-virtual {v4, v3}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatView;->setVisibility(I)V

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->mFloatView:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatView;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatView;->clearAnimation()V

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    invoke-direct {v3}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;-><init>()V

    invoke-virtual {v3, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageName(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventName(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    move-result-object v3

    const-string v4, "100"

    invoke-virtual {v3, v4}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventId(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    move-result-object v3

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackPV(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;)V

    iget-object v3, v5, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$17;->b:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->t(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;)Landroid/widget/FrameLayout;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    instance-of v3, v3, Landroid/app/NativeActivity;

    if-eqz v3, :cond_1

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    invoke-direct {v3}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;-><init>()V

    invoke-virtual {v3, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageName(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventName(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    move-result-object v0

    const-string v1, "104"

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventId(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackPV(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;)V

    :cond_1
    iget-object v0, v5, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$17;->b:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->t(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;)Landroid/widget/FrameLayout;

    move-result-object v0

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->mFloatView:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatView;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->mFloatView:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatView;

    iget-object v1, v5, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$17;->a:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/MiFloatPosition;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/MiFloatPosition;->a()I

    move-result v1

    iget-object v3, v5, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$17;->a:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/MiFloatPosition;

    invoke-virtual {v3}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/MiFloatPosition;->b()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatView;->b(II)V

    iget-object v0, v5, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$17;->b:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->l(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->m()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v5, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$17;->a:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/utils/MiFloatPosition;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v5, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$17;->b:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;Z)Z

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/report/MiFloatDataReport;->a()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method
