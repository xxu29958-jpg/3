.class public Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a(Landroid/content/Context;JLjava/lang/String;Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Landroid/widget/Button;

.field final synthetic c:J

.field final synthetic d:Landroid/app/AlertDialog;

.field final synthetic e:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$b;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/Button;JLandroid/app/AlertDialog;Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$b;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$2;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$2;->b:Landroid/widget/Button;

    iput-wide p3, p0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$2;->c:J

    iput-object p5, p0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$2;->d:Landroid/app/AlertDialog;

    iput-object p6, p0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$2;->e:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$b;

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

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$2;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/view/View;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x732

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$2;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->i(Landroid/content/Context;)V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$2$1;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$2$1;-><init>(Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$2;)V

    const-wide/16 v3, 0x12c

    invoke-virtual {p1, v0, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
