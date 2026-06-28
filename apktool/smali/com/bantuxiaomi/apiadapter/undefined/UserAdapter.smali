.class public Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;
.super Ljava/lang/Object;
.source "UserAdapter.java"

# interfaces
.implements Lcom/bantuxiaomi/apiadapter/IUserAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$a;
    }
.end annotation


# instance fields
.field private a:Lcom/bantuxiaomi/entity/UserInfo;

.field private final b:Ljava/lang/String;

.field private c:Lcom/bantuxiaomi/apiadapter/channel/check/q;

.field private d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

.field private e:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->a:Lcom/bantuxiaomi/entity/UserInfo;

    .line 31
    const-string v0, "quicksdk apiadapter.undefined"

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->b:Ljava/lang/String;

    .line 37
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->e:Z

    .line 27
    return-void
.end method

.method static synthetic a(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;)Lcom/bantuxiaomi/entity/UserInfo;
    .locals 1

    .prologue
    .line 29
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->a:Lcom/bantuxiaomi/entity/UserInfo;

    return-object v0
.end method

.method static synthetic a(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;Lcom/bantuxiaomi/entity/UserInfo;)V
    .locals 0

    .prologue
    .line 29
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->a:Lcom/bantuxiaomi/entity/UserInfo;

    return-void
.end method

.method static synthetic b(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;)Lcom/bantuxiaomi/apiadapter/channel/check/q;
    .locals 1

    .prologue
    .line 33
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->c:Lcom/bantuxiaomi/apiadapter/channel/check/q;

    return-object v0
.end method

.method public static getInstance()Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;
    .locals 1

    .prologue
    .line 195
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$a;->a()Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public get32Md5(Ljava/lang/String;)Ljava/lang/String;
    .locals 11
    .param p1, "content"    # Ljava/lang/String;

    .prologue
    .line 213
    const/16 v10, 0x10

    new-array v2, v10, [C

    fill-array-data v2, :array_0

    .line 215
    .local v2, "hexDigits":[C
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 217
    .local v0, "btInput":[B
    const-string v10, "MD5"

    invoke-static {v10}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v8

    .line 219
    .local v8, "mdInst":Ljava/security/MessageDigest;
    invoke-virtual {v8, v0}, Ljava/security/MessageDigest;->update([B)V

    .line 221
    invoke-virtual {v8}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v7

    .line 223
    .local v7, "md":[B
    array-length v4, v7

    .line 224
    .local v4, "j":I
    mul-int/lit8 v10, v4, 0x2

    new-array v9, v10, [C

    .line 225
    .local v9, "str":[C
    const/4 v5, 0x0

    .line 226
    .local v5, "k":I
    const/4 v3, 0x0

    .local v3, "i":I
    move v6, v5

    .end local v5    # "k":I
    .local v6, "k":I
    :goto_0
    if-lt v3, v4, :cond_0

    .line 231
    new-instance v10, Ljava/lang/String;

    invoke-direct {v10, v9}, Ljava/lang/String;-><init>([C)V

    .line 234
    .end local v0    # "btInput":[B
    .end local v3    # "i":I
    .end local v4    # "j":I
    .end local v6    # "k":I
    .end local v7    # "md":[B
    .end local v8    # "mdInst":Ljava/security/MessageDigest;
    .end local v9    # "str":[C
    :goto_1
    return-object v10

    .line 227
    .restart local v0    # "btInput":[B
    .restart local v3    # "i":I
    .restart local v4    # "j":I
    .restart local v6    # "k":I
    .restart local v7    # "md":[B
    .restart local v8    # "mdInst":Ljava/security/MessageDigest;
    .restart local v9    # "str":[C
    :cond_0
    aget-byte v1, v7, v3

    .line 228
    .local v1, "byte0":B
    add-int/lit8 v5, v6, 0x1

    .end local v6    # "k":I
    .restart local v5    # "k":I
    ushr-int/lit8 v10, v1, 0x4

    and-int/lit8 v10, v10, 0xf

    aget-char v10, v2, v10

    aput-char v10, v9, v6

    .line 229
    add-int/lit8 v6, v5, 0x1

    .end local v5    # "k":I
    .restart local v6    # "k":I
    and-int/lit8 v10, v1, 0xf

    aget-char v10, v2, v10

    aput-char v10, v9, v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 226
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 232
    .end local v0    # "btInput":[B
    .end local v1    # "byte0":B
    .end local v3    # "i":I
    .end local v4    # "j":I
    .end local v6    # "k":I
    .end local v7    # "md":[B
    .end local v8    # "mdInst":Ljava/security/MessageDigest;
    .end local v9    # "str":[C
    :catch_0
    move-exception v10

    invoke-virtual {v10}, Ljava/lang/Exception;->printStackTrace()V

    .line 234
    const/4 v10, 0x0

    goto :goto_1

    .line 213
    nop

    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x61s
        0x62s
        0x63s
        0x64s
        0x65s
        0x66s
    .end array-data
.end method

.method public getUid(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "originUid"    # Ljava/lang/String;

    .prologue
    .line 206
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->get32Md5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "@_()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 207
    .local v0, "uid":Ljava/lang/String;
    const-string v1, "quicksdk apiadapter.undefined"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "uid is "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    return-object v0
.end method

.method public getUserInfo(Landroid/app/Activity;)Lcom/bantuxiaomi/entity/UserInfo;
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 200
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->a:Lcom/bantuxiaomi/entity/UserInfo;

    return-object v0
.end method

.method public login(Landroid/app/Activity;)V
    .locals 6
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    const/4 v0, 0x0

    .line 41
    const-string v4, "quicksdk apiadapter.undefined"

    const-string v5, "login"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->o()Lcom/bantuxiaomi/apiadapter/channel/check/g;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->h()V

    .line 43
    new-instance v4, Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-direct {v4, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/j;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    .line 44
    iget-boolean v4, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->e:Z

    if-eqz v4, :cond_2

    .line 45
    iput-boolean v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->e:Z

    .line 47
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->o()Lcom/bantuxiaomi/apiadapter/channel/check/g;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->m()Ljava/util/List;

    move-result-object v2

    .line 48
    .local v2, "problems":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v4

    const-string v5, "show_alert_dialog"

    invoke-virtual {v4, v5}, Lcom/bantuxiaomi/utility/AppConfig;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 49
    .local v1, "isShowDialogStr":Ljava/lang/String;
    const-string v4, "false"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 50
    .local v0, "isShow":Z
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    if-eqz v0, :cond_1

    .line 51
    new-instance v3, Lcom/bantuxiaomi/apiadapter/channel/check/ab;

    invoke-direct {v3, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/ab;-><init>(Landroid/content/Context;)V

    .line 52
    .local v3, "warnAlertDialogLayout":Lcom/bantuxiaomi/apiadapter/channel/check/ab;
    invoke-virtual {v3, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/ab;->a(Ljava/util/List;)V

    .line 53
    new-instance v4, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$1;

    invoke-direct {v4, p0, v3, p1}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$1;-><init>(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;Lcom/bantuxiaomi/apiadapter/channel/check/e;Landroid/app/Activity;)V

    .line 61
    invoke-virtual {v4}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->show()V

    .line 68
    .end local v0    # "isShow":Z
    .end local v1    # "isShowDialogStr":Ljava/lang/String;
    .end local v2    # "problems":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v3    # "warnAlertDialogLayout":Lcom/bantuxiaomi/apiadapter/channel/check/ab;
    :goto_1
    return-void

    .line 49
    .restart local v1    # "isShowDialogStr":Ljava/lang/String;
    .restart local v2    # "problems":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    .line 63
    .restart local v0    # "isShow":Z
    :cond_1
    invoke-virtual {p0, p1}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->showLoginAlertDialog(Landroid/app/Activity;)V

    goto :goto_1

    .line 66
    .end local v0    # "isShow":Z
    .end local v1    # "isShowDialogStr":Ljava/lang/String;
    .end local v2    # "problems":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_2
    invoke-virtual {p0, p1}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->showLoginAlertDialog(Landroid/app/Activity;)V

    goto :goto_1
.end method

.method public logout(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 168
    const-string v0, "quicksdk apiadapter.undefined"

    const-string v1, "logout"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->o()Lcom/bantuxiaomi/apiadapter/channel/check/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->j()V

    .line 170
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->a:Lcom/bantuxiaomi/entity/UserInfo;

    .line 171
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->a()V

    .line 173
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getLogoutNotifier()Lcom/bantuxiaomi/notifier/LogoutNotifier;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 174
    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bantuxiaomi/Platform;->getLogoutNotifier()Lcom/bantuxiaomi/notifier/LogoutNotifier;

    move-result-object v0

    invoke-interface {v0}, Lcom/bantuxiaomi/notifier/LogoutNotifier;->onSuccess()V

    .line 176
    :cond_0
    return-void
.end method

.method public setGameRoleInfo(Landroid/app/Activity;Lcom/bantuxiaomi/entity/GameRoleInfo;Z)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "roleInfo"    # Lcom/bantuxiaomi/entity/GameRoleInfo;
    .param p3, "createRole"    # Z

    .prologue
    .line 180
    const-string v0, "quicksdk apiadapter.undefined"

    const-string v1, "setGameRoleInfo"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    new-instance v0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$9;

    invoke-direct {v0, p0, p2, p3}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$9;-><init>(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;Lcom/bantuxiaomi/entity/GameRoleInfo;Z)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 188
    return-void
.end method

.method public showLoginAlertDialog(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 105
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 106
    new-instance v0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$5;

    new-instance v1, Lcom/bantuxiaomi/apiadapter/channel/check/p;

    invoke-direct {v1, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/p;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, p0, v1, p1}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$5;-><init>(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;Lcom/bantuxiaomi/apiadapter/channel/check/e;Landroid/app/Activity;)V

    .line 114
    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/AlertDialog;->show()V

    .line 115
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->d:Lcom/bantuxiaomi/apiadapter/channel/check/j;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/j;->b()V

    .line 119
    :goto_0
    return-void

    .line 117
    :cond_0
    invoke-virtual {p0, p1}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->showLoginDialog(Landroid/app/Activity;)V

    goto :goto_0
.end method

.method public showLoginDialog(Landroid/app/Activity;)V
    .locals 3
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 122
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;-><init>(Landroid/content/Context;)V

    const-string v1, "QuickSDK\u767b\u5f55"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->a(Ljava/lang/String;)Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    move-result-object v0

    const-string v1, "\u6210\u529f"

    new-instance v2, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;

    invoke-direct {v2, p0, p1}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;-><init>(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;Landroid/app/Activity;)V

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->a(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    move-result-object v0

    .line 146
    const-string v1, "\u5931\u8d25"

    new-instance v2, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$7;

    invoke-direct {v2, p0}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$7;-><init>(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;)V

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->b(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    move-result-object v0

    .line 154
    new-instance v1, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$8;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$8;-><init>(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;)V

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->a(Landroid/content/DialogInterface$OnCancelListener;)Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    move-result-object v0

    .line 162
    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->a()Lcom/bantuxiaomi/apiadapter/channel/check/q;

    move-result-object v0

    .line 122
    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->c:Lcom/bantuxiaomi/apiadapter/channel/check/q;

    .line 163
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->c:Lcom/bantuxiaomi/apiadapter/channel/check/q;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/q;->show()V

    .line 164
    return-void
.end method

.method public switchAccount(Landroid/app/Activity;)V
    .locals 3
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 71
    new-instance v0, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    invoke-direct {v0, p1}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;-><init>(Landroid/content/Context;)V

    const-string v1, "QuickSDK\u767b\u5f55"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->a(Ljava/lang/String;)Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    move-result-object v0

    const-string v1, "\u6210\u529f"

    new-instance v2, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$2;

    invoke-direct {v2, p0, p1}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$2;-><init>(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;Landroid/app/Activity;)V

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->a(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    move-result-object v0

    .line 84
    const-string v1, "\u5931\u8d25"

    new-instance v2, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$3;

    invoke-direct {v2, p0}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$3;-><init>(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;)V

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->b(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    move-result-object v0

    .line 92
    new-instance v1, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$4;

    invoke-direct {v1, p0}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$4;-><init>(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;)V

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->a(Landroid/content/DialogInterface$OnCancelListener;)Lcom/bantuxiaomi/apiadapter/channel/check/q$a;

    move-result-object v0

    .line 100
    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/q$a;->a()Lcom/bantuxiaomi/apiadapter/channel/check/q;

    move-result-object v0

    .line 71
    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->c:Lcom/bantuxiaomi/apiadapter/channel/check/q;

    .line 101
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->c:Lcom/bantuxiaomi/apiadapter/channel/check/q;

    invoke-virtual {v0}, Lcom/bantuxiaomi/apiadapter/channel/check/q;->show()V

    .line 102
    return-void
.end method
