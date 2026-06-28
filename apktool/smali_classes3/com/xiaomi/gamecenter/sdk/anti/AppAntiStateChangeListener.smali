.class public Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/xiaomi/gamecenter/sdk/anti/b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$a;
    }
.end annotation


# static fields
.field public static final a:Ljava/lang/String; = "marquee_message"

.field public static final b:Ljava/lang/String; = ".jar.mifloat.message"

.field public static final c:Ljava/lang/String; = "broadcast_type"

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect; = null

.field public static final d:Ljava/lang/String; = "broadcast_messgae"


# instance fields
.field private e:Landroid/content/Context;

.field private f:Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->e:Landroid/content/Context;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->f:Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$a;

    return-void
.end method

.method static synthetic a(Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;)Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$a;
    .locals 0

    iget-object p0, p0, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->f:Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$a;

    return-object p0
.end method

.method private a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/res/Resources;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v4

    const-class v7, Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0x182

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_0
    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->e:Landroid/content/Context;

    invoke-static {v0, p2}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->b(Landroid/content/Context;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v3, 0x1

    aput-object p1, v1, v3

    const/4 v4, 0x2

    aput-object p2, v1, v4

    const/4 v5, 0x3

    aput-object p3, v1, v5

    move v6, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v0, v0, [Ljava/lang/Class;

    const-class v7, Landroid/content/Context;

    aput-object v7, v0, v2

    const-class v2, Ljava/lang/String;

    aput-object v2, v0, v6

    aput-object v2, v0, v4

    aput-object v2, v0, v5

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x185

    move-object v6, v0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "broadcast_type"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "broadcast_messgae"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    new-instance v1, Ljava/lang/String;

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/utils/a;->a(Ljava/lang/String;)[B

    move-result-object p2

    invoke-direct {v1, p2}, Ljava/lang/String;-><init>([B)V

    goto :goto_0

    :cond_1
    const-string v1, ""

    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ".jar.mifloat.message"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "sendBroadcastToJar========>type:"

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "====action:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n message:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;Ljava/lang/String;)V
    .locals 29

    const-string v7, ""

    const-string v8, "utf-8"

    const-string v9, "anti_marquee_"

    const/4 v10, 0x3

    new-array v0, v10, [Ljava/lang/Object;

    const/4 v11, 0x0

    aput-object p1, v0, v11

    const/4 v12, 0x1

    aput-object p2, v0, v12

    const/4 v13, 0x2

    aput-object p3, v0, v13

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v5, v10, [Ljava/lang/Class;

    const-class v1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    aput-object v1, v5, v11

    const-class v1, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    aput-object v1, v5, v12

    const-class v1, Ljava/lang/String;

    aput-object v1, v5, v13

    sget-object v6, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/16 v4, 0x183

    move-object/from16 v1, p0

    invoke-static/range {v0 .. v6}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_5

    :cond_0
    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "anti_addiction_tired"

    invoke-direct {v1, v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "anti_addiction_ok"

    invoke-direct {v1, v0, v3}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$2;->a:[I

    invoke-virtual/range {p1 .. p1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->ordinal()I

    move-result v5

    aget v4, v4, v5

    const-string v5, "anti_addiction_time_left"

    const-wide/16 v16, 0x3e8

    const-string v6, "anti_addiction_today_time_left"

    move/from16 v18, v11

    const-string v11, "anti_duration_limit_icon"

    const-wide/16 v19, 0x3c

    const/4 v14, 0x4

    const-wide/16 v21, 0xa

    const/16 v15, 0xa

    if-eq v4, v12, :cond_4

    const-wide/16 v23, 0x14

    const/16 v25, 0x14

    if-eq v4, v13, :cond_3

    const-string v2, "anti_addiction_time_left_new"

    const-string v5, "anti_addiction_daily_time_left"

    const-string v6, "anti_addiction_night_late"

    const-string v11, "anti_time_limit_icon"

    if-eq v4, v10, :cond_2

    if-eq v4, v14, :cond_1

    goto/16 :goto_5

    :cond_1
    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->e:Landroid/content/Context;

    invoke-static {v4, v11}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    invoke-direct {v1, v0, v6}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    invoke-direct {v1, v0, v5}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-wide v16, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->d:J

    invoke-static/range {v16 .. v17}, Lcom/xiaomi/gamecenter/sdk/anti/core/SystemUtils;->a(J)Ljava/lang/String;

    move-result-object v16

    sget-wide v19, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->e:J

    invoke-static/range {v19 .. v20}, Lcom/xiaomi/gamecenter/sdk/anti/core/SystemUtils;->a(J)Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move/from16 v26, v14

    new-array v14, v10, [Ljava/lang/Object;

    aput-object v16, v14, v18

    aput-object v17, v14, v12

    aput-object v19, v14, v13

    invoke-static {v11, v5, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    invoke-direct {v1, v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v14, v12, [Ljava/lang/Object;

    aput-object v2, v14, v18

    invoke-static {v11, v0, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "view_show_20_min_forbidden_marquee"

    move-object v11, v5

    move-object v5, v2

    move-object v2, v6

    move-object v6, v11

    move/from16 v28, v10

    move/from16 v27, v15

    goto/16 :goto_0

    :cond_2
    move/from16 v26, v14

    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->e:Landroid/content/Context;

    invoke-static {v4, v11}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    invoke-direct {v1, v0, v6}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    invoke-direct {v1, v0, v5}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-wide v16, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->d:J

    invoke-static/range {v16 .. v17}, Lcom/xiaomi/gamecenter/sdk/anti/core/SystemUtils;->a(J)Ljava/lang/String;

    move-result-object v14

    sget-wide v16, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->e:J

    invoke-static/range {v16 .. v17}, Lcom/xiaomi/gamecenter/sdk/anti/core/SystemUtils;->a(J)Ljava/lang/String;

    move-result-object v16

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    move/from16 v27, v15

    new-array v15, v10, [Ljava/lang/Object;

    aput-object v14, v15, v18

    aput-object v16, v15, v12

    aput-object v17, v15, v13

    invoke-static {v11, v5, v15}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    invoke-direct {v1, v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v14, v12, [Ljava/lang/Object;

    aput-object v2, v14, v18

    invoke-static {v11, v0, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "view_show_10_min_forbidden_marquee"

    move-object v11, v5

    move-object v5, v2

    move-object v2, v6

    move-object v6, v11

    move/from16 v28, v10

    goto/16 :goto_1

    :cond_3
    move/from16 v26, v14

    move/from16 v27, v15

    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->e:Landroid/content/Context;

    invoke-static {v4, v11}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    invoke-direct {v1, v0, v6}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->h()J

    move-result-wide v14

    div-long v14, v14, v16

    div-long v14, v14, v19

    sub-long v14, v14, v23

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    move/from16 v28, v10

    new-array v10, v13, [Ljava/lang/Object;

    aput-object v14, v10, v18

    aput-object v15, v10, v12

    invoke-static {v11, v6, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    invoke-direct {v1, v0, v5}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v11, v12, [Ljava/lang/Object;

    aput-object v5, v11, v18

    invoke-static {v10, v0, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "view_show_20_min_left_marquee"

    :goto_0
    move-wide/from16 v10, v23

    goto :goto_2

    :cond_4
    move/from16 v28, v10

    move/from16 v26, v14

    move/from16 v27, v15

    iget-object v4, v1, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->e:Landroid/content/Context;

    invoke-static {v4, v11}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    invoke-direct {v1, v0, v6}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->h()J

    move-result-wide v14

    div-long v14, v14, v16

    div-long v14, v14, v19

    sub-long v14, v14, v21

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    new-array v15, v13, [Ljava/lang/Object;

    aput-object v11, v15, v18

    aput-object v14, v15, v12

    invoke-static {v10, v6, v15}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    invoke-direct {v1, v0, v5}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v11, v12, [Ljava/lang/Object;

    aput-object v5, v11, v18

    invoke-static {v10, v0, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "view_show_10_min_left_marquee"

    :goto_1
    move-wide/from16 v10, v21

    :goto_2
    :try_start_0
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v15

    move/from16 v16, v13

    const-string v13, "mioauthsdk://open_anti_alert?titleRes=%d&title=%s&content=%s&okText=%s&clickType=%d&state=%d&visitor=%s&packageName=%s&antiType=%s&remainTime=%s"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2, v8}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v8}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v8}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual/range {p1 .. p1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->toInt()I

    move-result v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->g()I

    move-result v14

    if-ne v14, v12, :cond_5

    move v14, v12

    goto :goto_3

    :cond_5
    move/from16 v14, v18

    :goto_3
    invoke-static {v14}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->i()Ljava/lang/String;

    move-result-object v20
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    move/from16 v21, v12

    :try_start_1
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    move/from16 v11, v27

    new-array v11, v11, [Ljava/lang/Object;

    aput-object v4, v11, v18

    aput-object v2, v11, v21

    aput-object v6, v11, v16

    aput-object v3, v11, v28

    aput-object v8, v11, v26

    const/4 v2, 0x5

    aput-object v17, v11, v2

    const/4 v2, 0x6

    aput-object v14, v11, v2

    const/4 v2, 0x7

    aput-object v20, v11, v2

    const/16 v2, 0x8

    aput-object p3, v11, v2

    const/16 v2, 0x9

    aput-object v10, v11, v2

    invoke-static {v15, v13, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "&us="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->j()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_2
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_4

    :catch_0
    move/from16 v21, v12

    :catch_1
    const/4 v14, 0x0

    :catch_2
    move-object v2, v14

    :goto_4
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_5

    :cond_6
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    :try_start_3
    const-string v4, "id"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->toInt()I

    move-result v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "notice"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/a;->a([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "url"

    invoke-virtual {v3, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "hideIcon"

    move/from16 v2, v21

    invoke-virtual {v3, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_3

    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->i()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v3, v0}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;-><init>()V

    const-string v2, "view_show_anti_marquee"

    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageName(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    move-result-object v0

    invoke-virtual {v0, v5}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventName(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p2 .. p2}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->j()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->fuid(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackClick(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;)V

    :catch_3
    :goto_5
    return-void
.end method

.method private a(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Lorg/json/JSONObject;

    aput-object v0, v6, v2

    const-class v0, Ljava/lang/String;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x184

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " show alert view "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "MiAntiSDK"

    invoke-static {v0, p2}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->e()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_1

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v0, "marqueeMsg"

    invoke-virtual {p2, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->e:Landroid/content/Context;

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    invoke-static {p2}, Lcom/xiaomi/gamecenter/sdk/utils/a;->a([B)Ljava/lang/String;

    move-result-object p2

    iget-object v0, v2, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "marquee_message"

    invoke-static {p1, v1, p2, v0}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;)V
    .locals 26

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v11, p3

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v7, v1, v9

    const/4 v10, 0x1

    aput-object v8, v1, v10

    const/4 v12, 0x2

    aput-object v11, v1, v12

    sget-object v2, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v5, v0, [Ljava/lang/Class;

    const-class v0, Ljava/lang/String;

    aput-object v0, v5, v9

    const-class v0, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    aput-object v0, v5, v10

    const-class v0, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;

    aput-object v0, v5, v12

    sget-object v6, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/16 v4, 0x181

    move-object v0, v1

    move-object/from16 v1, p0

    invoke-static/range {v0 .. v6}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    move-object v13, v1

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " onAntiStateChanged : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MiAntiSDK"

    invoke-static {v1, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/ui/b;->a()Lcom/xiaomi/gamecenter/sdk/anti/ui/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/anti/ui/b;->b()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/ui/b;->a()Lcom/xiaomi/gamecenter/sdk/anti/ui/b;

    move-result-object v0

    iget-object v1, v13, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->e:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/anti/ui/b;->a(Landroid/content/Context;)V

    :cond_1
    iget-object v0, v13, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, v13, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->e:Landroid/content/Context;

    const-string v2, "anti_addiction_milk"

    invoke-static {v1, v2}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    const-string v2, "anti_addiction_please_rest"

    invoke-direct {v13, v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    const-string v4, "anti_addiction_no_time_left"

    invoke-direct {v13, v0, v4}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->h()J

    move-result-wide v5

    const-wide/16 v14, 0x3e8

    div-long/2addr v5, v14

    const-wide/16 v16, 0x3c

    div-long v5, v5, v16

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    new-array v6, v10, [Ljava/lang/Object;

    aput-object v5, v6, v9

    invoke-static {v3, v4, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiConstants;->h:Ljava/lang/String;

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$2;->a:[I

    invoke-virtual {v8}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->ordinal()I

    move-result v6

    aget v5, v5, v6

    const-string v6, "normal"

    move/from16 v18, v9

    const-string v9, "anti_addiction_play_again_for_a_while"

    const/16 v19, 0x5

    move-wide/from16 v20, v14

    const-string v14, "server"

    const-string v15, "local"

    const-wide/16 v22, 0x5

    const-wide/16 v24, 0x0

    packed-switch v5, :pswitch_data_0

    const-string v0, "ignore"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->i(Ljava/lang/String;)V

    return-void

    :pswitch_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiSDK;->e()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, v13, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->f:Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$a;

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;->a()Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/thread/AppExecutors;->e()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$1;

    invoke-direct {v1, v13}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$1;-><init>(Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :pswitch_1
    iget-object v1, v13, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->e:Landroid/content/Context;

    const-string v2, "anti_addiction_tree"

    invoke-static {v1, v2}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    const-string v2, "anti_addiction_grown_healthy"

    invoke-direct {v13, v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "anti_addiction_cannot_play_new"

    invoke-direct {v13, v0, v3}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v0, "view_dialog_forbidden_dialog"

    goto :goto_0

    :pswitch_2
    iget-object v1, v13, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->e:Landroid/content/Context;

    const-string v2, "anti_time_limit_icon"

    invoke-static {v1, v2}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    const-string v2, "anti_addiction_night_late"

    invoke-direct {v13, v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    const-string v4, "anti_addiction_daily_time_left_new"

    invoke-direct {v13, v0, v4}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v6, v10, [Ljava/lang/Object;

    aput-object v5, v6, v18

    invoke-static {v3, v4, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v13, v0, v9}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v0, "view_show_5_min_forbidden_dialog"

    move-object v12, v0

    move-object v5, v4

    move v6, v10

    move-object v8, v14

    goto :goto_1

    :pswitch_3
    const-string v0, "view_dialog_no_time_dialog"

    :goto_0
    move-object v5, v4

    move-object v8, v6

    move v6, v12

    move-wide/from16 v22, v24

    move-object v12, v0

    goto :goto_1

    :pswitch_4
    iget-object v1, v13, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->e:Landroid/content/Context;

    const-string v2, "anti_duration_limit_icon"

    invoke-static {v1, v2}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->c(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    const-string v2, "anti_addiction_tired"

    invoke-direct {v13, v0, v2}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    const-string v4, "anti_addiction_today_time_left"

    invoke-direct {v13, v0, v4}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->h()J

    move-result-wide v5

    div-long v5, v5, v20

    div-long v5, v5, v16

    sub-long v5, v5, v22

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-array v8, v12, [Ljava/lang/Object;

    aput-object v5, v8, v18

    aput-object v6, v8, v10

    invoke-static {v3, v4, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v13, v0, v9}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v0, "view_dialog_5_left_dialog"

    move-object v12, v0

    move-object v5, v4

    move v6, v10

    move-object v8, v15

    :goto_1
    move-object v4, v3

    move-object v3, v2

    move v2, v1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/ui/b;->a()Lcom/xiaomi/gamecenter/sdk/anti/ui/b;

    move-result-object v0

    invoke-virtual {v11}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->g()I

    move-result v1

    if-ne v1, v10, :cond_2

    move-object v1, v7

    move v7, v10

    goto :goto_2

    :cond_2
    move-object v1, v7

    move/from16 v7, v18

    :goto_2
    move-wide/from16 v9, v22

    invoke-virtual/range {v0 .. v10}, Lcom/xiaomi/gamecenter/sdk/anti/ui/b;->a(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;J)V

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;-><init>()V

    const-string v1, "view_show_anti_dialog"

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageName(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    move-result-object v0

    invoke-virtual {v0, v12}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->curpageEventName(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11}, Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;->j()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->fuid(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackClick(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackEventBean;)V

    :cond_3
    :goto_3
    :pswitch_5
    return-void

    :pswitch_6
    invoke-direct {v13, v8, v11, v14}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;Ljava/lang/String;)V

    return-void

    :pswitch_7
    invoke-direct {v13, v8, v11, v15}, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;->a(Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;Lcom/xiaomi/gamecenter/sdk/anti/core/reporter/ReportResult;Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
