.class public synthetic Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$2;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation


# static fields
.field static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->values()[Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$2;->a:[I

    :try_start_0
    sget-object v1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_10_MIN_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$2;->a:[I

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_20_MIN_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$2;->a:[I

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_10_MIN_TO_10_PM:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$2;->a:[I

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_20_MIN_TO_10_PM:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$2;->a:[I

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_APP_BACKGROUND:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$2;->a:[I

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_APP_FOREGROUND:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    :try_start_6
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$2;->a:[I

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_5_MIN_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    :try_start_7
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$2;->a:[I

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_NO_TIME_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$2;->a:[I

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_5_MIN_TO_10_PM:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    :try_start_9
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$2;->a:[I

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_CAN_NOT_PLAY:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    :catch_9
    :try_start_a
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/anti/AppAntiStateChangeListener$2;->a:[I

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->STATE_VISITOR_NO_TIME_LEFT:Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;

    invoke-virtual {v1}, Lcom/xiaomi/gamecenter/sdk/anti/MiAntiState;->ordinal()I

    move-result v1

    const/16 v2, 0xb

    aput v2, v0, v1
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    :catch_a
    return-void
.end method
