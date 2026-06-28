.class public Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;
    }
.end annotation


# static fields
.field private static final A:Ljava/lang/String; = "android-samsung"

.field private static final B:Ljava/lang/String; = "ro.sony.irremote.protocol_type"

.field private static final C:Ljava/lang/String; = "ro.sony.fota.encrypteddata"

.field private static final D:Ljava/lang/String; = "android-sonyericsson"

.field private static final E:Ljava/lang/String; = "ro.letv.release.version"

.field private static final F:Ljava/lang/String; = "ro.letv.release.version_date"

.field private static final G:Ljava/lang/String; = "ro.product.letv_name"

.field private static final H:Ljava/lang/String; = "ro.product.letv_model"

.field private static final I:Ljava/lang/String; = "ro.gn.gnromvernumber"

.field private static final J:Ljava/lang/String; = "ro.gn.amigo.systemui.support"

.field private static final K:Ljava/lang/String; = "amigo"

.field private static final L:Ljava/lang/String; = "android-gionee"

.field private static final M:Ljava/lang/String; = "ro.yulong.version.release"

.field private static final N:Ljava/lang/String; = "ro.yulong.version.tag"

.field private static final O:Ljava/lang/String; = "android-coolpad"

.field private static final P:Ljava/lang/String; = "htc.build.stage"

.field private static final Q:Ljava/lang/String; = "ro.htc.bluetooth.sap"

.field private static final R:Ljava/lang/String; = "android-htc-rev"

.field private static final S:Ljava/lang/String; = "ro.lge.swversion"

.field private static final T:Ljava/lang/String; = "ro.lge.swversion_short"

.field private static final U:Ljava/lang/String; = "ro.lge.factoryversion"

.field private static final V:Ljava/lang/String; = "ro.lenovo.device"

.field private static final W:Ljava/lang/String; = "ro.lenovo.platform"

.field private static final X:Ljava/lang/String; = "ro.lenovo.adb"

.field private static final Y:Ljava/lang/String; = "android-lenovo"

.field private static final Z:Ljava/lang/String; = "ro.smartisan.version"

.field private static final a:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

.field private static final aa:Ljava/lang/String; = "ro.product.rom.name"

.field private static final ab:Ljava/lang/String; = "ro.product.rom.verision"

.field private static final ac:Ljava/lang/String; = "ro.build.id"

.field private static final b:Ljava/lang/String; = "ro.build.display.id"

.field private static final c:Ljava/lang/String; = "ro.build.version.base_os"

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect; = null

.field private static final d:Ljava/lang/String; = "ro.com.google.clientidbase"

.field private static final e:Ljava/lang/String; = "ro.build.version.incremental"

.field private static final f:Ljava/lang/String; = "ro.miui.ui.version.name"

.field private static final g:Ljava/lang/String; = "ro.miui.ui.version.code"

.field private static final h:Ljava/lang/String; = "android-xiaomi"

.field private static final i:Ljava/lang/String; = "ro.build.version.emui"

.field private static final j:Ljava/lang/String; = "ro.build.hw_emui_api_level"

.field private static final k:Ljava/lang/String; = "ro.confg.hw_systemversion"

.field private static final l:Ljava/lang/String; = "ro.flyme.published"

.field private static final m:Ljava/lang/String; = "ro.meizu.setupwizard.flyme"

.field private static final n:Ljava/lang/String; = "Flyme"

.field private static final o:Ljava/lang/String; = "ro.oppo.theme.version"

.field private static final p:Ljava/lang/String; = "ro.oppo.version"

.field private static final q:Ljava/lang/String; = "ro.build.version.opporom"

.field private static final r:Ljava/lang/String; = "OPPO"

.field private static final s:Ljava/lang/String; = "android-oppo"

.field private static final t:Ljava/lang/String; = "ro.vivo.board.version"

.field private static final u:Ljava/lang/String; = "ro.vivo.os.name"

.field private static final v:Ljava/lang/String; = "ro.vivo.os.version"

.field private static final w:Ljava/lang/String; = "ro.vivo.os.build.display.id"

.field private static final x:Ljava/lang/String; = "ro.vivo.rom.version"

.field private static final y:Ljava/lang/String; = "android-vivo"

.field private static final z:Ljava/lang/String; = "samsung"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->b()Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    return-object v0
.end method

.method private static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p0, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    aput-object v2, v6, v8

    const-class v7, Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x776

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object p0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_0
    :try_start_0
    const-string v1, "android.os.SystemProperties"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "get"

    new-array v3, v0, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    aput-object v4, v3, v8

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p0, v0, v8

    const/4 p0, 0x0

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const-string p0, ""

    return-object p0
.end method

.method private static b()Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;
    .locals 15

    const-string v0, "ro.build.version.base_os"

    const-string v1, "ro.com.google.clientidbase"

    const-string v2, "ro.letv.release.version"

    const-string v3, "ro.smartisan.version"

    const-string v4, "ro.build.version.emui"

    const-string v5, "ro.product.rom.name"

    const-string v6, "ro.miui.ui.version.name"

    const/4 v7, 0x0

    new-array v8, v7, [Ljava/lang/Object;

    sget-object v10, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v13, v7, [Ljava/lang/Class;

    const-class v14, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    const/4 v9, 0x0

    const/4 v11, 0x1

    const/16 v12, 0x777

    invoke-static/range {v8 .. v14}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v8

    iget-boolean v9, v8, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v9, :cond_0

    iget-object v0, v8, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    return-object v0

    :cond_0
    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->Other:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    :try_start_0
    invoke-static {v6}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const-string v10, "[\\d.]+"

    const/4 v11, 0x1

    if-eqz v9, :cond_22

    :try_start_1
    const-string v9, "ro.miui.ui.version.code"

    invoke-static {v9}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_1

    goto/16 :goto_12

    :cond_1
    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_21

    const-string v6, "joyui"

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto/16 :goto_11

    :cond_2
    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    const-string v6, "\\."

    if-eqz v5, :cond_1f

    :try_start_2
    const-string v5, "ro.build.hw_emui_api_level"

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1f

    const-string v5, "ro.confg.hw_systemversion"

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    goto/16 :goto_10

    :cond_3
    const-string v4, "ro.meizu.setupwizard.flyme"

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    const-string v5, "ro.build.display.id"

    if-eqz v4, :cond_1e

    :try_start_3
    const-string v4, "ro.flyme.published"

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_4

    goto/16 :goto_f

    :cond_4
    const-string v4, "ro.oppo.theme.version"

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    const-string v9, "ro.build.version.opporom"

    if-eqz v4, :cond_1d

    :try_start_4
    const-string v4, "ro.oppo.version"

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1d

    invoke-static {v9}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_5

    goto/16 :goto_e

    :cond_5
    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7

    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->SmartisanOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_6
    :goto_0
    invoke-virtual {v8, v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->a(Ljava/lang/String;)V

    goto/16 :goto_13

    :cond_7
    const-string v3, "ro.vivo.os.name"

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    const-string v4, "ro.vivo.os.version"

    if-eqz v3, :cond_1c

    :try_start_5
    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1c

    const-string v3, "ro.vivo.os.build.display.id"

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_8

    goto/16 :goto_d

    :cond_8
    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1b

    const-string v3, "ro.product.letv_name"

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1b

    const-string v3, "ro.product.letv_model"

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_9

    goto/16 :goto_c

    :cond_9
    const-string v2, "ro.gn.gnromvernumber"

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1a

    const-string v2, "ro.gn.amigo.systemui.support"

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_a

    goto/16 :goto_a

    :cond_a
    const-string v2, "ro.sony.irremote.protocol_type"

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_11

    const-string v2, "ro.sony.fota.encrypteddata"

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_b

    goto/16 :goto_3

    :cond_b
    const-string v2, "ro.yulong.version.release"

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    const-string v2, "ro.yulong.version.tag"

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_c

    goto/16 :goto_5

    :cond_c
    const-string v2, "htc.build.stage"

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_12

    const-string v2, "ro.htc.bluetooth.sap"

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_d

    goto/16 :goto_4

    :cond_d
    const-string v2, "ro.lge.swversion"

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_19

    const-string v2, "ro.lge.swversion_short"

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_19

    const-string v2, "ro.lge.factoryversion"

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_e

    goto/16 :goto_9

    :cond_e
    const-string v2, "ro.lenovo.device"

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_14

    const-string v2, "ro.lenovo.platform"

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_14

    const-string v2, "ro.lenovo.adb"

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_f

    goto/16 :goto_7

    :cond_f
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/g;->d()Z

    move-result v2

    if-eqz v2, :cond_10

    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->HarmonyOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    :goto_1
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/g;->e()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    :cond_10
    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_15

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_13

    :sswitch_0
    const-string v1, "android-samsung"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    :goto_2
    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->SamSung:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    goto/16 :goto_13

    :sswitch_1
    const-string v1, "android-sonyericsson"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    :cond_11
    :goto_3
    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->Sony:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    goto/16 :goto_13

    :sswitch_2
    const-string v1, "android-htc-rev"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    :cond_12
    :goto_4
    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->Sense:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    goto/16 :goto_13

    :sswitch_3
    const-string v1, "android-coolpad"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    :cond_13
    :goto_5
    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->YuLong:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    goto/16 :goto_13

    :sswitch_4
    const-string v1, "android-xiaomi"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->MIUI:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    goto/16 :goto_13

    :sswitch_5
    const-string v1, "android-vivo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->FuntouchOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    goto/16 :goto_13

    :sswitch_6
    const-string v1, "android-oppo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    :goto_6
    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->ColorOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    goto/16 :goto_13

    :sswitch_7
    const-string v1, "android-lenovo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    :cond_14
    :goto_7
    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->Lenovo:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    goto/16 :goto_13

    :sswitch_8
    const-string v1, "android-gionee"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    :goto_8
    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->AmigoOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    goto/16 :goto_13

    :cond_15
    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_17

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_24

    const-string v1, "Flyme"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_16

    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->Flyme:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    goto/16 :goto_13

    :cond_16
    const-string v1, "amigo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_24

    goto :goto_8

    :cond_17
    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_24

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_24

    const-string v0, "OPPO"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_6

    :cond_18
    const-string v0, "samsung"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_24

    goto/16 :goto_2

    :cond_19
    :goto_9
    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->LG:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    goto/16 :goto_13

    :cond_1a
    :goto_a
    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->AmigoOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_24

    const-string v1, "amigo([\\d.]+)[a-zA-Z]*"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_24

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-virtual {v1, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->a(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v7

    :goto_b
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v8, v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->a(I)V

    goto/16 :goto_13

    :cond_1b
    :goto_c
    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->EUI:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    invoke-static {v2}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_24

    const-string v1, "([\\d.]+)[^\\d]*"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_24

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-virtual {v1, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->a(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v7

    goto :goto_b

    :cond_1c
    :goto_d
    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->FuntouchOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_24

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_24

    invoke-virtual {v0, v10}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-virtual {v8, v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->a(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v7

    goto :goto_b

    :cond_1d
    :goto_e
    invoke-static {v9}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->ColorOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_24

    const-string v1, "ColorOS([\\d.]+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {v1, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->a(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v7

    goto/16 :goto_b

    :cond_1e
    :goto_f
    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->Flyme:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    invoke-static {v5}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_24

    const-string v1, "Flyme[^\\d]*([\\d.]+)[^\\d]*"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_24

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-virtual {v1, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->a(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v7

    goto/16 :goto_b

    :cond_1f
    :goto_10
    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->EMUI:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/utils/g;->d()Z

    move-result v0

    if-eqz v0, :cond_20

    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->HarmonyOS:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    goto/16 :goto_1

    :cond_20
    invoke-static {v4}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_24

    const-string v1, "EmotionUI_([\\d.]+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_24

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-virtual {v1, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->a(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v7

    goto/16 :goto_b

    :cond_21
    :goto_11
    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->JOYUI:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    const-string v0, "ro.product.rom.verision"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->a(Ljava/lang/String;)V

    const-string v0, "ro.build.id"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_13

    :cond_22
    :goto_12
    sget-object v8, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->MIUI:Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;

    invoke-static {v6}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_23

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_23

    const-string v1, "[Vv]\\d+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    if-eqz v1, :cond_23

    :try_start_6
    const-string v1, "[Vv]"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v11

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v8, v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils$ROM;->a(I)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    :cond_23
    :try_start_7
    const-string v0, "ro.build.version.incremental"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/utils/OSUtils;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_24

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_24

    invoke-virtual {v0, v10}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    if-eqz v1, :cond_24

    goto/16 :goto_0

    :catch_1
    :cond_24
    :goto_13
    return-object v8

    nop

    :sswitch_data_0
    .sparse-switch
        -0x4d572c41 -> :sswitch_8
        -0x4507bdaf -> :sswitch_7
        -0x3dde3fc2 -> :sswitch_6
        -0x3ddb2ab6 -> :sswitch_5
        -0x305b2227 -> :sswitch_4
        -0x26eaf4b4 -> :sswitch_3
        -0x16a946b1 -> :sswitch_2
        -0x3dcfbf5 -> :sswitch_1
        0xf7bfa9c -> :sswitch_0
    .end sparse-switch
.end method
