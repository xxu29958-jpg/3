.class public Lcom/xiaomi/gamecenter/reportsdk/Report;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/gamecenter/reportsdk/Report$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/xiaomi/gamecenter/reportsdk/Report;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public action:Ljava/lang/String;

.field public adsCv:Ljava/lang/String;

.field public adsId:Ljava/lang/String;

.field public adsType:Ljava/lang/String;

.field public cid:Ljava/lang/String;

.field public client:Ljava/lang/String;

.field public curPage:Ljava/lang/String;

.field public curPageId:Ljava/lang/String;

.field public curPagePkgName:Ljava/lang/String;

.field public from:Ljava/lang/String;

.field public fromId:Ljava/lang/String;

.field public fromLabel:Ljava/lang/String;

.field public gamecenterVersion:Ljava/lang/String;

.field public imei:Ljava/lang/String;

.field public level:Ljava/lang/String;

.field public mHasCallCreate:Z

.field public moduleId:Ljava/lang/String;

.field public origin:Ljava/lang/String;

.field public position:Ljava/lang/String;

.field public pp1:Ljava/lang/String;

.field public pp2:Ljava/lang/String;

.field public tm:Ljava/lang/String;

.field public trace:Ljava/lang/String;

.field public tt:Ljava/lang/String;

.field public type:Lcom/xiaomi/gamecenter/reportsdk/ReportType;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/xiaomi/gamecenter/reportsdk/Report$1;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/reportsdk/Report$1;-><init>()V

    sput-object v0, Lcom/xiaomi/gamecenter/reportsdk/Report;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->mHasCallCreate:Z

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->mHasCallCreate:Z

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->level:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->action:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {v0}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->fromInt(I)Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->type:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->origin:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->client:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->gamecenterVersion:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->pp1:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->pp2:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->imei:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->from:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->fromId:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->fromLabel:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPage:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPageId:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->position:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->adsId:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->tm:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->tt:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->cid:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->adsType:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->adsCv:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->moduleId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public apply(Lcom/xiaomi/gamecenter/reportsdk/ReportParams;)V
    .locals 1

    iget-object v0, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->action:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, "gamecenter"

    :cond_0
    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->action:Ljava/lang/String;

    iget-object v0, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->type:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-nez v0, :cond_1

    sget-object v0, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->STATISTICS:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    :cond_1
    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->type:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    iget-object v0, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->client:Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->client:Ljava/lang/String;

    iget-object v0, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->from:Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->from:Ljava/lang/String;

    iget-object v0, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->fromId:Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->fromId:Ljava/lang/String;

    iget-object v0, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->fromLabel:Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->fromLabel:Ljava/lang/String;

    iget-object v0, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->curPage:Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPage:Ljava/lang/String;

    iget-object v0, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->curPageId:Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPageId:Ljava/lang/String;

    iget-object v0, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->position:Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->position:Ljava/lang/String;

    iget-object v0, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->cid:Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->cid:Ljava/lang/String;

    iget-object v0, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->tt:Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->tt:Ljava/lang/String;

    iget-object v0, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->moduleId:Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->moduleId:Ljava/lang/String;

    iget-object v0, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->trace:Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->trace:Ljava/lang/String;

    iget-object v0, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->curPagePkgName:Ljava/lang/String;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPagePkgName:Ljava/lang/String;

    iget-object v0, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->originManual:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object p1, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportParams;->originManual:Ljava/lang/String;

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->origin:Ljava/lang/String;

    :cond_2
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->mHasCallCreate:Z

    return-void
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getAction()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->action:Ljava/lang/String;

    return-object v0
.end method

.method public getClient()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->client:Ljava/lang/String;

    return-object v0
.end method

.method public getParamsToJSON(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    const-string v0, "type"

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->action:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "gamecenter"

    iput-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->action:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    const-string v2, "ac"

    :try_start_1
    iget-object v3, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->action:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->adsType:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->adsType:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->type:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-nez v2, :cond_2

    sget-object v2, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->STATISTICS:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    iput-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->type:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    :cond_2
    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->type:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->adsId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v2, "UTF-8"

    if-nez v0, :cond_3

    const-string v0, "adId"

    :try_start_2
    iget-object v3, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->adsId:Ljava/lang/String;

    invoke-static {v3, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->adsCv:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v0, :cond_4

    const-string v0, "cv"

    :try_start_3
    iget-object v3, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->adsCv:Ljava/lang/String;

    invoke-static {v3, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->origin:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {p1}, Lcom/xiaomi/gamecenter/reportsdk/ReportOrigin;->getOrigin(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->origin:Ljava/lang/String;

    :cond_5
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->origin:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "other"

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->origin:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_6
    const-string p1, "origin"

    :try_start_4
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->origin:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->client:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez p1, :cond_7

    const-string p1, "client"

    :try_start_5
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->client:Ljava/lang/String;

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_7
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->from:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-nez p1, :cond_8

    const-string p1, "from"

    :try_start_6
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->from:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_8
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->fromId:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-nez p1, :cond_9

    const-string p1, "fromId"

    :try_start_7
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->fromId:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_9
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->fromLabel:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    if-nez p1, :cond_a

    const-string p1, "fromLabel"

    :try_start_8
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->fromLabel:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_a
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPage:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_d

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPage:Ljava/lang/String;

    const-string v0, "http"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_b

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPage:Ljava/lang/String;

    const-string v0, "https"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_c

    :cond_b
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPage:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/reportsdk/utils/Base64;->encode([B)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPage:Ljava/lang/String;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :cond_c
    const-string p1, "curPage"

    :try_start_9
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPage:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_d
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPageId:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    if-nez p1, :cond_e

    const-string p1, "curPageId"

    :try_start_a
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPageId:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_e
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->position:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    if-nez p1, :cond_f

    const-string p1, "position"

    :try_start_b
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->position:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_f
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->tt:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    if-nez p1, :cond_10

    const-string p1, "tt"

    :try_start_c
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->tt:Ljava/lang/String;

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_10
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->moduleId:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    if-nez p1, :cond_11

    const-string p1, "moduleId"

    :try_start_d
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->moduleId:Ljava/lang/String;

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_11
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->trace:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    if-nez p1, :cond_12

    const-string p1, "trace"

    :try_start_e
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->trace:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_12
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPagePkgName:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    if-nez p1, :cond_13

    const-string p1, "curPagePkgName"

    :try_start_f
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPagePkgName:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_13
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;->setBaseParamsToJSON(Lorg/json/JSONObject;)V

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->cid:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    if-nez p1, :cond_14

    const-string p1, "cid"

    :try_start_10
    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->cid:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_14
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;

    move-result-object p1

    iget-object p1, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;->uid:Ljava/lang/String;

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPageId:Ljava/lang/String;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->type:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v0, v2}, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportUtils;->getSecurityParameters(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_15

    array-length v0, p1
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    if-lez v0, :cond_15

    const-string v0, "pp1"

    const/4 v2, 0x0

    :try_start_11
    aget-object v2, p1, v2

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_0

    const-string v0, "pp2"

    const/4 v2, 0x1

    :try_start_12
    aget-object p1, p1, v2

    invoke-virtual {v1, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    :cond_15
    const-string p1, "tm"

    :try_start_13
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getParamsToString(Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    const-string v0, "&"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    :try_start_0
    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->action:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "gamecenter"

    iput-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->action:Ljava/lang/String;

    :cond_0
    const-string v2, "ac="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->action:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->adsType:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, "type="

    if-nez v2, :cond_1

    :try_start_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->adsType:Ljava/lang/String;

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->type:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    if-nez v2, :cond_2

    sget-object v2, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->STATISTICS:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    iput-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->type:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    :cond_2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->type:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v2}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :goto_1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->adsId:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v3, "UTF-8"

    if-nez v2, :cond_3

    :try_start_2
    const-string v2, "adId"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->adsId:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->adsCv:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "cv="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->adsCv:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    iget-object v2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->origin:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-static {p1}, Lcom/xiaomi/gamecenter/reportsdk/ReportOrigin;->getOrigin(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->origin:Ljava/lang/String;

    :cond_5
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->origin:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "other"

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->origin:Ljava/lang/String;

    :cond_6
    const-string p1, "origin="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->origin:Ljava/lang/String;

    invoke-static {p1, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->client:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_7

    const-string p1, "client="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->client:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->from:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_8

    const-string p1, "from="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->from:Ljava/lang/String;

    invoke-static {p1, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_8
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->fromId:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_9

    const-string p1, "fromId="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->fromId:Ljava/lang/String;

    invoke-static {p1, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_9
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->fromLabel:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_a

    const-string p1, "fromLabel="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->fromLabel:Ljava/lang/String;

    invoke-static {p1, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_a
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPage:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_d

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPage:Ljava/lang/String;

    const-string v2, "http"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_b

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPage:Ljava/lang/String;

    const-string v2, "https"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_c

    :cond_b
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPage:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/reportsdk/utils/Base64;->encode([B)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPage:Ljava/lang/String;

    :cond_c
    const-string p1, "curPage="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPage:Ljava/lang/String;

    invoke-static {p1, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_d
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPageId:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_e

    const-string p1, "curPageId="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPageId:Ljava/lang/String;

    invoke-static {p1, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_e
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->position:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_f

    const-string p1, "position="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->position:Ljava/lang/String;

    invoke-static {p1, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_f
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->tt:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_10

    const-string p1, "tt="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->tt:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_10
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->moduleId:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_11

    const-string p1, "moduleId="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->moduleId:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_11
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->trace:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_12

    const-string p1, "trace="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->trace:Ljava/lang/String;

    invoke-static {p1, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_12
    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPagePkgName:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_13

    const-string p1, "curPagePkgName="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPagePkgName:Ljava/lang/String;

    invoke-static {p1, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_13
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;->getBaseParamsString(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->cid:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_14

    const-string p1, "cid="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->cid:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_14
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;

    move-result-object p1

    iget-object p1, p1, Lcom/xiaomi/gamecenter/reportsdk/ReportBaseParams;->uid:Ljava/lang/String;

    iget-object v3, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPageId:Ljava/lang/String;

    iget-object v4, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->type:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {v4}, Lcom/xiaomi/gamecenter/reportsdk/ReportType;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v3, v4}, Lcom/xiaomi/gamecenter/reportsdk/utils/ReportUtils;->getSecurityParameters(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_15

    array-length v3, p1

    if-lez v3, :cond_15

    const-string v3, "pp1="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, p1, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "pp2="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    aget-object p1, p1, v2

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_15
    const-string p1, "tm="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getType()Lcom/xiaomi/gamecenter/reportsdk/ReportType;
    .locals 1

    iget-object v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->type:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    return-object v0
.end method

.method public save()V
    .locals 1

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->saveReport(Lcom/xiaomi/gamecenter/reportsdk/Report;)V

    return-void
.end method

.method public send()V
    .locals 2

    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->isDebugging:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->mHasCallCreate:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "have not call create method"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    invoke-static {}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->getInstance()Lcom/xiaomi/gamecenter/reportsdk/ReportManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/xiaomi/gamecenter/reportsdk/ReportManager;->sendReport(Lcom/xiaomi/gamecenter/reportsdk/Report;)V

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->level:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->action:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->type:Lcom/xiaomi/gamecenter/reportsdk/ReportType;

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->origin:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->client:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->gamecenterVersion:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->pp1:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->pp2:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->imei:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->from:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->fromId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->fromLabel:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPage:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->curPageId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->position:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->adsId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->tm:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->tt:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->cid:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->adsType:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->adsCv:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/xiaomi/gamecenter/reportsdk/Report;->moduleId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
