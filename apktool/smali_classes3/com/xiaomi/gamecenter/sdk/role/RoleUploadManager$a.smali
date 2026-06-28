.class public Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;-><init>(Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager$1;)V

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager$a;->a:Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;
    .locals 1

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager$a;->a:Lcom/xiaomi/gamecenter/sdk/role/RoleUploadManager;

    return-object v0
.end method
