.class public Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$13;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# static fields
.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# instance fields
.field final synthetic a:Landroid/app/Dialog;

.field final synthetic b:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$a;

.field final synthetic c:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;


# direct methods
.method constructor <init>(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;Landroid/app/Dialog;Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$a;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$13;->c:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    iput-object p2, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$13;->a:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$13;->b:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v1, v8

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$13;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class p1, Landroid/view/View;

    aput-object p1, v6, v8

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/16 v5, 0x5b7

    move-object v2, p0

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz p1, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$13;->a:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$13;->c:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->e(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;)Landroid/content/Context;

    move-result-object v1

    const-string v3, "sensor"

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/SensorManager;

    invoke-static {p1, v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->a(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;Landroid/hardware/SensorManager;)Landroid/hardware/SensorManager;

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$13;->c:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->y(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;)Landroid/hardware/SensorManager;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$13;->c:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->y(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;)Landroid/hardware/SensorManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getSensorList(I)Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_1

    const-string p1, "sensors is null"

    :goto_0
    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->e(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$13;->c:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    invoke-static {v1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->y(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;)Landroid/hardware/SensorManager;

    move-result-object v1

    iget-object v3, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$13;->c:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    invoke-static {v3}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->z(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;)Landroid/hardware/SensorEventListener;

    move-result-object v3

    invoke-interface {p1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/Sensor;

    const/4 v4, 0x2

    invoke-virtual {v1, v3, p1, v4}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "mSensorManager.registerListener "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    const-string p1, "sensors list is empty"

    goto :goto_0

    :cond_3
    :goto_1
    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$13;->c:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;->e(Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager;)Landroid/content/Context;

    move-result-object p1

    const-string v1, "sensor_key"

    invoke-virtual {p1, v1, v8}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "sensorOK"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p1, v2, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$13;->b:Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$a;

    if-eqz p1, :cond_4

    invoke-interface {p1}, Lcom/xiaomi/gamecenter/sdk/ui/mifloat/floatwindow/MiFloatManager$a;->a()V

    :cond_4
    :goto_2
    return-void
.end method
