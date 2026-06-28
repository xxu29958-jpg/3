.class public Lcom/xiaomi/gamecenter/sdk/a;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "7c0412fdc836095f1b008e45b84a134c"

.field private static final b:Ljava/lang/String; = "cad34f8d7c22b82110763103c6af99e5"

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    move p1, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/a;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, p1

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0xf0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    new-instance p1, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;-><init>()V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/a$1;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/a$1;-><init>()V

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/a$2;

    invoke-direct {v1}, Lcom/xiaomi/gamecenter/sdk/a$2;-><init>()V

    invoke-virtual {p1, p0, v0, v1}, Lcom/xiaomi/gamecenter/sdk/robust/MiPatchManager;->init(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/robust/MiPatchInfoProvider;Lcom/xiaomi/gamecenter/sdk/robust/MiPatchCallback;)V

    return-void
.end method
