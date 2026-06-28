.class final Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$2;
.super Ljava/lang/Object;
.source "UserAdapter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->switchAccount(Landroid/app/Activity;)V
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
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$2;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$2;->b:Landroid/app/Activity;

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 4
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 75
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 76
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/z;->b()V

    .line 77
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$2;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    new-instance v1, Lcom/bantuxiaomi/entity/UserInfo;

    invoke-direct {v1}, Lcom/bantuxiaomi/entity/UserInfo;-><init>()V

    invoke-static {v0, v1}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->a(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;Lcom/bantuxiaomi/entity/UserInfo;)V

    .line 78
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$2;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->a(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;)Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$2;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    invoke-static {v1}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->b(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;)Lcom/bantuxiaomi/apiadapter/channel/check/q;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bantuxiaomi/apiadapter/channel/check/q;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/UserInfo;->setUserName(Ljava/lang/String;)V

    .line 79
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$2;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->a(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;)Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$2;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$2;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    invoke-static {v2}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->a(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;)Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bantuxiaomi/entity/UserInfo;->getUserName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->getUid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/UserInfo;->setUID(Ljava/lang/String;)V

    .line 80
    iget-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$2;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    invoke-static {v0}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->a(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;)Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v0

    const-string v1, "000000001"

    invoke-virtual {v0, v1}, Lcom/bantuxiaomi/entity/UserInfo;->setToken(Ljava/lang/String;)V

    .line 81
    invoke-static {}, Lcom/bantuxiaomi/net/Connect;->getInstance()Lcom/bantuxiaomi/net/Connect;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$2;->b:Landroid/app/Activity;

    iget-object v2, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$2;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    invoke-static {v2}, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->a(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;)Lcom/bantuxiaomi/entity/UserInfo;

    move-result-object v2

    invoke-static {}, Lcom/bantuxiaomi/Platform;->getInstance()Lcom/bantuxiaomi/Platform;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bantuxiaomi/Platform;->getSwitchAccountNotifier()Lcom/bantuxiaomi/notifier/SwitchAccountNotifier;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/bantuxiaomi/net/Connect;->login(Landroid/content/Context;Lcom/bantuxiaomi/entity/UserInfo;Lcom/bantuxiaomi/notifier/LoginNotifier;)V

    .line 83
    return-void
.end method
