.class public Lcom/bantuxiaomi/ex/ExCollector;
.super Ljava/lang/Object;
.source "ExCollector.java"


# static fields
.field public static a:J = 0x0L

.field public static b:Ljava/lang/String; = null

.field public static c:Ljava/lang/String; = null

.field public static final d:I = 0x493e0

.field private static final e:Ljava/lang/String; = "BaseLib ExC"

.field private static f:Landroid/content/Context;

.field private static g:Z

.field private static h:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/bantuxiaomi/entity/a;",
            ">;"
        }
    .end annotation
.end field

.field private static i:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 27
    const/4 v0, 0x0

    sput-object v0, Lcom/bantuxiaomi/ex/ExCollector;->f:Landroid/content/Context;

    .line 29
    sput-boolean v2, Lcom/bantuxiaomi/ex/ExCollector;->g:Z

    .line 31
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/bantuxiaomi/ex/ExCollector;->a:J

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/ex/ExCollector;->h:Ljava/util/ArrayList;

    .line 35
    sput v2, Lcom/bantuxiaomi/ex/ExCollector;->i:I

    .line 37
    const-string v0, ""

    sput-object v0, Lcom/bantuxiaomi/ex/ExCollector;->b:Ljava/lang/String;

    .line 38
    const-string v0, ""

    sput-object v0, Lcom/bantuxiaomi/ex/ExCollector;->c:Ljava/lang/String;

    .line 40
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()V
    .locals 0

    .prologue
    .line 155
    return-void
.end method

.method static synthetic a(I)V
    .locals 0

    .prologue
    .line 35
    sput p0, Lcom/bantuxiaomi/ex/ExCollector;->i:I

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .locals 5
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 45
    if-nez p0, :cond_1

    .line 46
    :try_start_0
    const-string v2, "BaseLib ExC"

    const-string v3, "=>ExCollector init context is null"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    :cond_0
    :goto_0
    return-void

    .line 50
    :cond_1
    sget-boolean v2, Lcom/bantuxiaomi/ex/ExCollector;->g:Z

    if-nez v2, :cond_0

    .line 56
    sput-object p0, Lcom/bantuxiaomi/ex/ExCollector;->f:Landroid/content/Context;

    invoke-static {p0}, Lcom/bantuxiaomi/ex/b;->a(Landroid/content/Context;)Lcom/bantuxiaomi/ex/b;

    move-result-object v1

    .line 58
    .local v1, "exHandler":Lcom/bantuxiaomi/ex/b;
    if-eqz v1, :cond_2

    .line 59
    invoke-virtual {v1}, Lcom/bantuxiaomi/ex/b;->a()V

    .line 64
    :goto_1
    const/4 v2, 0x1

    sput-boolean v2, Lcom/bantuxiaomi/ex/ExCollector;->g:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 65
    .end local v1    # "exHandler":Lcom/bantuxiaomi/ex/b;
    :catch_0
    move-exception v0

    .line 66
    .local v0, "ex":Ljava/lang/Exception;
    const-string v2, "BaseLib ExC"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "=>ExCollector init Exception = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    invoke-static {v0}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 61
    .end local v0    # "ex":Ljava/lang/Exception;
    .restart local v1    # "exHandler":Lcom/bantuxiaomi/ex/b;
    :cond_2
    :try_start_1
    const-string v2, "BaseLib ExC"

    const-string v3, "=>ExCollector init exHandler is null"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1
.end method

.method static synthetic a(Lcom/bantuxiaomi/entity/a;)V
    .locals 11

    .prologue
    .line 157
    :try_start_0
    const-string v0, "BaseLib ExC"

    const-string v1, "=>doExLogUpload"

    invoke-static {v0, v1}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/bantuxiaomi/ex/ExCollector;->f:Landroid/content/Context;

    if-eqz v0, :cond_0

    if-nez p0, :cond_1

    :cond_0
    const-string v0, "BaseLib ExC"

    const-string v1, "=>doExLogUpload...return"

    invoke-static {v0, v1}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->getInstance()Lcom/bantuxiaomi/net/Connect;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/ex/ExCollector;->f:Landroid/content/Context;

    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/a;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/a;->b()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/bantuxiaomi/ex/ExCollector;->b:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/a;->c()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/a;->d()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/a;->e()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/a;->f()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/a;->g()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcom/bantuxiaomi/ex/ExCollector$1;

    invoke-direct {v10}, Lcom/bantuxiaomi/ex/ExCollector$1;-><init>()V

    invoke-virtual/range {v0 .. v10}, Lcom/bantuxiaomi/net/Connect;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/notifier/h;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "BaseLib ExC"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "=>doExLogUpload Exception = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method static synthetic b()I
    .locals 1

    .prologue
    .line 35
    sget v0, Lcom/bantuxiaomi/ex/ExCollector;->i:I

    return v0
.end method

.method private static b(Lcom/bantuxiaomi/entity/a;)V
    .locals 12
    .param p0, "exInfo"    # Lcom/bantuxiaomi/entity/a;

    .prologue
    .line 159
    :try_start_0
    const-string v0, "BaseLib ExC"

    const-string v1, "=>doExLogUpload"

    invoke-static {v0, v1}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    sget-object v0, Lcom/bantuxiaomi/ex/ExCollector;->f:Landroid/content/Context;

    if-eqz v0, :cond_0

    if-nez p0, :cond_1

    .line 161
    :cond_0
    const-string v0, "BaseLib ExC"

    const-string v1, "=>doExLogUpload...return"

    invoke-static {v0, v1}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    :goto_0
    return-void

    .line 165
    :cond_1
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->getInstance()Lcom/bantuxiaomi/net/Connect;

    move-result-object v0

    sget-object v1, Lcom/bantuxiaomi/ex/ExCollector;->f:Landroid/content/Context;

    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/a;->a()Ljava/lang/String;

    move-result-object v2

    .line 166
    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/a;->b()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/bantuxiaomi/ex/ExCollector;->b:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/a;->c()Ljava/lang/String;

    move-result-object v5

    .line 167
    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/a;->d()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/a;->e()Ljava/lang/String;

    move-result-object v7

    .line 168
    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/a;->f()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0}, Lcom/bantuxiaomi/entity/a;->g()Ljava/lang/String;

    move-result-object v9

    .line 169
    new-instance v10, Lcom/bantuxiaomi/ex/ExCollector$1;

    invoke-direct {v10}, Lcom/bantuxiaomi/ex/ExCollector$1;-><init>()V

    .line 165
    invoke-virtual/range {v0 .. v10}, Lcom/bantuxiaomi/net/Connect;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/notifier/h;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 190
    :catch_0
    move-exception v11

    .line 191
    .local v11, "ex":Ljava/lang/Exception;
    const-string v0, "BaseLib ExC"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "=>doExLogUpload Exception = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    invoke-static {v11}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method static synthetic c()Ljava/util/ArrayList;
    .locals 1

    .prologue
    .line 33
    sget-object v0, Lcom/bantuxiaomi/ex/ExCollector;->h:Ljava/util/ArrayList;

    return-object v0
.end method

.method public static reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V
    .locals 6
    .param p0, "throwable"    # Ljava/lang/Throwable;
    .param p1, "exNode"    # Lcom/bantuxiaomi/ex/ExNode;

    .prologue
    .line 74
    :try_start_0
    const-string v3, "BaseLib ExC"

    const-string v4, "=>reportError"

    invoke-static {v3, v4}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    sget-object v3, Lcom/bantuxiaomi/ex/ExCollector;->f:Landroid/content/Context;

    if-nez v3, :cond_0

    .line 76
    const-string v3, "BaseLib ExC"

    const-string v4, "=>reportError...return"

    invoke-static {v3, v4}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    :goto_0
    return-void

    .line 81
    :cond_0
    invoke-virtual {p1}, Lcom/bantuxiaomi/ex/ExNode;->toString()Ljava/lang/String;

    move-result-object v0

    .line 82
    .local v0, "crashNode":Ljava/lang/String;
    invoke-static {}, Lcom/bantuxiaomi/User;->getInstance()Lcom/bantuxiaomi/User;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/User;->getUserInfo()Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v2

    .line 84
    .local v2, "userInfo":Lcom/bantuxiaomi/entity/UserInfo;
    const-string v3, "BaseLib ExC"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "=>reportError...crashNode:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    if-eqz v2, :cond_2

    .line 89
    invoke-virtual {v2}, Lcom/bantuxiaomi/entity/UserInfo;->getUID()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 90
    invoke-virtual {v2}, Lcom/bantuxiaomi/entity/UserInfo;->getUID()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 91
    invoke-virtual {v2}, Lcom/bantuxiaomi/entity/UserInfo;->getUID()Ljava/lang/String;

    .line 93
    :cond_1
    invoke-virtual {v2}, Lcom/bantuxiaomi/entity/UserInfo;->getUserName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 94
    invoke-virtual {v2}, Lcom/bantuxiaomi/entity/UserInfo;->getUserName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 95
    invoke-virtual {v2}, Lcom/bantuxiaomi/entity/UserInfo;->getUserName()Ljava/lang/String;

    .line 99
    :cond_2
    const-string v3, "BaseLib ExC"

    const-string v4, "=>reportError...saveExLog2Internal"

    invoke-static {v3, v4}, Lcom/bantuxiaomi/utility/h;->a(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 102
    .end local v0    # "crashNode":Ljava/lang/String;
    .end local v2    # "userInfo":Lcom/bantuxiaomi/entity/UserInfo;
    :catch_0
    move-exception v1

    .line 103
    .local v1, "ex":Ljava/lang/Exception;
    const-string v3, "BaseLib ExC"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "=>reportError Exception = "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    invoke-static {v1}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto :goto_0
.end method
