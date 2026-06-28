.class public Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x737

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;->c:Landroid/widget/Button;

    const-string v1, "\u5df2\u5b89\u88c5\uff0c\u7ee7\u7eed"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;->a:Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4;->c:Landroid/widget/Button;

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1$1;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1$1;-><init>(Lcom/xiaomi/gamecenter/sdk/utils/HyUtils$4$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
