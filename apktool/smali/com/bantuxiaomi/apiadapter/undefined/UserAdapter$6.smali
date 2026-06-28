.class final Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;
.super Ljava/lang/Object;
.source "UserAdapter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->showLoginDialog(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

.field private final synthetic b:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;Landroid/app/Activity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;->b:Landroid/app/Activity;

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 5
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 126
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->b(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;)Lcom/bantuxiaomi/apiadapter/channel/check/q;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/q;->a()Ljava/lang/String;

    move-result-object v0

    .line 128
    .local v0, "username":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 129
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;->b:Landroid/app/Activity;

    new-instance v2, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6$1;

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;->b:Landroid/app/Activity;

    invoke-direct {v2, p0, v3}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6$1;-><init>(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 145
    :goto_0
    return-void

    .line 137
    :cond_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 138
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->b()V

    .line 139
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    new-instance v2, Lcom/bantuxiaomi/entity/UserInfo;

    invoke-direct {v2}, Lcom/bantuxiaomi/entity/UserInfo;-><init>()V

    invoke-static {v1, v2}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->a(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;Lcom/bantuxiaomi/entity/UserInfo;)V

    .line 140
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->a(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;)Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bantuxiaomi/entity/UserInfo;->setUserName(Ljava/lang/String;)V

    .line 141
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->a(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;)Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v1

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    invoke-static {v3}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->a(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;)Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/entity/UserInfo;->getUserName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->getUid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/entity/UserInfo;->setUID(Ljava/lang/String;)V

    .line 142
    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->a(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;)Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v1

    const-string v2, "000000001"

    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/entity/UserInfo;->setToken(Ljava/lang/String;)V

    .line 143
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->getInstance()Lcom/bantuxiaomi/net/Connect;

    move-result-object v1

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;->b:Landroid/app/Activity;

    iget-object v3, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$6;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    invoke-static {v3}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->a(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;)Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v3

    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bantuxiaomi/Platform;->getLoginNotifier()Lcom/bantuxiaomi/notifier/LoginNotifier;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/bantuxiaomi/net/Connect;->login(Landroid/content/Context;Lcom/bantuxiaomi/entity/UserInfo;Lcom/bantuxiaomi/notifier/LoginNotifier;)V

    goto :goto_0
.end method
