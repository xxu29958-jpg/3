.class public Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->resumeScroll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:I

.field final synthetic b:I

.field final synthetic c:Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;II)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView$1;->c:Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

    iput p2, p0, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView$1;->a:I

    iput p3, p0, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView$1;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x756

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView$1;->c:Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->access$100(Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;)Landroid/widget/Scroller;

    move-result-object v3

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView$1;->c:Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->access$000(Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;)I

    move-result v4

    iget v6, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView$1;->a:I

    const/4 v7, 0x0

    iget v8, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView$1;->b:I

    const/4 v5, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/widget/Scroller;->startScroll(IIIII)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView$1;->c:Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->invalidate()V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView$1;->c:Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;->access$202(Lcom/xiaomi/gamecenter/sdk/utils/MarqueeTextView;Z)Z

    return-void
.end method
