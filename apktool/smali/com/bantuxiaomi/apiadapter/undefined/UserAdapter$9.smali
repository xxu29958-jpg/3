.class final Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$9;
.super Ljava/lang/Object;
.source "UserAdapter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;->setGameRoleInfo(Landroid/app/Activity;Lcom/bantuxiaomi/entity/GameRoleInfo;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

.field private final synthetic b:Lcom/bantuxiaomi/entity/GameRoleInfo;

.field private final synthetic c:Z


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;Lcom/bantuxiaomi/entity/GameRoleInfo;Z)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$9;->a:Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter;

    iput-object p2, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$9;->b:Lcom/bantuxiaomi/entity/GameRoleInfo;

    iput-boolean p3, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$9;->c:Z

    .line 181
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .prologue
    .line 185
    invoke-static {}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->o()Lcom/bantuxiaomi/apiadapter/channel/check/g;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$9;->b:Lcom/bantuxiaomi/entity/GameRoleInfo;

    iget-boolean v2, p0, Lcom/bantuxiaomi/apiadapter/undefined/UserAdapter$9;->c:Z

    invoke-virtual {v0, v1, v2}, Lcom/bantuxiaomi/apiadapter/channel/check/g;->a(Lcom/bantuxiaomi/entity/GameRoleInfo;Z)V

    .line 186
    return-void
.end method
