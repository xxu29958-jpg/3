.class Lcom/bantuxiaomi/apiadapter/xiaomi/Utiles$1;
.super Ljava/lang/Object;
.source "Utiles.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/xiaomi/Utiles;->showLoginFaildeDialog(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 33
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;->getInstance()Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bantuxiaomi/apiadapter/xiaomi/SdkAdapter;->exitSuccessed()V

    return-void
.end method
