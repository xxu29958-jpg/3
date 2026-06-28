.class public Lcom/bantuxiaomi/Platform;
.super Ljava/lang/Object;
.source "QuickSDK.java"


# static fields
.field private static a:Lcom/bantuxiaomi/Platform;


# instance fields
.field private b:Lcom/bantuxiaomi/notifier/InitNotifier;

.field private c:Lcom/bantuxiaomi/notifier/LoginNotifier;

.field private d:Lcom/bantuxiaomi/notifier/LogoutNotifier;

.field private e:Lcom/bantuxiaomi/notifier/ExitNotifier;

.field private f:Lcom/bantuxiaomi/notifier/PayNotifier;

.field private g:Lcom/bantuxiaomi/notifier/ChargeNotifier;

.field private h:Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 21
    const/4 v0, 0x0

    sput-object v0, Lcom/bantuxiaomi/Platform;->a:Lcom/bantuxiaomi/Platform;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object v0, p0, Lcom/bantuxiaomi/Platform;->b:Lcom/bantuxiaomi/notifier/InitNotifier;

    .line 24
    iput-object v0, p0, Lcom/bantuxiaomi/Platform;->c:Lcom/bantuxiaomi/notifier/LoginNotifier;

    .line 25
    iput-object v0, p0, Lcom/bantuxiaomi/Platform;->d:Lcom/bantuxiaomi/notifier/LogoutNotifier;

    .line 26
    iput-object v0, p0, Lcom/bantuxiaomi/Platform;->e:Lcom/bantuxiaomi/notifier/ExitNotifier;

    .line 27
    iput-object v0, p0, Lcom/bantuxiaomi/Platform;->f:Lcom/bantuxiaomi/notifier/PayNotifier;

    .line 28
    iput-object v0, p0, Lcom/bantuxiaomi/Platform;->g:Lcom/bantuxiaomi/notifier/ChargeNotifier;

    .line 29
    iput-object v0, p0, Lcom/bantuxiaomi/Platform;->h:Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;

    .line 33
    return-void
.end method

.method static synthetic a(Lcom/bantuxiaomi/Platform;)Lcom/bantuxiaomi/notifier/LoginNotifier;
    .locals 1

    .prologue
    .line 24
    iget-object v0, p0, Lcom/bantuxiaomi/Platform;->c:Lcom/bantuxiaomi/notifier/LoginNotifier;

    return-object v0
.end method

.method public static getInstance()Lcom/bantuxiaomi/Platform;
    .locals 1

    .prologue
    .line 41
    sget-object v0, Lcom/bantuxiaomi/Platform;->a:Lcom/bantuxiaomi/Platform;

    if-nez v0, :cond_0

    .line 42
    new-instance v0, Lcom/bantuxiaomi/Platform;

    invoke-direct {v0}, Lcom/bantuxiaomi/Platform;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/Platform;->a:Lcom/bantuxiaomi/Platform;

    .line 44
    :cond_0
    sget-object v0, Lcom/bantuxiaomi/Platform;->a:Lcom/bantuxiaomi/Platform;

    return-object v0
.end method


# virtual methods
.method public getChargeNotifier()Lcom/bantuxiaomi/notifier/ChargeNotifier;
    .locals 1

    .prologue
    .line 226
    iget-object v0, p0, Lcom/bantuxiaomi/Platform;->g:Lcom/bantuxiaomi/notifier/ChargeNotifier;

    return-object v0
.end method

.method public getExitNotifier()Lcom/bantuxiaomi/notifier/ExitNotifier;
    .locals 1

    .prologue
    .line 208
    iget-object v0, p0, Lcom/bantuxiaomi/Platform;->e:Lcom/bantuxiaomi/notifier/ExitNotifier;

    return-object v0
.end method

.method public getInitNotifier()Lcom/bantuxiaomi/notifier/InitNotifier;
    .locals 1

    .prologue
    .line 181
    iget-object v0, p0, Lcom/bantuxiaomi/Platform;->b:Lcom/bantuxiaomi/notifier/InitNotifier;

    return-object v0
.end method

.method public getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;
    .locals 1

    .prologue
    .line 190
    iget-object v0, p0, Lcom/bantuxiaomi/Platform;->c:Lcom/bantuxiaomi/notifier/LoginNotifier;

    return-object v0
.end method

.method public getLogoutNotifier()Lcom/bantuxiaomi/notifier/LogoutNotifier;
    .locals 1

    .prologue
    .line 199
    iget-object v0, p0, Lcom/bantuxiaomi/Platform;->d:Lcom/bantuxiaomi/notifier/LogoutNotifier;

    return-object v0
.end method

.method public getPayNotifier()Lcom/bantuxiaomi/notifier/PayNotifier;
    .locals 1

    .prologue
    .line 217
    iget-object v0, p0, Lcom/bantuxiaomi/Platform;->f:Lcom/bantuxiaomi/notifier/PayNotifier;

    return-object v0
.end method

.method public getSwitchAccountNotifier()Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;
    .locals 1

    .prologue
    .line 236
    iget-object v0, p0, Lcom/bantuxiaomi/Platform;->h:Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;

    if-nez v0, :cond_0

    .line 237
    new-instance v0, Lcom/bantuxiaomi/Platform$1;

    invoke-direct {v0, p0}, Lcom/bantuxiaomi/Platform$1;-><init>(Lcom/bantuxiaomi/Platform;)V

    iput-object v0, p0, Lcom/bantuxiaomi/Platform;->h:Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;

    .line 261
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/Platform;->h:Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;

    return-object v0
.end method

.method public isLandscape()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 172
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/utility/AppConfig;->isLandScape()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public isShowExitDialog()Z
    .locals 1

    .prologue
    .line 163
    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Sdk;->isSDKShowExitDialog()Z

    move-result v0

    return v0
.end method

.method public setChargeNotifier(Lcom/bantuxiaomi/notifier/ChargeNotifier;)Lcom/bantuxiaomi/Platform;
    .locals 1
    .param p1, "notifier"    # Lcom/bantuxiaomi/notifier/ChargeNotifier;

    .prologue
    .line 131
    iput-object p1, p0, Lcom/bantuxiaomi/Platform;->g:Lcom/bantuxiaomi/notifier/ChargeNotifier;

    .line 132
    sget-object v0, Lcom/bantuxiaomi/Platform;->a:Lcom/bantuxiaomi/Platform;

    return-object v0
.end method

.method public setDebugMode(Z)Lcom/bantuxiaomi/Platform;
    .locals 1
    .param p1, "debugMode"    # Z

    .prologue
    .line 54
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bantuxiaomi/utility/AppConfig;->setDebugMode(Z)V

    .line 55
    sget-object v0, Lcom/bantuxiaomi/Platform;->a:Lcom/bantuxiaomi/Platform;

    return-object v0
.end method

.method public setExitNotifier(Lcom/bantuxiaomi/notifier/ExitNotifier;)Lcom/bantuxiaomi/Platform;
    .locals 1
    .param p1, "notifier"    # Lcom/bantuxiaomi/notifier/ExitNotifier;

    .prologue
    .line 109
    new-instance v0, Lcom/bantuxiaomi/notifier/a;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/notifier/a;-><init>(Lcom/bantuxiaomi/notifier/ExitNotifier;)V

    iput-object v0, p0, Lcom/bantuxiaomi/Platform;->e:Lcom/bantuxiaomi/notifier/ExitNotifier;

    .line 110
    sget-object v0, Lcom/bantuxiaomi/Platform;->a:Lcom/bantuxiaomi/Platform;

    return-object v0
.end method

.method public setInitNotifier(Lcom/bantuxiaomi/notifier/InitNotifier;)Lcom/bantuxiaomi/Platform;
    .locals 1
    .param p1, "notifier"    # Lcom/bantuxiaomi/notifier/InitNotifier;

    .prologue
    .line 76
    new-instance v0, Lcom/bantuxiaomi/notifier/b;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/notifier/b;-><init>(Lcom/bantuxiaomi/notifier/InitNotifier;)V

    iput-object v0, p0, Lcom/bantuxiaomi/Platform;->b:Lcom/bantuxiaomi/notifier/InitNotifier;

    .line 77
    sget-object v0, Lcom/bantuxiaomi/Platform;->a:Lcom/bantuxiaomi/Platform;

    return-object v0
.end method

.method public setIsLandScape(Z)Lcom/bantuxiaomi/Platform;
    .locals 1
    .param p1, "isLandScape"    # Z

    .prologue
    .line 65
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bantuxiaomi/utility/AppConfig;->setIsLandScape(Z)V

    .line 66
    sget-object v0, Lcom/bantuxiaomi/Platform;->a:Lcom/bantuxiaomi/Platform;

    return-object v0
.end method

.method public setLoginNotifier(Lcom/bantuxiaomi/notifier/LoginNotifier;)Lcom/bantuxiaomi/Platform;
    .locals 1
    .param p1, "notifier"    # Lcom/bantuxiaomi/notifier/LoginNotifier;

    .prologue
    .line 87
    new-instance v0, Lcom/bantuxiaomi/notifier/c;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/notifier/c;-><init>(Lcom/bantuxiaomi/notifier/LoginNotifier;)V

    iput-object v0, p0, Lcom/bantuxiaomi/Platform;->c:Lcom/bantuxiaomi/notifier/LoginNotifier;

    .line 88
    sget-object v0, Lcom/bantuxiaomi/Platform;->a:Lcom/bantuxiaomi/Platform;

    return-object v0
.end method

.method public setLogoutNotifier(Lcom/bantuxiaomi/notifier/LogoutNotifier;)Lcom/bantuxiaomi/Platform;
    .locals 1
    .param p1, "notifier"    # Lcom/bantuxiaomi/notifier/LogoutNotifier;

    .prologue
    .line 98
    new-instance v0, Lcom/bantuxiaomi/notifier/d;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/notifier/d;-><init>(Lcom/bantuxiaomi/notifier/LogoutNotifier;)V

    iput-object v0, p0, Lcom/bantuxiaomi/Platform;->d:Lcom/bantuxiaomi/notifier/LogoutNotifier;

    .line 99
    sget-object v0, Lcom/bantuxiaomi/Platform;->a:Lcom/bantuxiaomi/Platform;

    return-object v0
.end method

.method public setPayNotifier(Lcom/bantuxiaomi/notifier/PayNotifier;)Lcom/bantuxiaomi/Platform;
    .locals 1
    .param p1, "notifier"    # Lcom/bantuxiaomi/notifier/PayNotifier;

    .prologue
    .line 120
    new-instance v0, Lcom/bantuxiaomi/notifier/e;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/notifier/e;-><init>(Lcom/bantuxiaomi/notifier/PayNotifier;)V

    iput-object v0, p0, Lcom/bantuxiaomi/Platform;->f:Lcom/bantuxiaomi/notifier/PayNotifier;

    .line 121
    sget-object v0, Lcom/bantuxiaomi/Platform;->a:Lcom/bantuxiaomi/Platform;

    return-object v0
.end method

.method public setShowExitDialog(Z)Lcom/bantuxiaomi/Platform;
    .locals 1
    .param p1, "dialogShow"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 154
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bantuxiaomi/utility/AppConfig;->setShowExistDialog(Z)V

    .line 155
    sget-object v0, Lcom/bantuxiaomi/Platform;->a:Lcom/bantuxiaomi/Platform;

    return-object v0
.end method

.method public setSwitchAccountNotifier(Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;)Lcom/bantuxiaomi/Platform;
    .locals 1
    .param p1, "notifier"    # Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;

    .prologue
    .line 142
    new-instance v0, Lcom/bantuxiaomi/notifier/f;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/notifier/f;-><init>(Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;)V

    iput-object v0, p0, Lcom/bantuxiaomi/Platform;->h:Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;

    .line 143
    sget-object v0, Lcom/bantuxiaomi/Platform;->a:Lcom/bantuxiaomi/Platform;

    return-object v0
.end method
