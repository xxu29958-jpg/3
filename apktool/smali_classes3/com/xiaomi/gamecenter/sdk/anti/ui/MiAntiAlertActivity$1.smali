.class public Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->a()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity$1;->b:Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity$1;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p1, Landroid/view/View;

    aput-object p1, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x214

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity$1;->b:Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;

    iget p1, p1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->l:I

    if-ne p1, v0, :cond_1

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity$1;->b:Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->d(Ljava/lang/String;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity$1;->b:Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->a(Ljava/lang/String;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity$1;->b:Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->finish()V

    return-void

    :cond_1
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity$1;->b:Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;

    iget p1, p1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->l:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity$1;->b:Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->i:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity$1;->a:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/xiaomi/gamecenter/sdk/ServiceClient;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method
