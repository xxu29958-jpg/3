.class public Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;
.super Landroid/app/Activity;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;
    }
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect; = null

.field private static final s:I = 0x1


# instance fields
.field private a:Landroid/widget/ListView;

.field private b:Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter;

.field private c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/xiaomi/gamecenter/sdk/entry/PaytypeModel;",
            ">;"
        }
    .end annotation
.end field

.field private d:Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

.field private e:Ljava/lang/String;

.field private f:Landroid/widget/TextView;

.field private g:Landroid/widget/TextView;

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/xiaomi/gamecenter/sdk/entry/PaytypeModel;",
            ">;"
        }
    .end annotation
.end field

.field private k:Landroid/widget/LinearLayout;

.field private l:Landroid/app/ProgressDialog;

.field private m:Ljava/lang/String;

.field private n:Ljava/lang/String;

.field private o:Ljava/lang/String;

.field private p:Ljava/lang/String;

.field private q:J

.field private r:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->j:Ljava/util/List;

    return-void
.end method

.method private a()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4da

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    const-string v3, "\u5f00\u59cb\u521b\u5efa\u9884\u8ba2\u5355\u4fe1\u606f"

    invoke-static {v1, v3}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;

    invoke-direct {v1, p0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)V

    iput-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->r:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;

    new-array v0, v0, [Ljava/lang/Integer;

    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private a(ILjava/lang/String;)V
    .locals 10

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v0, v2, v9

    const/4 v0, 0x1

    aput-object p2, v2, v0

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, v9

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v0

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x4df

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v0, v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->q:J

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/entry/CallModel;->get(J)Lcom/xiaomi/gamecenter/sdk/pay/b;

    move-result-object v0

    const/16 v1, 0xc3

    if-eq p1, v1, :cond_3

    const/16 v1, 0xc4

    if-ne p1, v1, :cond_1

    goto :goto_1

    :cond_1
    iget-wide v1, v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->q:J

    invoke-static {v1, v2}, Lcom/xiaomi/gamecenter/sdk/entry/CallModel;->remove(J)Lcom/xiaomi/gamecenter/sdk/pay/b;

    if-eqz v0, :cond_2

    invoke-interface {v0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/pay/b;->a(ILjava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->finish()V

    invoke-virtual {p0, v9, v9}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->overridePendingTransition(II)V

    :cond_2
    :goto_0
    return-void

    :cond_3
    :goto_1
    invoke-direct {p0, p1, p2, v0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a(ILjava/lang/String;Lcom/xiaomi/gamecenter/sdk/pay/b;)V

    return-void
.end method

.method private a(ILjava/lang/String;Lcom/xiaomi/gamecenter/sdk/pay/b;)V
    .locals 15

    move/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    const-string v10, "age"

    const-string v11, "usedPercent"

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, v7}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x3

    move-object v2, v0

    new-array v0, v1, [Ljava/lang/Object;

    const/4 v12, 0x0

    aput-object v2, v0, v12

    const/4 v13, 0x1

    aput-object v8, v0, v13

    const/4 v14, 0x2

    aput-object v9, v0, v14

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v5, v1, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v5, v12

    const-class v1, Ljava/lang/String;

    aput-object v1, v5, v13

    const-class v1, Lcom/xiaomi/gamecenter/sdk/pay/b;

    aput-object v1, v5, v14

    sget-object v6, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/16 v4, 0x4e0

    move-object v1, p0

    invoke-static/range {v0 .. v6}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0xc3

    if-ne v7, v0, :cond_3

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/ui/b;->a()Lcom/xiaomi/gamecenter/sdk/anti/ui/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/ui/b;->b()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/ui/b;->a()Lcom/xiaomi/gamecenter/sdk/anti/ui/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/xiaomi/gamecenter/sdk/anti/ui/b;->a(Landroid/content/Context;)V

    :cond_1
    const-string v0, "&"

    invoke-virtual {v8, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    if-ge v2, v14, :cond_2

    goto :goto_0

    :cond_2
    aget-object v2, v0, v12

    aget-object v0, v0, v13

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "errorMsgExpand"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    new-instance v5, Landroid/content/Intent;

    const-class v6, Lcom/xiaomi/gamecenter/sdk/ui/MiPayAntiActivity;

    invoke-direct {v5, p0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v5, v10, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v3, "errMsg"

    invoke-virtual {v5, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "errMsgExpand"

    invoke-virtual {v5, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v5, v11, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {p0, v5, v13}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void

    :cond_3
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$4;

    invoke-direct {v0, p0, v9, v7}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$4;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;Lcom/xiaomi/gamecenter/sdk/pay/b;I)V

    const-string v2, "visitorPayLimit"

    const/16 v3, 0x195

    invoke-static {p0, v2, v3, v0}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->a(Landroid/content/Context;Ljava/lang/String;ILcom/xiaomi/gamecenter/sdk/OnRealNameVerifyProcessListener;)V

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x4ea

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a()V

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;ILjava/lang/String;)V
    .locals 9

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v4, 0x1

    aput-object v0, v2, v4

    const/4 v0, 0x2

    aput-object p2, v2, v0

    move v5, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    aput-object v1, v7, v3

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, v5

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v0

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x4e9

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x4eb

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;Ljava/lang/String;ZLcom/xiaomi/gamecenter/sdk/verifyid/PayLimitNoticeDialog$a;)V
    .locals 9

    new-instance v0, Ljava/lang/Byte;

    invoke-direct {v0, p2}, Ljava/lang/Byte;-><init>(B)V

    const/4 v1, 0x4

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v4, 0x1

    aput-object p1, v2, v4

    const/4 v5, 0x2

    aput-object v0, v2, v5

    const/4 v0, 0x3

    aput-object p3, v2, v0

    move v6, v4

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    aput-object v1, v7, v3

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v6

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, v5

    const-class v1, Lcom/xiaomi/gamecenter/sdk/verifyid/PayLimitNoticeDialog$a;

    aput-object v1, v7, v0

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x4ee

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a(Ljava/lang/String;ZLcom/xiaomi/gamecenter/sdk/verifyid/PayLimitNoticeDialog$a;)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4e1

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-wide v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->q:J

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/entry/CallModel;->get(J)Lcom/xiaomi/gamecenter/sdk/pay/b;

    move-result-object v0

    iget-wide v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->q:J

    invoke-static {v3, v4}, Lcom/xiaomi/gamecenter/sdk/entry/CallModel;->remove(J)Lcom/xiaomi/gamecenter/sdk/pay/b;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->h:Ljava/lang/String;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;

    move-result-object v1

    if-eqz v1, :cond_1

    move-object v3, v1

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    move-object v4, v3

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->h:Ljava/lang/String;

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->d()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->b()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->h()Ljava/lang/Long;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const-string v4, "payFinish"

    invoke-direct/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$5;

    invoke-direct {v3, p0, v0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$5;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;Lcom/xiaomi/gamecenter/sdk/pay/b;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->a(Lcom/xiaomi/gamecenter/sdk/OnRealNameVerifyProcessListener;)V

    return-void

    :cond_1
    invoke-interface {v0, p1}, Lcom/xiaomi/gamecenter/sdk/pay/b;->a(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->finish()V

    invoke-virtual {p0, v8, v8}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->overridePendingTransition(II)V

    return-void
.end method

.method private a(Ljava/lang/String;ZLcom/xiaomi/gamecenter/sdk/verifyid/PayLimitNoticeDialog$a;)V
    .locals 10

    new-instance v0, Ljava/lang/Byte;

    invoke-direct {v0, p2}, Ljava/lang/Byte;-><init>(B)V

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v9, 0x1

    aput-object v0, v2, v9

    const/4 v0, 0x2

    aput-object p3, v2, v0

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    const-class v1, Ljava/lang/String;

    aput-object v1, v7, v3

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v7, v9

    const-class v1, Lcom/xiaomi/gamecenter/sdk/verifyid/PayLimitNoticeDialog$a;

    aput-object v1, v7, v0

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x4e3

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 p1, 0xc0f

    const-string p2, "\u83b7\u53d6\u652f\u4ed8\u5217\u8868\u5931\u8d25"

    invoke-direct {p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a(ILjava/lang/String;)V

    return-void

    :cond_1
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/verifyid/PayLimitNoticeDialog;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/verifyid/PayLimitNoticeDialog;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Lcom/xiaomi/gamecenter/sdk/verifyid/PayLimitNoticeDialog;->a(Z)V

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/verifyid/PayLimitNoticeDialog;->setVerifyText(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Lcom/xiaomi/gamecenter/sdk/verifyid/PayLimitNoticeDialog;->setListener(Lcom/xiaomi/gamecenter/sdk/verifyid/PayLimitNoticeDialog$a;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeDialog;

    invoke-direct {p1, p0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeDialog;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v9}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeDialog;->setCancelable(Z)V

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/verifyid/PayLimitNoticeDialog;->setDialog(Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeDialog;)V

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeDialog;->show()V

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeDialog;->setContentView(Landroid/view/View;)V

    new-instance p2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$6;

    invoke-direct {p2, p0, p3}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$6;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;Lcom/xiaomi/gamecenter/sdk/verifyid/PayLimitNoticeDialog$a;)V

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/ui/notice/widget/NoticeDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    return-void
.end method

.method static synthetic b(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)J
    .locals 2

    iget-wide v0, p0, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->q:J

    return-wide v0
.end method

.method private b()Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/OrderPurchase;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/OrderPurchase;

    const/4 v4, 0x0

    const/16 v5, 0x4dd

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/OrderPurchase;

    return-object v0

    :cond_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/OrderPurchase;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/OrderPurchase;-><init>()V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->m:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/OrderPurchase;->a(Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->n:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/OrderPurchase;->c(Ljava/lang/String;)V

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->o:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/OrderPurchase;->b(Ljava/lang/String;)V

    return-object v0
.end method

.method static synthetic b(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x4ec

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->b(Ljava/lang/String;)V

    return-void
.end method

.method private b(Ljava/lang/String;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    aput-object v2, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4e2

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->k:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setVisibility(I)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "orderId"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->m:Ljava/lang/String;

    const-string v3, "feeValue"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->o:Ljava/lang/String;

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->d:Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;->getMiBuyInfoVersion()I

    move-result v4

    if-lez v4, :cond_2

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->d:Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;->getPurchaseName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->d:Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;->getPurchaseName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x1e

    if-le v4, v5, :cond_1

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->d:Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;->getPurchaseName()Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x1d

    invoke-virtual {v4, v8, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    :goto_0
    iput-object v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->n:Ljava/lang/String;

    goto :goto_1

    :cond_1
    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->d:Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;->getPurchaseName()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_2
    const-string v4, "displayName"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :goto_1
    const-string v4, "paymentList"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->p:Ljava/lang/String;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->g:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    const-string v6, "%.2f"

    int-to-float v3, v3

    const/high16 v7, 0x42c80000    # 100.0f

    div-float/2addr v3, v7

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v3, v0, v8

    invoke-static {v5, v6, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u5143"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->f:Landroid/widget/TextView;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->n:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Lorg/json/JSONArray;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->p:Ljava/lang/String;

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_7

    :goto_2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v8, v1, :cond_6

    invoke-virtual {v0, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "payment"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->d()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-static {p0}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->a(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_4

    :cond_3
    const-string v3, "WXWAP"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    new-instance v3, Lcom/xiaomi/gamecenter/sdk/entry/PaytypeModel;

    invoke-direct {v3}, Lcom/xiaomi/gamecenter/sdk/entry/PaytypeModel;-><init>()V

    const-string v4, "mio_mipay_payment_wx"

    invoke-static {p0, v4}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/xiaomi/gamecenter/sdk/entry/PaytypeModel;->setLogo(I)V

    const-string v4, "\u5fae\u4fe1\u652f\u4ed8"

    invoke-virtual {v3, v4}, Lcom/xiaomi/gamecenter/sdk/entry/PaytypeModel;->setName(Ljava/lang/String;)V

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/entry/PayType;->WXWAP:Lcom/xiaomi/gamecenter/sdk/entry/PayType;

    invoke-virtual {v3, v4}, Lcom/xiaomi/gamecenter/sdk/entry/PaytypeModel;->setPayType(Lcom/xiaomi/gamecenter/sdk/entry/PayType;)V

    iget-object v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->j:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    const-string v3, "ALIPAY"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/entry/PaytypeModel;

    invoke-direct {v1}, Lcom/xiaomi/gamecenter/sdk/entry/PaytypeModel;-><init>()V

    const-string v3, "mio_mipay_payment_alipay"

    invoke-static {p0, v3}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/entry/PaytypeModel;->setLogo(I)V

    const-string v3, "\u652f\u4ed8\u5b9d"

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/entry/PaytypeModel;->setName(Ljava/lang/String;)V

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/entry/PayType;->ALIPAY:Lcom/xiaomi/gamecenter/sdk/entry/PayType;

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/entry/PaytypeModel;->setPayType(Lcom/xiaomi/gamecenter/sdk/entry/PayType;)V

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->j:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_6
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->b:Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter;

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->j:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter;->a(Ljava/util/List;)V

    :cond_7
    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const/16 p1, 0xc0f

    const-string v0, "\u83b7\u53d6\u652f\u4ed8\u5217\u8868\u5931\u8d25"

    invoke-direct {p0, p1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic c(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)Landroid/app/ProgressDialog;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->l:Landroid/app/ProgressDialog;

    return-object p0
.end method

.method private c()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4e4

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->h:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->d()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->b()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->h()Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const-string v4, "payLimit"

    invoke-direct/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$7;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$7;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)V

    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->a(Lcom/xiaomi/gamecenter/sdk/OnRealNameVerifyProcessListener;)V

    return-void
.end method

.method static synthetic d(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x4ed

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->c()V

    return-void
.end method

.method private d()Z
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4e7

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_0
    :try_start_0
    const-string v1, "com.google.zxing.BarcodeFormat"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    :catch_0
    return v0
.end method

.method static synthetic e(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->h:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic f(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->i:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic g(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->d:Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    return-object p0
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 11

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p2}, Ljava/lang/Integer;-><init>(I)V

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object v0, v3, v10

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v1, 0x2

    aput-object p3, v3, v1

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v2, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v8, v10

    aput-object v2, v8, v0

    const-class v2, Landroid/content/Intent;

    aput-object v2, v8, v1

    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    const/16 v7, 0x4e8

    move-object v4, p0

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    if-ne p1, v0, :cond_2

    if-nez p2, :cond_2

    iget-wide p1, v4, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->q:J

    invoke-static {p1, p2}, Lcom/xiaomi/gamecenter/sdk/entry/CallModel;->get(J)Lcom/xiaomi/gamecenter/sdk/pay/b;

    move-result-object p1

    iget-wide p2, v4, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->q:J

    invoke-static {p2, p3}, Lcom/xiaomi/gamecenter/sdk/entry/CallModel;->remove(J)Lcom/xiaomi/gamecenter/sdk/pay/b;

    if-eqz p1, :cond_1

    const/16 p2, 0xc3

    const-string p3, "\u652f\u4ed8\u5931\u8d25"

    invoke-interface {p1, p2, p3}, Lcom/xiaomi/gamecenter/sdk/pay/b;->a(ILjava/lang/String;)V

    :cond_1
    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->finish()V

    invoke-virtual {p0, v10, v10}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->overridePendingTransition(II)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onBackPressed()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4de

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v3, 0xc0e

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v1

    const-string v4, "EVENT_PAY"

    invoke-virtual {v1, v4}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->eventType(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object v1

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    iget-wide v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->q:J

    invoke-static {v4, v5}, Lcom/xiaomi/gamecenter/sdk/entry/CallModel;->get(J)Lcom/xiaomi/gamecenter/sdk/pay/b;

    move-result-object v1

    iget-wide v4, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->q:J

    invoke-static {v4, v5}, Lcom/xiaomi/gamecenter/sdk/entry/CallModel;->remove(J)Lcom/xiaomi/gamecenter/sdk/pay/b;

    if-eqz v1, :cond_1

    const-string v4, "\u53d6\u6d88\u652f\u4ed8"

    invoke-interface {v1, v3, v4}, Lcom/xiaomi/gamecenter/sdk/pay/b;->a(ILjava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->finish()V

    invoke-virtual {p0, v0, v0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->overridePendingTransition(II)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/os/Bundle;

    aput-object v0, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4d9

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "_callback"

    if-eqz p1, :cond_1

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    iput-wide v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->q:J

    :cond_1
    const-string p1, "mio_activity_paylist"

    invoke-static {p0, p1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->f(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->setContentView(I)V

    const-string p1, "tv_purchase_name"

    invoke-static {p0, p1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->f:Landroid/widget/TextView;

    const-string p1, "tv_price"

    invoke-static {p0, p1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->g:Landroid/widget/TextView;

    const-string p1, "ll_container"

    invoke-static {p0, p1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->k:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "_bundle"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    if-nez p1, :cond_2

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    const-string v0, "\u62c9\u8d77\u6536\u94f6\u53f0\u53c2\u6570\u9519\u8bef"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, -0x3f2

    const-string v0, "\u53c2\u6570\u9519\u8bef"

    invoke-direct {p0, p1, v0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a(ILjava/lang/String;)V

    return-void

    :cond_2
    const-string v1, "_mibuyinfo"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    iput-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->d:Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    const-string v1, "_appid"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->h:Ljava/lang/String;

    const-string v1, "_appkey"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->i:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->q:J

    const-string p1, "lv_pay"

    invoke-static {p0, p1}, Lcom/xiaomi/gamecenter/sdk/utils/ResourceUtils;->d(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a:Landroid/widget/ListView;

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter;

    invoke-direct {p1, p0}, Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->b:Lcom/xiaomi/gamecenter/sdk/adapter/PayAdapter;

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a:Landroid/widget/ListView;

    invoke-virtual {p1, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    new-instance p1, Landroid/app/ProgressDialog;

    invoke-direct {p1, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->l:Landroid/app/ProgressDialog;

    const-string v0, "\u67e5\u8be2\u8ba2\u5355\u4fe1\u606f..."

    invoke-virtual {p1, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->l:Landroid/app/ProgressDialog;

    invoke-virtual {p1, v8}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    sget-object p1, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    const-string v0, "\u62c9\u8d77\u6536\u94f6\u53f0\u6210\u529f"

    invoke-static {p1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->h:Ljava/lang/String;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->a(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;

    move-result-object p1

    if-eqz p1, :cond_3

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->h:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->d()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->b()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->h()Ljava/lang/Long;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const-string v4, "pay"

    invoke-direct/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$1;

    invoke-direct {p1, p0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$1;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)V

    invoke-virtual {v1, p1}, Lcom/xiaomi/gamecenter/sdk/verifyid/VerifyID;->a(Lcom/xiaomi/gamecenter/sdk/OnRealNameVerifyProcessListener;)V

    goto :goto_0

    :cond_3
    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a()V

    :goto_0
    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 v0, 0xc10

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    const-string v0, "EVENT_PAY"

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->eventType(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    return-void
.end method

.method public onDestroy()V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4db

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->r:Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {v1, v3}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$a;->cancel(Z)Z

    :cond_1
    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->l:Landroid/app/ProgressDialog;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->dismiss()V

    :cond_2
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    const-string v1, "pay"

    invoke-static {v3, v1}, Lcom/xiaomi/gamecenter/sdk/ui/c;->a(ZLjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->getInstance()Lcom/xiaomi/gamecenter/sdk/MiCommplatform;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/xiaomi/gamecenter/sdk/MiCommplatform;->setTouch(Z)V

    iget-wide v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->q:J

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/entry/CallModel;->get(J)Lcom/xiaomi/gamecenter/sdk/pay/b;

    move-result-object v0

    if-eqz v0, :cond_3

    const/16 v1, 0xc0e

    const-string v3, "\u53d6\u6d88\u652f\u4ed8"

    invoke-interface {v0, v1, v3}, Lcom/xiaomi/gamecenter/sdk/pay/b;->a(ILjava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p3}, Ljava/lang/Integer;-><init>(I)V

    new-instance v1, Ljava/lang/Long;

    invoke-direct {v1, p4, p5}, Ljava/lang/Long;-><init>(J)V

    const/4 p4, 0x4

    new-array v2, p4, [Ljava/lang/Object;

    const/4 p5, 0x0

    aput-object p1, v2, p5

    const/4 v9, 0x1

    aput-object p2, v2, v9

    const/4 p2, 0x2

    aput-object v0, v2, p2

    const/4 v0, 0x3

    aput-object v1, v2, v0

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, p4, [Ljava/lang/Class;

    const-class p4, Landroid/widget/AdapterView;

    aput-object p4, v7, p5

    const-class p4, Landroid/view/View;

    aput-object p4, v7, v9

    sget-object p4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p4, v7, p2

    sget-object p4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object p4, v7, v0

    sget-object v8, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x4dc

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p4

    iget-boolean p4, p4, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p4, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/HyUtils;->b()Z

    move-result p4

    if-eqz p4, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->a()Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;

    move-result-object p4

    if-nez p4, :cond_2

    const/4 p1, -0x1

    const-string p2, "ServiceToken is NULL"

    invoke-direct {p0, p1, p2}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->a(ILjava/lang/String;)V

    return-void

    :cond_2
    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/xiaomi/gamecenter/sdk/entry/PaytypeModel;

    iget-object p3, v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->k:Landroid/widget/LinearLayout;

    const/16 p5, 0x8

    invoke-virtual {p3, p5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->b()Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/OrderPurchase;

    move-result-object p3

    sget-object p5, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$8;->a:[I

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/PaytypeModel;->getPayType()Lcom/xiaomi/gamecenter/sdk/entry/PayType;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/PayType;->ordinal()I

    move-result p1

    aget p1, p5, p1

    const-string p5, "EVENT_PAY"

    if-eq p1, v9, :cond_4

    if-eq p1, p2, :cond_3

    :goto_0
    return-void

    :cond_3
    sget-object p1, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    const-string p2, "\u7528\u6237\u9009\u62e9WX\u652f\u4ed8"

    invoke-static {p1, p2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 p2, 0xc05

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1, p5}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->eventType(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->d:Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;->getCpOrderId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->orderId(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p4}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->d()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->fuid(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;->a()Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;

    move-result-object p1

    new-instance p2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$3;

    invoke-direct {p2, p0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$3;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)V

    invoke-virtual {p1, p0, p3, p2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;->a(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/Purchase;Lcom/xiaomi/gamecenter/sdk/hy/dj/a;)V

    return-void

    :cond_4
    sget-object p1, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    const-string p2, "\u7528\u6237\u9009\u62e9ALI\u652f\u4ed8"

    invoke-static {p1, p2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    const/16 p2, 0xc04

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1, p5}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->eventType(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    iget-object p2, v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->d:Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/entry/MiBuyInfo;->getCpOrderId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->orderId(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p4}, Lcom/xiaomi/gamecenter/sdk/protocol/ServiceToken;->d()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->fuid(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;->a()Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;

    move-result-object p1

    new-instance p2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$2;

    invoke-direct {p2, p0}, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity$2;-><init>(Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;)V

    invoke-virtual {p1, p0, p3, p2}, Lcom/xiaomi/gamecenter/sdk/hy/dj/HyDJ;->b(Landroid/app/Activity;Lcom/xiaomi/gamecenter/sdk/hy/dj/purchase/Purchase;Lcom/xiaomi/gamecenter/sdk/hy/dj/a;)V

    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/os/Bundle;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4e6

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    const-string v0, "_callback"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->q:J

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->getInstance()Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;

    move-result-object p1

    const/16 v0, 0xc11

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/ReporterUtils;->report(I)V

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    const-string v0, "EVENT_PAY"

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->eventType(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/os/Bundle;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x4e5

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string v0, "_callback"

    iget-wide v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/PayListActivity;->q:J

    invoke-virtual {p1, v0, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    return-void
.end method
