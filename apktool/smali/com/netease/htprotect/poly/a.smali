.class public Lcom/netease/htprotect/poly/a;
.super Ljava/lang/Object;


# static fields
.field private static volatile a:Ljava/lang/String;

.field private static volatile b:Ljava/lang/String;

.field private static volatile c:Lcom/netease/htprotect/HTPCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    sput-object p0, Lcom/netease/htprotect/poly/a;->b:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic b(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    sput-object p0, Lcom/netease/htprotect/poly/a;->a:Ljava/lang/String;

    return-object p0
.end method

.method public static c(Landroid/content/Context;)V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/netease/htprotect/poly/a$1;

    invoke-direct {v1, p0}, Lcom/netease/htprotect/poly/a$1;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static d()Ljava/lang/String;
    .locals 3

    sget-object v0, Lcom/netease/htprotect/poly/a;->a:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x24

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "^[0-9A-Fa-f]{8}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{12}$"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_2

    sget-object v0, Lcom/netease/htprotect/poly/a;->a:Ljava/lang/String;

    return-object v0

    :cond_2
    const-string v0, ""

    return-object v0
.end method

.method public static e()I
    .locals 1

    invoke-static {}, Lcom/netease/mobsec/xt/ClickHelper;->get()Lcom/netease/mobsec/xt/ClickHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/netease/mobsec/xt/ClickHelper;->startHook()I

    move-result v0

    return v0
.end method

.method public static f()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/netease/mobsec/xt/ClickHelper;->get()Lcom/netease/mobsec/xt/ClickHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/netease/mobsec/xt/ClickHelper;->getClickInfos()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static g([BLjava/lang/String;Ljava/util/HashMap;II)[B
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;II)[B"
        }
    .end annotation

    const/4 v0, 0x1

    if-ne p3, v0, :cond_0

    invoke-static {p0, p1, p2, p4}, Lcom/netease/htprotect/d/b;->a([BLjava/lang/String;Ljava/util/HashMap;I)[B

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {p0, p1, p2, p4}, Lcom/netease/htprotect/d/b;->b([BLjava/lang/String;Ljava/util/HashMap;I)[B

    move-result-object p0

    return-object p0
.end method

.method public static h(Ljava/lang/String;Ljava/util/HashMap;II)[B
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;II)[B"
        }
    .end annotation

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    invoke-static {p0, p1, p3}, Lcom/netease/htprotect/d/b;->a(Ljava/lang/String;Ljava/util/HashMap;I)[B

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {p0, p1, p3}, Lcom/netease/htprotect/d/b;->b(Ljava/lang/String;Ljava/util/HashMap;I)[B

    move-result-object p0

    return-object p0
.end method

.method public static i()Ljava/lang/String;
    .locals 4

    sget-object v0, Lcom/netease/htprotect/poly/a;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x10

    if-ge v1, v3, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "00000000"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v2, 0x1

    :cond_1
    :goto_0
    if-eqz v2, :cond_2

    sget-object v0, Lcom/netease/htprotect/poly/a;->b:Ljava/lang/String;

    return-object v0

    :cond_2
    const-string v0, ""

    return-object v0
.end method

.method public static j()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/netease/mobsec/vt/ViewTracker;->getData()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static s(Lcom/netease/htprotect/HTPCallback;)V
    .locals 0

    sput-object p0, Lcom/netease/htprotect/poly/a;->c:Lcom/netease/htprotect/HTPCallback;

    return-void
.end method

.method public static y(ILjava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/netease/htprotect/poly/a;->c:Lcom/netease/htprotect/HTPCallback;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/netease/htprotect/poly/a;->c:Lcom/netease/htprotect/HTPCallback;

    invoke-interface {v0, p0, p1}, Lcom/netease/htprotect/HTPCallback;->onReceive(ILjava/lang/String;)V

    :cond_0
    return-void
.end method
