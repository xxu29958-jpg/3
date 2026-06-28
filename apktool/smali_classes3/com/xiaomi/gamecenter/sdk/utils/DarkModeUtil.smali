.class public Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil$DarkModeSingleViewSetting;
    }
.end annotation


# static fields
.field private static volatile a:Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;

.field private static b:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil$DarkModeSingleViewSetting;",
            ">;"
        }
    .end annotation
.end field

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(D)D
    .locals 9

    new-instance v0, Ljava/lang/Double;

    invoke-direct {v0, p1, p2}, Ljava/lang/Double;-><init>(D)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    sget-object v4, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v7, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v3

    sget-object v8, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const/16 v6, 0x6ec

    move-object v3, p0

    invoke-static/range {v2 .. v8}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object p1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p1

    return-wide p1

    :cond_0
    const-wide v0, 0x4068600000000000L    # 195.0

    add-double/2addr p1, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {p1, p2, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p1

    const-wide v2, 0x40fe87a000000000L    # 125050.0

    sub-double/2addr v2, p1

    const-wide/high16 p1, 0x3fe0000000000000L    # 0.5

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p1

    sub-double/2addr p1, v0

    return-wide p1
.end method

.method private a(IZ)I
    .locals 13

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    new-instance v1, Ljava/lang/Byte;

    invoke-direct {v1, p2}, Ljava/lang/Byte;-><init>(B)V

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object v0, v3, v10

    const/4 v0, 0x1

    aput-object v1, v3, v0

    sget-object v5, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v8, v2, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v8, v10

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v8, v0

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    const/16 v7, 0x6eb

    move-object v4, p0

    invoke-static/range {v3 .. v9}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v3, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v3, :cond_0

    iget-object p1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_0
    int-to-long v5, p1

    invoke-direct {p0, v5, v6}, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->a(J)I

    move-result p1

    invoke-direct {p0, v5, v6}, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->b(J)I

    move-result v1

    invoke-direct {p0, v5, v6}, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->c(J)I

    move-result v3

    invoke-direct {p0, v5, v6}, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->d(J)I

    move-result v5

    int-to-double v6, v1

    int-to-double v8, v3

    int-to-double v11, v5

    const/4 v1, 0x3

    new-array v1, v1, [D

    aput-wide v6, v1, v10

    aput-wide v8, v1, v0

    aput-wide v11, v1, v2

    invoke-direct {p0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->d([D)[D

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->b([D)[D

    move-result-object v1

    aget-wide v5, v1, v10

    invoke-direct {p0, v5, v6}, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->a(D)D

    move-result-wide v5

    if-eqz p2, :cond_1

    aget-wide v7, v1, v10

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    aput-wide v5, v1, v10

    goto :goto_0

    :cond_1
    aget-wide v7, v1, v10

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    aput-wide v5, v1, v10

    :goto_0
    invoke-direct {p0, v1}, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->a([D)[D

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->c([D)[I

    move-result-object p2

    aget v1, p2, v10

    aget v0, p2, v0

    aget p2, p2, v2

    invoke-static {p1, v1, v0, p2}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    return p1
.end method

.method private a(J)I
    .locals 2

    const-wide/32 v0, -0x1000000

    and-long/2addr p1, v0

    const/16 v0, 0x18

    ushr-long/2addr p1, v0

    long-to-int p1, p1

    return p1
.end method

.method private static a(I)J
    .locals 4

    int-to-long v0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method public static a()Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x6e3

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;

    return-object v0

    :cond_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->a:Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;

    if-nez v0, :cond_2

    const-class v1, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->a:Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;

    if-nez v0, :cond_1

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->a:Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;

    :cond_1
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_2
    :goto_0
    sget-object v0, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->a:Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;

    return-object v0
.end method

.method private a(Landroid/view/View;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Landroid/view/View;

    aput-object v2, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x6e6

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v1, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    goto/16 :goto_3

    :cond_0
    sget v1, Lcom/xiaomi/gamecenter/sdk/oauth/jar/R$string;->darkModeSetting:I

    invoke-virtual {p1, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v3, v1, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil$DarkModeSingleViewSetting;

    if-eqz v3, :cond_1

    check-cast v1, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil$DarkModeSingleViewSetting;

    invoke-static {v1, p1}, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil$DarkModeSingleViewSetting;->a(Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil$DarkModeSingleViewSetting;Landroid/view/View;)V

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_9

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil$DarkModeSingleViewSetting;->a(Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil$DarkModeSingleViewSetting;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_2

    :cond_1
    instance-of v1, p1, Landroid/widget/ImageView;

    if-eqz v1, :cond_2

    goto/16 :goto_3

    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    instance-of v1, v1, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v1

    invoke-direct {p0, v1, v8}, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->a(IZ)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    instance-of v1, v1, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v1, :cond_7

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    if-lt v1, v3, :cond_7

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-static {v1}, Lcom/xiaomi/onetrack/util/d$$ExternalSyntheticApiModelOutline0;->m(Landroid/graphics/drawable/GradientDrawable;)Landroid/content/res/ColorStateList;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v3

    invoke-direct {p0, v3, v8}, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->a(IZ)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :cond_4
    invoke-static {v1}, Lcom/xiaomi/onetrack/util/d$$ExternalSyntheticApiModelOutline0;->m(Landroid/graphics/drawable/GradientDrawable;)[I

    move-result-object v3

    if-eqz v3, :cond_6

    move v4, v8

    :goto_0
    array-length v5, v3

    if-ge v4, v5, :cond_5

    aget v5, v3, v4

    invoke-direct {p0, v5, v8}, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->a(IZ)I

    move-result v5

    aput v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_5
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    :cond_6
    invoke-virtual {p1, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_7
    :goto_1
    instance-of v1, p1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_8

    :goto_2
    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v8, v1, :cond_9

    invoke-virtual {v0, v8}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->a(Landroid/view/View;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_8
    instance-of v1, p1, Landroid/widget/TextView;

    if-eqz v1, :cond_9

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    invoke-direct {p0, v1, v0}, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->a(IZ)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_9
    :goto_3
    return-void
.end method

.method public static a(Landroid/content/Context;)Z
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p0, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, Landroid/content/Context;

    aput-object v2, v6, v8

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x6ed

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object p0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 v1, 0x20

    if-ne p0, v1, :cond_1

    return v0

    :cond_1
    return v8
.end method

.method private a([D)[D
    .locals 23

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, [D

    aput-object v2, v6, v8

    const-class v7, [D

    const/4 v4, 0x0

    const/16 v5, 0x6e7

    move-object/from16 v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, [D

    return-object v0

    :cond_0
    const/4 v1, 0x3

    new-array v1, v1, [D

    aget-wide v2, p1, v8

    aget-wide v4, p1, v0

    const/4 v6, 0x2

    aget-wide v9, p1, v6

    const-wide/high16 v11, 0x4030000000000000L    # 16.0

    add-double/2addr v11, v2

    const-wide/high16 v13, 0x405d000000000000L    # 116.0

    div-double/2addr v11, v13

    const-wide v13, 0x407f400000000000L    # 500.0

    div-double/2addr v4, v13

    add-double/2addr v4, v11

    const-wide/high16 v13, 0x4069000000000000L    # 200.0

    div-double/2addr v9, v13

    sub-double v9, v11, v9

    const-wide v13, 0x3fca7bb2fec56d5dL    # 0.2069

    cmpl-double v7, v4, v13

    move v15, v0

    move-object/from16 v16, v1

    const-wide/high16 v0, 0x4008000000000000L    # 3.0

    const-wide v17, 0x3fc06f694467381dL    # 0.1284

    const-wide v19, 0x3fc1a6b50b0f27bbL    # 0.1379

    const-wide v21, 0x4057c28f5c28f5c3L    # 95.04

    if-lez v7, :cond_1

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    mul-double v4, v4, v21

    aput-wide v4, v16, v8

    goto :goto_0

    :cond_1
    sub-double v4, v4, v19

    mul-double v4, v4, v21

    mul-double v4, v4, v17

    aput-wide v4, v16, v8

    :goto_0
    cmpl-double v4, v11, v13

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    if-gtz v4, :cond_3

    const-wide/high16 v4, 0x4020000000000000L    # 8.0

    cmpl-double v2, v2, v4

    if-lez v2, :cond_2

    goto :goto_1

    :cond_2
    sub-double v11, v11, v19

    mul-double/2addr v11, v7

    mul-double v11, v11, v17

    aput-wide v11, v16, v15

    goto :goto_2

    :cond_3
    :goto_1
    invoke-static {v11, v12, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    mul-double/2addr v7, v2

    aput-wide v7, v16, v15

    :goto_2
    cmpl-double v2, v9, v13

    const-wide v3, 0x405b38f5c28f5c29L    # 108.89

    if-lez v2, :cond_4

    invoke-static {v9, v10, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    mul-double/2addr v0, v3

    aput-wide v0, v16, v6

    return-object v16

    :cond_4
    sub-double v9, v9, v19

    mul-double/2addr v9, v3

    mul-double v9, v9, v17

    aput-wide v9, v16, v6

    return-object v16
.end method

.method private b(J)I
    .locals 2

    const-wide/32 v0, 0xff0000

    and-long/2addr p1, v0

    const/16 v0, 0x10

    shr-long/2addr p1, v0

    long-to-int p1, p1

    return p1
.end method

.method private b([D)[D
    .locals 20

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, [D

    aput-object v2, v6, v8

    const-class v7, [D

    const/4 v4, 0x0

    const/16 v5, 0x6e8

    move-object/from16 v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, [D

    return-object v0

    :cond_0
    aget-wide v1, p1, v8

    aget-wide v3, p1, v0

    const/4 v5, 0x2

    aget-wide v6, p1, v5

    const-wide v9, 0x4057c28f5c28f5c3L    # 95.04

    div-double/2addr v1, v9

    const-wide/high16 v9, 0x4059000000000000L    # 100.0

    div-double/2addr v3, v9

    const-wide v11, 0x405b38f5c28f5c29L    # 108.89

    div-double/2addr v6, v11

    const-wide v11, 0x3f82231832fcac8eL    # 0.008856

    cmpl-double v13, v1, v11

    const-wide v14, 0x3fd55553ef6b5d46L    # 0.333333

    const-wide v16, 0x3fc1a7b9170d62bfL    # 0.137931

    const-wide v18, 0x401f25e353f7ced9L    # 7.787

    if-lez v13, :cond_1

    invoke-static {v1, v2, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    goto :goto_0

    :cond_1
    mul-double v1, v1, v18

    add-double v1, v1, v16

    :goto_0
    cmpl-double v13, v3, v11

    if-lez v13, :cond_2

    invoke-static {v3, v4, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    goto :goto_1

    :cond_2
    mul-double v3, v3, v18

    add-double v3, v3, v16

    :goto_1
    cmpl-double v11, v6, v11

    if-lez v11, :cond_3

    invoke-static {v6, v7, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    goto :goto_2

    :cond_3
    mul-double v6, v6, v18

    add-double v6, v6, v16

    :goto_2
    const-wide/high16 v11, 0x405d000000000000L    # 116.0

    mul-double/2addr v11, v3

    const-wide/high16 v13, 0x4030000000000000L    # 16.0

    sub-double/2addr v11, v13

    const-wide/16 v13, 0x0

    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->max(DD)D

    move-result-wide v11

    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    const-wide v11, 0x407f400000000000L    # 500.0

    sub-double/2addr v1, v3

    mul-double/2addr v1, v11

    const-wide/high16 v11, -0x3fa0000000000000L    # -128.0

    invoke-static {v1, v2, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    const-wide v13, 0x405fc00000000000L    # 127.0

    invoke-static {v1, v2, v13, v14}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    const-wide/high16 v15, 0x4069000000000000L    # 200.0

    sub-double/2addr v3, v6

    mul-double/2addr v3, v15

    invoke-static {v3, v4, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    invoke-static {v3, v4, v13, v14}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    const/4 v6, 0x3

    new-array v6, v6, [D

    aput-wide v9, v6, v8

    aput-wide v1, v6, v0

    aput-wide v3, v6, v5

    return-object v6
.end method

.method private c(J)I
    .locals 2

    const-wide/32 v0, 0xff00

    and-long/2addr p1, v0

    const/16 v0, 0x8

    shr-long/2addr p1, v0

    long-to-int p1, p1

    return p1
.end method

.method private c([D)[I
    .locals 17

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, [D

    aput-object v2, v6, v8

    const-class v7, [I

    const/4 v4, 0x0

    const/16 v5, 0x6e9

    move-object/from16 v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, [I

    return-object v0

    :cond_0
    aget-wide v1, p1, v8

    aget-wide v3, p1, v0

    const/4 v0, 0x2

    aget-wide v5, p1, v0

    const-wide v7, 0x3fa09784ec636b09L    # 0.032406

    mul-double/2addr v7, v1

    const-wide v9, 0x3f8f7ad4b2745bf2L    # 0.015371

    mul-double/2addr v9, v3

    sub-double/2addr v7, v9

    const-wide v9, 0x3f746fdeb52c9d17L    # 0.0049895

    mul-double/2addr v9, v5

    sub-double/2addr v7, v9

    const-wide v9, -0x407c281f02fa8643L    # -0.0096891

    mul-double/2addr v9, v1

    const-wide v11, 0x3f933508f648c719L    # 0.018757

    mul-double/2addr v11, v3

    add-double/2addr v9, v11

    const-wide v11, 0x3f3b780097aa811dL    # 4.1914E-4

    mul-double/2addr v11, v5

    add-double/2addr v9, v11

    const-wide v11, 0x3f42412030ccfc73L    # 5.5708E-4

    mul-double/2addr v1, v11

    const-wide v11, 0x3f60b66658fa6d19L    # 0.0020401

    mul-double/2addr v3, v11

    sub-double/2addr v1, v3

    const-wide v3, 0x3f85a5b9628cbd12L    # 0.01057

    mul-double/2addr v5, v3

    add-double/2addr v1, v5

    const-wide v3, 0x3f69a415f45e0b4eL    # 0.00313

    cmpg-double v0, v7, v3

    const-wide v5, 0x4029d70a3d70a3d7L    # 12.92

    const-wide v11, 0x3fac28f5c28f5c29L    # 0.055

    const-wide v13, 0x3ff0e147ae147ae1L    # 1.055

    const-wide v15, 0x4003333333333333L    # 2.4

    if-gtz v0, :cond_1

    mul-double/2addr v7, v5

    goto :goto_0

    :cond_1
    invoke-static {v7, v8}, Ljava/lang/Math;->log(D)D

    move-result-wide v7

    div-double/2addr v7, v15

    invoke-static {v7, v8}, Ljava/lang/Math;->exp(D)D

    move-result-wide v7

    mul-double/2addr v7, v13

    sub-double/2addr v7, v11

    :goto_0
    cmpg-double v0, v9, v3

    if-gtz v0, :cond_2

    mul-double/2addr v9, v5

    goto :goto_1

    :cond_2
    invoke-static {v9, v10}, Ljava/lang/Math;->log(D)D

    move-result-wide v9

    div-double/2addr v9, v15

    invoke-static {v9, v10}, Ljava/lang/Math;->exp(D)D

    move-result-wide v9

    mul-double/2addr v9, v13

    sub-double/2addr v9, v11

    :goto_1
    cmpg-double v0, v1, v3

    if-gtz v0, :cond_3

    mul-double/2addr v1, v5

    goto :goto_2

    :cond_3
    invoke-static {v1, v2}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    div-double/2addr v0, v15

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    mul-double/2addr v0, v13

    sub-double v1, v0, v11

    :goto_2
    const-wide v3, 0x406fe00000000000L    # 255.0

    mul-double/2addr v7, v3

    mul-double/2addr v9, v3

    mul-double/2addr v1, v3

    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    invoke-static {v3, v4, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v7

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    add-double/2addr v5, v9

    const-wide/16 v11, 0x0

    invoke-static {v5, v6, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    double-to-int v2, v5

    add-double/2addr v7, v9

    invoke-static {v7, v8, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    double-to-int v5, v5

    add-double/2addr v0, v9

    invoke-static {v0, v1, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    double-to-int v0, v0

    filled-new-array {v2, v5, v0}, [I

    move-result-object v0

    return-object v0
.end method

.method private d(J)I
    .locals 2

    const-wide/16 v0, 0xff

    and-long/2addr p1, v0

    long-to-int p1, p1

    return p1
.end method

.method private d([D)[D
    .locals 20

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v2, [D

    aput-object v2, v6, v8

    const-class v7, [D

    const/4 v4, 0x0

    const/16 v5, 0x6ea

    move-object/from16 v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v1

    iget-boolean v2, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v2, :cond_0

    iget-object v0, v1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, [D

    return-object v0

    :cond_0
    aget-wide v1, p1, v8

    const-wide v3, 0x406fe00000000000L    # 255.0

    div-double/2addr v1, v3

    aget-wide v5, p1, v0

    div-double/2addr v5, v3

    const/4 v7, 0x2

    aget-wide v9, p1, v7

    div-double/2addr v9, v3

    const-wide v3, 0x3fa4b5dcc63f1412L    # 0.04045

    cmpg-double v11, v1, v3

    const-wide v12, 0x4029d70a3d70a3d7L    # 12.92

    const-wide v14, 0x4003333333333333L    # 2.4

    const-wide v16, 0x3ff0e147ae147ae1L    # 1.055

    const-wide v18, 0x3fac28f5c28f5c29L    # 0.055

    if-gtz v11, :cond_1

    div-double/2addr v1, v12

    goto :goto_0

    :cond_1
    add-double v1, v1, v18

    div-double v1, v1, v16

    invoke-static {v1, v2, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    :goto_0
    cmpg-double v11, v5, v3

    if-gtz v11, :cond_2

    div-double/2addr v5, v12

    goto :goto_1

    :cond_2
    add-double v5, v5, v18

    div-double v5, v5, v16

    invoke-static {v5, v6, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    :goto_1
    cmpg-double v3, v9, v3

    if-gtz v3, :cond_3

    div-double/2addr v9, v12

    goto :goto_2

    :cond_3
    add-double v9, v9, v18

    div-double v9, v9, v16

    invoke-static {v9, v10, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v9

    :goto_2
    const-wide v3, 0x40449eb851eb851fL    # 41.24

    mul-double/2addr v3, v1

    const-wide v11, 0x4041e147ae147ae1L    # 35.76

    mul-double/2addr v11, v5

    add-double/2addr v3, v11

    const-wide v11, 0x40320ccccccccccdL    # 18.05

    mul-double/2addr v11, v9

    add-double/2addr v3, v11

    const-wide v11, 0x4035428f5c28f5c3L    # 21.26

    mul-double/2addr v11, v1

    const-wide v13, 0x4051e147ae147ae1L    # 71.52

    mul-double/2addr v13, v5

    add-double/2addr v11, v13

    const-wide v13, 0x401ccccccccccccdL    # 7.2

    mul-double/2addr v13, v9

    add-double/2addr v11, v13

    const-wide v13, 0x3ffee147ae147ae1L    # 1.93

    mul-double/2addr v1, v13

    const-wide v13, 0x4027d70a3d70a3d7L    # 11.92

    mul-double/2addr v5, v13

    add-double/2addr v1, v5

    const-wide v5, 0x4057c33333333333L    # 95.05

    mul-double/2addr v9, v5

    add-double/2addr v1, v9

    const/4 v5, 0x3

    new-array v5, v5, [D

    aput-wide v3, v5, v8

    aput-wide v11, v5, v0

    aput-wide v1, v5, v7

    return-object v5
.end method


# virtual methods
.method public a(Landroid/content/Context;Landroid/view/View;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    move v4, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    const-class v0, Landroid/view/View;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x6e4

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 v0, 0x20

    if-eq p1, v0, :cond_1

    :goto_0
    return-void

    :cond_1
    sget-object p1, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->b:Landroid/util/ArrayMap;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/util/ArrayMap;->clear()V

    const/4 p1, 0x0

    sput-object p1, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->b:Landroid/util/ArrayMap;

    :cond_2
    invoke-direct {p0, p2}, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->a(Landroid/view/View;)V

    return-void
.end method

.method public a(Landroid/content/Context;Landroid/view/View;Landroid/util/ArrayMap;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/view/View;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil$DarkModeSingleViewSetting;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const/4 v4, 0x2

    aput-object p3, v1, v4

    move v5, v3

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v2

    const-class v0, Landroid/view/View;

    aput-object v0, v6, v5

    const-class v0, Landroid/util/ArrayMap;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x6e5

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 v0, 0x20

    if-eq p1, v0, :cond_1

    :goto_0
    return-void

    :cond_1
    sget-object p1, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->b:Landroid/util/ArrayMap;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/util/ArrayMap;->clear()V

    const/4 p1, 0x0

    sput-object p1, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->b:Landroid/util/ArrayMap;

    :cond_2
    sput-object p3, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->b:Landroid/util/ArrayMap;

    invoke-direct {p0, p2}, Lcom/xiaomi/gamecenter/sdk/utils/DarkModeUtil;->a(Landroid/view/View;)V

    return-void
.end method
