.class public Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/ui/notice/listener/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/util/Queue;

.field final synthetic c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;Ljava/lang/String;Ljava/util/Queue;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler$1;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler$1;->b:Ljava/util/Queue;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;Z)V
    .locals 10

    new-instance v0, Ljava/lang/Byte;

    invoke-direct {v0, p2}, Ljava/lang/Byte;-><init>(B)V

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v9, 0x1

    aput-object v0, v2, v9

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler$1;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    aput-object v0, v7, v3

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v9

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x3e4

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/NoticeHelper;->a()Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/NoticeHelper;

    move-result-object v0

    iget-object v1, v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler$1;->a:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;->a()Ljava/lang/String;

    move-result-object p1

    xor-int/2addr p2, v9

    invoke-virtual {v0, v1, p1, p2}, Lcom/xiaomi/gamecenter/sdk/ui/notice/utils/NoticeHelper;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler$1;->b:Ljava/util/Queue;

    invoke-interface {p1}, Ljava/util/Queue;->size()I

    move-result p1

    if-lez p1, :cond_1

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler$1;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;

    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler$1;->b:Ljava/util/Queue;

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->a(Ljava/util/Queue;)V

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler$1;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/a;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler$1;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/notice/a;->a()V

    return-void

    :cond_1
    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler$1;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;

    const/4 p2, 0x0

    iput-object p2, p1, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->a:Lcom/xiaomi/gamecenter/sdk/protocol/result/NoticeConfig;

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler$1;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;

    iput-object p2, p1, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->b:Ljava/util/Queue;

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler$1;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/a;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler$1;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->b(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/notice/a;->b()V

    :cond_2
    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler$1;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->d(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/RequestListener;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, v3, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler$1;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;

    iget-object p1, p1, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager$NoticeHandler;->c:Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;->d(Lcom/xiaomi/gamecenter/sdk/notice/NoticeManager;)Lcom/xiaomi/gamecenter/sdk/notice/RequestListener;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/notice/RequestListener;->a()V

    :cond_3
    :goto_0
    return-void
.end method
