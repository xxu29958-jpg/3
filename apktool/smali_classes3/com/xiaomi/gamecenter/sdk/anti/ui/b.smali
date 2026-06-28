.class public Lcom/xiaomi/gamecenter/sdk/anti/ui/b;
.super Ljava/lang/Object;


# static fields
.field private static final a:Lcom/xiaomi/gamecenter/sdk/anti/ui/b;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field private b:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/ui/b;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/anti/ui/b;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/anti/ui/b;->a:Lcom/xiaomi/gamecenter/sdk/anti/ui/b;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lcom/xiaomi/gamecenter/sdk/anti/ui/b;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/anti/ui/b;->a:Lcom/xiaomi/gamecenter/sdk/anti/ui/b;

    return-object v0
.end method


# virtual methods
.method public a(Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/ui/b;->b:Landroid/content/Context;

    return-void
.end method

.method public a(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;J)V
    .locals 23

    move-object/from16 v0, p1

    move/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    move-object/from16 v7, p8

    move-wide/from16 v8, p9

    new-instance v10, Ljava/lang/Integer;

    invoke-direct {v10, v1}, Ljava/lang/Integer;-><init>(I)V

    new-instance v11, Ljava/lang/Integer;

    invoke-direct {v11, v5}, Ljava/lang/Integer;-><init>(I)V

    new-instance v12, Ljava/lang/Byte;

    invoke-direct {v12, v6}, Ljava/lang/Byte;-><init>(B)V

    new-instance v13, Ljava/lang/Long;

    invoke-direct {v13, v8, v9}, Ljava/lang/Long;-><init>(J)V

    const/16 v14, 0x9

    new-array v15, v14, [Ljava/lang/Object;

    const/16 v16, 0x0

    aput-object v0, v15, v16

    const/16 v17, 0x1

    aput-object v10, v15, v17

    const/4 v10, 0x2

    aput-object v2, v15, v10

    const/16 v18, 0x3

    aput-object v3, v15, v18

    const/16 v19, 0x4

    aput-object v4, v15, v19

    const/16 v20, 0x5

    aput-object v11, v15, v20

    const/4 v11, 0x6

    aput-object v12, v15, v11

    const/4 v12, 0x7

    aput-object v7, v15, v12

    const/16 v21, 0x8

    aput-object v13, v15, v21

    move/from16 v13, v17

    sget-object v17, Lcom/xiaomi/gamecenter/sdk/anti/ui/b;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v14, v14, [Ljava/lang/Class;

    const-class v22, Ljava/lang/String;

    aput-object v22, v14, v16

    sget-object v16, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v16, v14, v13

    aput-object v22, v14, v10

    aput-object v22, v14, v18

    aput-object v22, v14, v19

    aput-object v16, v14, v20

    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v10, v14, v11

    aput-object v22, v14, v12

    sget-object v10, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v10, v14, v21

    sget-object v21, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/16 v18, 0x0

    const/16 v19, 0x215

    move-object/from16 v16, p0

    move-object/from16 v20, v14

    invoke-static/range {v15 .. v21}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v10

    iget-boolean v10, v10, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v10, :cond_0

    move-object/from16 v11, p0

    goto :goto_0

    :cond_0
    new-instance v10, Landroid/content/Intent;

    move-object/from16 v11, p0

    iget-object v12, v11, Lcom/xiaomi/gamecenter/sdk/anti/ui/b;->b:Landroid/content/Context;

    const-class v13, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;

    invoke-direct {v10, v12, v13}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    sget-object v12, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->a:Ljava/lang/String;

    invoke-virtual {v10, v12, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    sget-object v12, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->b:Ljava/lang/String;

    invoke-virtual {v10, v12, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->c:Ljava/lang/String;

    invoke-virtual {v10, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->d:Ljava/lang/String;

    invoke-virtual {v10, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->e:Ljava/lang/String;

    invoke-virtual {v10, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->e:Ljava/lang/String;

    invoke-virtual {v10, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->f:Ljava/lang/String;

    invoke-virtual {v10, v1, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->h:Ljava/lang/String;

    invoke-virtual {v10, v1, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->g:Ljava/lang/String;

    invoke-virtual {v10, v1, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/anti/ui/MiAntiAlertActivity;->i:Ljava/lang/String;

    invoke-virtual {v10, v1, v8, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string v1, "MiAntiSDK"

    const-string v2, "try to show cover as MiAntiAlertActivity"

    invoke-static {v1, v2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->e()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->f()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->f()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public b()Z
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/ui/b;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
