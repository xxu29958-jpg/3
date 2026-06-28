.class public Lcom/bantuxiaomi/utility/f;
.super Ljava/lang/Object;
.source "DeviceInfo.java"


# static fields
.field private static t:Lcom/bantuxiaomi/utility/f; = null

.field private static u:Landroid/content/Context; = null

.field private static final v:Ljava/lang/String; = "quicksdk"


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;

.field private l:Ljava/lang/String;

.field private m:Ljava/lang/String;

.field private n:Z

.field private o:Ljava/lang/String;

.field private p:I

.field private q:I

.field private r:F

.field private s:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 46
    sput-object v0, Lcom/bantuxiaomi/utility/f;->t:Lcom/bantuxiaomi/utility/f;

    .line 47
    sput-object v0, Lcom/bantuxiaomi/utility/f;->u:Landroid/content/Context;

    .line 465
    return-void
.end method

.method private constructor <init>()V
    .locals 6

    .prologue
    const/16 v4, 0x20

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const-string v3, "1"

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    .line 27
    const-string v3, ""

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->b:Ljava/lang/String;

    .line 28
    const-string v3, ""

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->c:Ljava/lang/String;

    .line 29
    const-string v3, ""

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->d:Ljava/lang/String;

    .line 30
    const-string v3, ""

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->e:Ljava/lang/String;

    .line 31
    const-string v3, ""

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->f:Ljava/lang/String;

    .line 32
    const-string v3, ""

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->g:Ljava/lang/String;

    .line 33
    const-string v3, ""

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->h:Ljava/lang/String;

    .line 34
    const-string v3, ""

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->i:Ljava/lang/String;

    .line 35
    const-string v3, ""

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->j:Ljava/lang/String;

    .line 36
    const-string v3, ""

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->k:Ljava/lang/String;

    .line 37
    const-string v3, ""

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->l:Ljava/lang/String;

    .line 38
    const-string v3, ""

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->m:Ljava/lang/String;

    .line 40
    const-string v3, ""

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->o:Ljava/lang/String;

    .line 65
    :try_start_0
    const-string v3, ""

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    iget-object v3, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    sget-object v3, Lcom/bantuxiaomi/utility/f;->u:Landroid/content/Context;

    const-string v4, "com_qk"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "device_id"

    const-string v5, ""

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    iget-object v4, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-direct {p0}, Lcom/bantuxiaomi/utility/f;->s()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "device_id"

    iget-object v5, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 67
    :cond_0
    :goto_0
    :try_start_1
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "-"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/bantuxiaomi/utility/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->g:Ljava/lang/String;

    .line 68
    const-string v3, "1"

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->h:Ljava/lang/String;

    .line 69
    const-string v3, "1"

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->i:Ljava/lang/String;

    .line 70
    const-string v3, "1"

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->o:Ljava/lang/String;

    .line 71
    const-string v3, "1"

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->j:Ljava/lang/String;

    .line 72
    sget-object v3, Lcom/bantuxiaomi/utility/f;->u:Landroid/content/Context;

    const-string v4, "IMEI"

    iget-object v5, p0, Lcom/bantuxiaomi/utility/f;->g:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    sget-object v3, Lcom/bantuxiaomi/utility/f;->u:Landroid/content/Context;

    const-string v4, "IMSI"

    iget-object v5, p0, Lcom/bantuxiaomi/utility/f;->g:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    sget-object v3, Lcom/bantuxiaomi/utility/f;->u:Landroid/content/Context;

    const-string v4, "SimSN"

    iget-object v5, p0, Lcom/bantuxiaomi/utility/f;->g:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    sget-object v3, Lcom/bantuxiaomi/utility/f;->u:Landroid/content/Context;

    const-string v4, "MobileNo"

    iget-object v5, p0, Lcom/bantuxiaomi/utility/f;->g:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    sget-object v3, Lcom/bantuxiaomi/utility/f;->u:Landroid/content/Context;

    const-string v4, "WifiMac"

    iget-object v5, p0, Lcom/bantuxiaomi/utility/f;->g:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->b:Ljava/lang/String;

    .line 78
    const-string v3, "Android"

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->c:Ljava/lang/String;

    .line 79
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->d:Ljava/lang/String;

    .line 80
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->e:Ljava/lang/String;

    .line 81
    const-string v3, "1"

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->f:Ljava/lang/String;

    .line 83
    invoke-static {}, Lcom/bantuxiaomi/utility/f;->t()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->k:Ljava/lang/String;

    .line 84
    invoke-static {}, Lcom/bantuxiaomi/utility/f;->u()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->l:Ljava/lang/String;

    .line 85
    sget-object v3, Lcom/bantuxiaomi/utility/f;->u:Landroid/content/Context;

    invoke-static {v3}, Lcom/bantuxiaomi/utility/f;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->m:Ljava/lang/String;

    .line 86
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/bantuxiaomi/utility/f;->n:Z

    .line 88
    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/bantuxiaomi/utility/f;->s:Z

    .line 90
    sget-object v3, Lcom/bantuxiaomi/utility/f;->u:Landroid/content/Context;

    const-string v4, "window"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/WindowManager;

    .line 91
    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 92
    .local v0, "display":Landroid/view/Display;
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 93
    .local v2, "metrics":Landroid/util/DisplayMetrics;
    invoke-virtual {v0, v2}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 95
    iget v3, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v3, p0, Lcom/bantuxiaomi/utility/f;->p:I

    .line 96
    iget v3, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v3, p0, Lcom/bantuxiaomi/utility/f;->q:I

    .line 97
    iget v3, v2, Landroid/util/DisplayMetrics;->density:F

    iput v3, p0, Lcom/bantuxiaomi/utility/f;->r:F
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 103
    .end local v0    # "display":Landroid/view/Display;
    .end local v2    # "metrics":Landroid/util/DisplayMetrics;
    :goto_1
    return-void

    .line 65
    :cond_1
    :try_start_2
    iget-object v3, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v4, :cond_0

    iget-object v3, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0x20

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    sget-object v3, Lcom/bantuxiaomi/utility/f;->u:Landroid/content/Context;

    const-string v4, "com_qk"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "device_id"

    iget-object v5, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v3

    :try_start_3
    invoke-direct {p0}, Lcom/bantuxiaomi/utility/f;->s()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto/16 :goto_0

    .line 99
    :catch_1
    move-exception v1

    .line 100
    .local v1, "e":Ljava/lang/Exception;
    const-string v3, "quick"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "DeviceInfo Exception\uff1a "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1
.end method

.method public static a(Landroid/content/Context;)Lcom/bantuxiaomi/utility/f;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 50
    sput-object p0, Lcom/bantuxiaomi/utility/f;->u:Landroid/content/Context;

    .line 51
    const-class v1, Lcom/bantuxiaomi/utility/f;

    monitor-enter v1

    .line 52
    :try_start_0
    sget-object v0, Lcom/bantuxiaomi/utility/f;->t:Lcom/bantuxiaomi/utility/f;

    if-nez v0, :cond_0

    .line 53
    new-instance v0, Lcom/bantuxiaomi/utility/f;

    invoke-direct {v0}, Lcom/bantuxiaomi/utility/f;-><init>()V

    sput-object v0, Lcom/bantuxiaomi/utility/f;->t:Lcom/bantuxiaomi/utility/f;

    .line 51
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    sget-object v0, Lcom/bantuxiaomi/utility/f;->t:Lcom/bantuxiaomi/utility/f;

    return-object v0

    .line 51
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    .line 474
    const-string v1, ""

    .line 475
    .local v1, "value":Ljava/lang/String;
    const-string v2, "quicksdk"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 477
    .local v0, "preferences":Landroid/content/SharedPreferences;
    :try_start_0
    const-string v2, "-1"

    invoke-interface {v0, p1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 481
    :goto_0
    return-object v1

    :catch_0
    move-exception v2

    goto :goto_0
.end method

.method private a(F)V
    .locals 0
    .param p1, "dPI"    # F

    .prologue
    .line 455
    iput p1, p0, Lcom/bantuxiaomi/utility/f;->r:F

    .line 456
    return-void
.end method

.method private a(I)V
    .locals 0
    .param p1, "screenWidth"    # I

    .prologue
    .line 439
    iput p1, p0, Lcom/bantuxiaomi/utility/f;->p:I

    .line 440
    return-void
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 467
    const-string v1, "quicksdk"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 468
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 469
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 470
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 471
    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 0
    .param p1, "deviceID"    # Ljava/lang/String;

    .prologue
    .line 312
    iput-object p1, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    .line 313
    return-void
.end method

.method private a(Z)V
    .locals 0
    .param p1, "isMobile"    # Z

    .prologue
    .line 423
    iput-boolean p1, p0, Lcom/bantuxiaomi/utility/f;->n:Z

    .line 424
    return-void
.end method

.method private static b(Landroid/content/Context;)Ljava/lang/String;
    .locals 8
    .param p0, "mContext"    # Landroid/content/Context;

    .prologue
    .line 288
    const-wide/16 v1, 0x0

    .line 292
    .local v1, "availMem":J
    :try_start_0
    const-string v4, "activity"

    invoke-virtual {p0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 295
    .local v0, "am":Landroid/app/ActivityManager;
    new-instance v3, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v3}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 296
    .local v3, "mi":Landroid/app/ActivityManager$MemoryInfo;
    invoke-virtual {v0, v3}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 299
    iget-wide v4, v3, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    const-wide/32 v6, 0x100000

    div-long v1, v4, v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 304
    .end local v0    # "am":Landroid/app/ActivityManager;
    .end local v3    # "mi":Landroid/app/ActivityManager$MemoryInfo;
    :goto_0
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 301
    :catch_0
    move-exception v4

    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method private b(I)V
    .locals 0
    .param p1, "screenHeight"    # I

    .prologue
    .line 447
    iput p1, p0, Lcom/bantuxiaomi/utility/f;->q:I

    .line 448
    return-void
.end method

.method private b(Ljava/lang/String;)V
    .locals 0
    .param p1, "deviceName"    # Ljava/lang/String;

    .prologue
    .line 320
    iput-object p1, p0, Lcom/bantuxiaomi/utility/f;->b:Ljava/lang/String;

    .line 321
    return-void
.end method

.method private b(Z)V
    .locals 0
    .param p1, "isRoot"    # Z

    .prologue
    .line 463
    iput-boolean p1, p0, Lcom/bantuxiaomi/utility/f;->s:Z

    .line 464
    return-void
.end method

.method private c(Ljava/lang/String;)V
    .locals 0
    .param p1, "oSName"    # Ljava/lang/String;

    .prologue
    .line 328
    iput-object p1, p0, Lcom/bantuxiaomi/utility/f;->c:Ljava/lang/String;

    .line 329
    return-void
.end method

.method private d(Ljava/lang/String;)V
    .locals 0
    .param p1, "oSVersion"    # Ljava/lang/String;

    .prologue
    .line 336
    iput-object p1, p0, Lcom/bantuxiaomi/utility/f;->d:Ljava/lang/String;

    .line 337
    return-void
.end method

.method private e(Ljava/lang/String;)V
    .locals 0
    .param p1, "oSLanguage"    # Ljava/lang/String;

    .prologue
    .line 344
    iput-object p1, p0, Lcom/bantuxiaomi/utility/f;->e:Ljava/lang/String;

    .line 345
    return-void
.end method

.method private f(Ljava/lang/String;)V
    .locals 0
    .param p1, "countryCode"    # Ljava/lang/String;

    .prologue
    .line 352
    iput-object p1, p0, Lcom/bantuxiaomi/utility/f;->f:Ljava/lang/String;

    .line 353
    return-void
.end method

.method private g(Ljava/lang/String;)V
    .locals 0
    .param p1, "iMEI"    # Ljava/lang/String;

    .prologue
    .line 363
    iput-object p1, p0, Lcom/bantuxiaomi/utility/f;->g:Ljava/lang/String;

    .line 364
    return-void
.end method

.method private h(Ljava/lang/String;)V
    .locals 0
    .param p1, "iMSI"    # Ljava/lang/String;

    .prologue
    .line 375
    iput-object p1, p0, Lcom/bantuxiaomi/utility/f;->h:Ljava/lang/String;

    .line 376
    return-void
.end method

.method private i(Ljava/lang/String;)V
    .locals 0
    .param p1, "simSN"    # Ljava/lang/String;

    .prologue
    .line 383
    iput-object p1, p0, Lcom/bantuxiaomi/utility/f;->i:Ljava/lang/String;

    .line 384
    return-void
.end method

.method private j(Ljava/lang/String;)V
    .locals 0
    .param p1, "wifiMac"    # Ljava/lang/String;

    .prologue
    .line 391
    iput-object p1, p0, Lcom/bantuxiaomi/utility/f;->j:Ljava/lang/String;

    .line 392
    return-void
.end method

.method private k(Ljava/lang/String;)V
    .locals 0
    .param p1, "cpuType"    # Ljava/lang/String;

    .prologue
    .line 399
    iput-object p1, p0, Lcom/bantuxiaomi/utility/f;->k:Ljava/lang/String;

    .line 400
    return-void
.end method

.method private l(Ljava/lang/String;)V
    .locals 0
    .param p1, "totalMem"    # Ljava/lang/String;

    .prologue
    .line 407
    iput-object p1, p0, Lcom/bantuxiaomi/utility/f;->l:Ljava/lang/String;

    .line 408
    return-void
.end method

.method private m(Ljava/lang/String;)V
    .locals 0
    .param p1, "availMem"    # Ljava/lang/String;

    .prologue
    .line 415
    iput-object p1, p0, Lcom/bantuxiaomi/utility/f;->m:Ljava/lang/String;

    .line 416
    return-void
.end method

.method private n(Ljava/lang/String;)V
    .locals 0
    .param p1, "mobileNo"    # Ljava/lang/String;

    .prologue
    .line 431
    iput-object p1, p0, Lcom/bantuxiaomi/utility/f;->o:Ljava/lang/String;

    .line 432
    return-void
.end method

.method private r()V
    .locals 5

    .prologue
    const/16 v3, 0x20

    .line 111
    :try_start_0
    const-string v2, ""

    iput-object v2, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    .line 113
    iget-object v2, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 115
    sget-object v2, Lcom/bantuxiaomi/utility/f;->u:Landroid/content/Context;

    const-string v3, "com_qk"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 116
    .local v1, "settings":Landroid/content/SharedPreferences;
    const-string v2, "device_id"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    .line 118
    iget-object v2, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 120
    invoke-direct {p0}, Lcom/bantuxiaomi/utility/f;->s()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    .line 126
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 127
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "device_id"

    iget-object v3, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 128
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 146
    .end local v0    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v1    # "settings":Landroid/content/SharedPreferences;
    :cond_0
    :goto_0
    return-void

    .line 134
    :cond_1
    iget-object v2, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-le v2, v3, :cond_0

    .line 135
    iget-object v2, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    const/4 v3, 0x0

    const/16 v4, 0x20

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    .line 136
    sget-object v2, Lcom/bantuxiaomi/utility/f;->u:Landroid/content/Context;

    const-string v3, "com_qk"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 137
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 138
    .restart local v0    # "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "device_id"

    iget-object v3, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 139
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 144
    .end local v0    # "editor":Landroid/content/SharedPreferences$Editor;
    :catch_0
    move-exception v2

    invoke-direct {p0}, Lcom/bantuxiaomi/utility/f;->s()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    goto :goto_0
.end method

.method private s()Ljava/lang/String;
    .locals 20

    .prologue
    .line 156
    :try_start_0
    const-string v17, "MD5"

    invoke-static/range {v17 .. v17}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-result-object v10

    .line 165
    .local v10, "md":Ljava/security/MessageDigest;
    :try_start_1
    new-instance v17, Ljava/lang/StringBuilder;

    invoke-direct/range {v17 .. v17}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v18, Landroid/os/Build;->BOARD:Ljava/lang/String;

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    sget-object v18, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    sget-object v18, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    sget-object v18, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    sget-object v18, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    .line 166
    sget-object v18, Landroid/os/Build;->ID:Ljava/lang/String;

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    sget-object v18, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    .line 165
    invoke-virtual/range {v17 .. v17}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 169
    .local v8, "m_szDevIDShort":Ljava/lang/String;
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v17

    const-string v18, "-"

    const-string v19, ""

    invoke-virtual/range {v17 .. v19}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Lcom/bantuxiaomi/utility/k;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 174
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v17

    const-string v18, "-"

    const-string v19, ""

    invoke-virtual/range {v17 .. v19}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Lcom/bantuxiaomi/utility/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 175
    .local v5, "deviceId":Ljava/lang/String;
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v17

    const-string v18, "-"

    const-string v19, ""

    invoke-virtual/range {v17 .. v19}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Lcom/bantuxiaomi/utility/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 176
    .local v15, "subscriberId":Ljava/lang/String;
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v17

    const-string v18, "-"

    const-string v19, ""

    invoke-virtual/range {v17 .. v19}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Lcom/bantuxiaomi/utility/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 178
    .local v14, "simSerialNumber":Ljava/lang/String;
    sget-object v17, Lcom/bantuxiaomi/utility/f;->u:Landroid/content/Context;

    const-string v18, "IMEI"

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-static {v0, v1, v5}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    sget-object v17, Lcom/bantuxiaomi/utility/f;->u:Landroid/content/Context;

    const-string v18, "IMSI"

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-static {v0, v1, v15}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    sget-object v17, Lcom/bantuxiaomi/utility/f;->u:Landroid/content/Context;

    const-string v18, "SimSN"

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-static {v0, v1, v14}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    sget-object v17, Lcom/bantuxiaomi/utility/f;->u:Landroid/content/Context;

    const-string v18, "MobileNo"

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/bantuxiaomi/utility/f;->g:Ljava/lang/String;

    move-object/from16 v19, v0

    invoke-static/range {v17 .. v19}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    sget-object v17, Lcom/bantuxiaomi/utility/f;->u:Landroid/content/Context;

    const-string v18, "WifiMac"

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/bantuxiaomi/utility/f;->g:Ljava/lang/String;

    move-object/from16 v19, v0

    invoke-static/range {v17 .. v19}, Lcom/bantuxiaomi/utility/f;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v17

    const-string v18, "-"

    const-string v19, ""

    invoke-virtual/range {v17 .. v19}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Lcom/bantuxiaomi/utility/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 186
    .local v3, "androidId":Ljava/lang/String;
    const-string v17, "9774d56d682e549c"

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_0

    .line 187
    new-instance v12, Ljava/util/Random;

    invoke-direct {v12}, Ljava/util/Random;-><init>()V

    .line 188
    .local v12, "random":Ljava/util/Random;
    new-instance v17, Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/util/Random;->nextInt()I

    move-result v18

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v18

    invoke-static/range {v18 .. v18}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v18

    invoke-direct/range {v17 .. v18}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12}, Ljava/util/Random;->nextInt()I

    move-result v18

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    .line 189
    invoke-virtual {v12}, Ljava/util/Random;->nextInt()I

    move-result v18

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    .line 188
    invoke-virtual/range {v17 .. v17}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 191
    .end local v12    # "random":Ljava/util/Random;
    :cond_0
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v17

    const-string v18, "-"

    const-string v19, ""

    invoke-virtual/range {v17 .. v19}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Lcom/bantuxiaomi/utility/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 194
    .local v13, "serialnum":Ljava/lang/String;
    new-instance v17, Ljava/lang/StringBuilder;

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v18

    invoke-direct/range {v17 .. v18}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_1

    const-string v5, "null"

    .end local v5    # "deviceId":Ljava/lang/String;
    :cond_1
    move-object/from16 v0, v17

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    .line 195
    invoke-static {v14}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_2

    const-string v14, "null"

    .end local v14    # "simSerialNumber":Ljava/lang/String;
    :cond_2
    move-object/from16 v0, v17

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    .line 196
    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_3

    const-string v15, "null"

    .end local v15    # "subscriberId":Ljava/lang/String;
    :cond_3
    move-object/from16 v0, v17

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    .line 197
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_4

    const-string v3, "null"

    .end local v3    # "androidId":Ljava/lang/String;
    :cond_4
    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    .line 198
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_5

    const-string v13, "null"

    .end local v13    # "serialnum":Ljava/lang/String;
    :cond_5
    move-object/from16 v0, v17

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    .line 194
    invoke-virtual/range {v17 .. v17}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    .line 200
    .local v16, "uniqueId":Ljava/lang/String;
    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->getBytes()[B

    move-result-object v17

    const/16 v18, 0x0

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    move-result v19

    move-object/from16 v0, v17

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-virtual {v10, v0, v1, v2}, Ljava/security/MessageDigest;->update([BII)V

    .line 202
    invoke-virtual {v10}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v11

    .line 204
    .local v11, "p_md5Data":[B
    new-instance v9, Ljava/lang/String;

    invoke-direct {v9}, Ljava/lang/String;-><init>()V

    .line 205
    .local v9, "m_szUniqueID":Ljava/lang/String;
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    array-length v0, v11

    move/from16 v17, v0

    move/from16 v0, v17

    if-lt v7, v0, :cond_6

    .line 214
    sget-object v17, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    move-object/from16 v0, v17

    invoke-virtual {v9, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v17

    .line 218
    .end local v7    # "i":I
    .end local v8    # "m_szDevIDShort":Ljava/lang/String;
    .end local v9    # "m_szUniqueID":Ljava/lang/String;
    .end local v10    # "md":Ljava/security/MessageDigest;
    .end local v11    # "p_md5Data":[B
    .end local v16    # "uniqueId":Ljava/lang/String;
    :goto_1
    return-object v17

    .line 160
    :catch_0
    move-exception v17

    invoke-virtual/range {v17 .. v17}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 161
    const-string v17, ""

    goto :goto_1

    .line 206
    .restart local v7    # "i":I
    .restart local v8    # "m_szDevIDShort":Ljava/lang/String;
    .restart local v9    # "m_szUniqueID":Ljava/lang/String;
    .restart local v10    # "md":Ljava/security/MessageDigest;
    .restart local v11    # "p_md5Data":[B
    .restart local v16    # "uniqueId":Ljava/lang/String;
    :cond_6
    :try_start_2
    aget-byte v17, v11, v7

    move/from16 v0, v17

    and-int/lit16 v4, v0, 0xff

    .line 209
    .local v4, "b":I
    const/16 v17, 0xf

    move/from16 v0, v17

    if-gt v4, v0, :cond_7

    .line 210
    new-instance v17, Ljava/lang/StringBuilder;

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v18

    invoke-direct/range {v17 .. v18}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v18, "0"

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 212
    :cond_7
    new-instance v17, Ljava/lang/StringBuilder;

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v18

    invoke-direct/range {v17 .. v18}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-result-object v9

    .line 205
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 216
    .end local v4    # "b":I
    .end local v7    # "i":I
    .end local v8    # "m_szDevIDShort":Ljava/lang/String;
    .end local v9    # "m_szUniqueID":Ljava/lang/String;
    .end local v10    # "md":Ljava/security/MessageDigest;
    .end local v11    # "p_md5Data":[B
    .end local v16    # "uniqueId":Ljava/lang/String;
    :catch_1
    move-exception v6

    .line 217
    .local v6, "ex":Ljava/lang/Exception;
    const-string v17, "Baselib"

    new-instance v18, Ljava/lang/StringBuilder;

    const-string v19, "getDeviceUniqueId  Exception "

    invoke-direct/range {v18 .. v19}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v19

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    invoke-static/range {v17 .. v18}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    const-string v17, ""

    goto :goto_1
.end method

.method private static t()Ljava/lang/String;
    .locals 8

    .prologue
    .line 226
    const-string v5, "/proc/cpuinfo"

    .line 227
    .local v5, "str1":Ljava/lang/String;
    const-string v1, ""

    .line 231
    .local v1, "cpuType":Ljava/lang/String;
    :try_start_0
    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v5}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    .line 232
    .local v2, "fr":Ljava/io/FileReader;
    new-instance v4, Ljava/io/BufferedReader;

    const/16 v6, 0x2000

    invoke-direct {v4, v2, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 233
    .local v4, "localBufferedReader":Ljava/io/BufferedReader;
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    .line 234
    const-string v7, "\\s+"

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 235
    .local v0, "arrayOfString":[Ljava/lang/String;
    const/4 v3, 0x2

    .local v3, "i":I
    :goto_0
    array-length v6, v0

    if-lt v3, v6, :cond_0

    .line 241
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    .line 245
    .end local v0    # "arrayOfString":[Ljava/lang/String;
    .end local v2    # "fr":Ljava/io/FileReader;
    .end local v3    # "i":I
    .end local v4    # "localBufferedReader":Ljava/io/BufferedReader;
    :goto_1
    return-object v1

    .line 236
    .restart local v0    # "arrayOfString":[Ljava/lang/String;
    .restart local v2    # "fr":Ljava/io/FileReader;
    .restart local v3    # "i":I
    .restart local v4    # "localBufferedReader":Ljava/io/BufferedReader;
    :cond_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v7, v0, v3

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 237
    array-length v6, v0

    add-int/lit8 v6, v6, -0x1

    if-ge v3, v6, :cond_1

    .line 238
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 235
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .end local v0    # "arrayOfString":[Ljava/lang/String;
    .end local v2    # "fr":Ljava/io/FileReader;
    .end local v3    # "i":I
    .end local v4    # "localBufferedReader":Ljava/io/BufferedReader;
    :catch_0
    move-exception v6

    goto :goto_1
.end method

.method private static u()Ljava/lang/String;
    .locals 9

    .prologue
    .line 251
    const-string v6, "/proc/meminfo"

    .line 252
    .local v6, "path":Ljava/lang/String;
    const/4 v3, 0x0

    .line 253
    .local v3, "content":Ljava/lang/String;
    const/4 v1, 0x0

    .line 256
    .local v1, "br":Ljava/io/BufferedReader;
    :try_start_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/FileReader;

    invoke-direct {v7, v6}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const/16 v8, 0x8

    invoke-direct {v2, v7, v8}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 258
    .end local v1    # "br":Ljava/io/BufferedReader;
    .local v2, "br":Ljava/io/BufferedReader;
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_7
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_6
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result-object v5

    .local v5, "line":Ljava/lang/String;
    if-eqz v5, :cond_0

    .line 259
    move-object v3, v5

    .line 266
    :cond_0
    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_5

    move-object v1, v2

    .line 276
    .end local v2    # "br":Ljava/io/BufferedReader;
    .end local v5    # "line":Ljava/lang/String;
    .restart local v1    # "br":Ljava/io/BufferedReader;
    :cond_1
    :goto_0
    const/16 v7, 0x3a

    invoke-virtual {v3, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 278
    .local v0, "begin":I
    const/16 v7, 0x6b

    invoke-virtual {v3, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 280
    .local v4, "end":I
    add-int/lit8 v7, v0, 0x1

    invoke-virtual {v3, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 281
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    div-int/lit16 v7, v7, 0x400

    int-to-long v7, v7

    .line 283
    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    return-object v7

    .line 262
    .end local v0    # "begin":I
    .end local v4    # "end":I
    :catch_0
    move-exception v7

    :goto_1
    :try_start_3
    invoke-virtual {v7}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 266
    if-eqz v1, :cond_1

    .line 268
    :try_start_4
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_0

    .line 270
    :catch_1
    move-exception v7

    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 263
    :catch_2
    move-exception v7

    :goto_2
    :try_start_5
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 266
    if-eqz v1, :cond_1

    .line 268
    :try_start_6
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    goto :goto_0

    .line 270
    :catch_3
    move-exception v7

    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 265
    :catchall_0
    move-exception v7

    .line 266
    :goto_3
    if-eqz v1, :cond_2

    .line 268
    :try_start_7
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_4

    .line 273
    :cond_2
    :goto_4
    throw v7

    .line 270
    :catch_4
    move-exception v8

    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_4

    .end local v1    # "br":Ljava/io/BufferedReader;
    .restart local v2    # "br":Ljava/io/BufferedReader;
    .restart local v5    # "line":Ljava/lang/String;
    :catch_5
    move-exception v7

    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    move-object v1, v2

    .end local v2    # "br":Ljava/io/BufferedReader;
    .restart local v1    # "br":Ljava/io/BufferedReader;
    goto :goto_0

    .line 265
    .end local v1    # "br":Ljava/io/BufferedReader;
    .end local v5    # "line":Ljava/lang/String;
    .restart local v2    # "br":Ljava/io/BufferedReader;
    :catchall_1
    move-exception v7

    move-object v1, v2

    .end local v2    # "br":Ljava/io/BufferedReader;
    .restart local v1    # "br":Ljava/io/BufferedReader;
    goto :goto_3

    .line 263
    .end local v1    # "br":Ljava/io/BufferedReader;
    .restart local v2    # "br":Ljava/io/BufferedReader;
    :catch_6
    move-exception v7

    move-object v1, v2

    .end local v2    # "br":Ljava/io/BufferedReader;
    .restart local v1    # "br":Ljava/io/BufferedReader;
    goto :goto_2

    .line 262
    .end local v1    # "br":Ljava/io/BufferedReader;
    .restart local v2    # "br":Ljava/io/BufferedReader;
    :catch_7
    move-exception v7

    move-object v1, v2

    .end local v2    # "br":Ljava/io/BufferedReader;
    .restart local v1    # "br":Ljava/io/BufferedReader;
    goto :goto_1
.end method

.method private v()Ljava/lang/String;
    .locals 1

    .prologue
    .line 379
    iget-object v0, p0, Lcom/bantuxiaomi/utility/f;->i:Ljava/lang/String;

    return-object v0
.end method

.method private w()Ljava/lang/String;
    .locals 1

    .prologue
    .line 427
    iget-object v0, p0, Lcom/bantuxiaomi/utility/f;->o:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 1

    .prologue
    .line 308
    iget-object v0, p0, Lcom/bantuxiaomi/utility/f;->a:Ljava/lang/String;

    return-object v0
.end method

.method public final b()Ljava/lang/String;
    .locals 1

    .prologue
    .line 316
    iget-object v0, p0, Lcom/bantuxiaomi/utility/f;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final c()Ljava/lang/String;
    .locals 1

    .prologue
    .line 324
    iget-object v0, p0, Lcom/bantuxiaomi/utility/f;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final d()Ljava/lang/String;
    .locals 1

    .prologue
    .line 332
    iget-object v0, p0, Lcom/bantuxiaomi/utility/f;->d:Ljava/lang/String;

    return-object v0
.end method

.method public final e()Ljava/lang/String;
    .locals 1

    .prologue
    .line 340
    iget-object v0, p0, Lcom/bantuxiaomi/utility/f;->e:Ljava/lang/String;

    return-object v0
.end method

.method public final f()Ljava/lang/String;
    .locals 1

    .prologue
    .line 348
    iget-object v0, p0, Lcom/bantuxiaomi/utility/f;->f:Ljava/lang/String;

    return-object v0
.end method

.method public final g()Ljava/lang/String;
    .locals 3

    .prologue
    .line 356
    iget-object v0, p0, Lcom/bantuxiaomi/utility/f;->g:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bantuxiaomi/utility/f;->g:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 357
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bantuxiaomi/utility/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/utility/f;->g:Ljava/lang/String;

    .line 359
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/utility/f;->g:Ljava/lang/String;

    return-object v0
.end method

.method public final h()Ljava/lang/String;
    .locals 3

    .prologue
    .line 368
    iget-object v0, p0, Lcom/bantuxiaomi/utility/f;->h:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bantuxiaomi/utility/f;->h:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 369
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bantuxiaomi/utility/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/utility/f;->h:Ljava/lang/String;

    .line 371
    :cond_0
    iget-object v0, p0, Lcom/bantuxiaomi/utility/f;->h:Ljava/lang/String;

    return-object v0
.end method

.method public final i()Ljava/lang/String;
    .locals 1

    .prologue
    .line 387
    iget-object v0, p0, Lcom/bantuxiaomi/utility/f;->j:Ljava/lang/String;

    return-object v0
.end method

.method public final j()Ljava/lang/String;
    .locals 1

    .prologue
    .line 395
    iget-object v0, p0, Lcom/bantuxiaomi/utility/f;->k:Ljava/lang/String;

    return-object v0
.end method

.method public final k()Ljava/lang/String;
    .locals 1

    .prologue
    .line 403
    iget-object v0, p0, Lcom/bantuxiaomi/utility/f;->l:Ljava/lang/String;

    return-object v0
.end method

.method public final l()Ljava/lang/String;
    .locals 1

    .prologue
    .line 411
    iget-object v0, p0, Lcom/bantuxiaomi/utility/f;->m:Ljava/lang/String;

    return-object v0
.end method

.method public final m()Z
    .locals 1

    .prologue
    .line 419
    iget-boolean v0, p0, Lcom/bantuxiaomi/utility/f;->n:Z

    return v0
.end method

.method public final n()I
    .locals 1

    .prologue
    .line 435
    iget v0, p0, Lcom/bantuxiaomi/utility/f;->p:I

    return v0
.end method

.method public final o()I
    .locals 1

    .prologue
    .line 443
    iget v0, p0, Lcom/bantuxiaomi/utility/f;->q:I

    return v0
.end method

.method public final p()F
    .locals 1

    .prologue
    .line 451
    iget v0, p0, Lcom/bantuxiaomi/utility/f;->r:F

    return v0
.end method

.method public final q()Z
    .locals 1

    .prologue
    .line 459
    iget-boolean v0, p0, Lcom/bantuxiaomi/utility/f;->s:Z

    return v0
.end method
