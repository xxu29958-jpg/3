.class public Lcom/xiaomi/gamecenter/sdk/milink/ReqReportOrder;
.super Lcom/xiaomi/gamecenter/sdk/protocol/ReqBase;


# static fields
.field private static final a:Ljava/lang/String;

.field public static changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/xiaomi/gamecenter/sdk/log/Logger;->DEF_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".ReqReportOrder"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/xiaomi/gamecenter/sdk/milink/ReqReportOrder;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/xiaomi/gamecenter/sdk/protocol/ReqBase;-><init>()V

    return-void
.end method

.method private static a()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/milink/ReqReportOrder;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x3d7

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v1, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/log/DebugUtils;->b()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "http://127.0.0.1"

    return-object v0

    :cond_1
    const-string v0, "http://127.0.0.1"

    return-object v0
.end method

.method public static a(Landroid/content/Context;Lcom/xiaomi/gamecenter/sdk/entry/MiReportOrder;Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;)V
    .locals 9

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p0, v1, v8

    const/4 p0, 0x1

    aput-object p1, v1, p0

    const/4 v2, 0x2

    aput-object p2, v1, v2

    sget-object v3, Lcom/xiaomi/gamecenter/sdk/milink/ReqReportOrder;->changeQuickRedirect:Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;

    new-array v6, v0, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v6, v8

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/MiReportOrder;

    aput-object v0, v6, p0

    const-class v0, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;

    aput-object v0, v6, v2

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x3d6

    invoke-static/range {v1 .. v7}, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxy;->proxy([Ljava/lang/Object;Ljava/lang/Object;Lcom/xiaomi/gamecenter/sdk/robust/ChangeQuickRedirect;ZI[Ljava/lang/Class;Ljava/lang/Class;)Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaomi/gamecenter/sdk/robust/PatchProxyResult;->isSupported:Z

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cpOrderId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/gamecenter/sdk/milink/ReqReportOrder;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "?"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiReportOrder;->getCpOrderId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_1

    const-string v2, "&devAppId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/xiaomi/gamecenter/sdk/entry/MiAppInfo;->getAppId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const-string p2, "&isDelivery="

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiReportOrder;->isDelivery()Z

    move-result p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiReportOrder;->getErrMsg()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_2

    const-string p2, "&errMsg="

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/entry/MiReportOrder;->getErrMsg()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    :try_start_0
    const-string p1, "38464B6C45486561724D415964687A61"

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/AESEncryption;->a(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Lcom/xiaomi/gamecenter/sdk/utils/AESEncryption;->a(Ljava/lang/String;[B)[B

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/hy/dj/utils/URLBase64;->a([B)Ljava/lang/String;

    move-result-object p1

    const-string p2, "p="

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "UTF-8"

    invoke-static {p1, p2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lcom/xiaomi/gamecenter/sdk/milink/ReqReportOrder;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Menu Info request="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;->GET:Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v1, p0}, Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;->a(Ljava/lang/String;Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest$RequestMethod;[BLjava/lang/String;Z)Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;

    move-result-object p0

    new-instance p1, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;

    invoke-direct {p1}, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;-><init>()V

    invoke-virtual {p1, p0, v8}, Lcom/xiaomi/gamecenter/sdk/request/MiHttpUtils;->a(Lcom/xiaomi/gamecenter/sdk/request/QHttpRequest;Z)Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;->f()I

    move-result p1

    const/16 v0, 0xc8

    if-ne p1, v0, :cond_3

    const/16 p1, 0x2711

    goto :goto_0

    :cond_3
    const/16 p1, 0x2712

    :goto_0
    new-instance v0, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    invoke-direct {v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;-><init>()V

    invoke-virtual {v0, p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->num(I)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    const-string v0, "EVENT_PAY"

    invoke-virtual {p1, v0}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->eventType(Ljava/lang/String;)Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean$Builder;->build()Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaomi/gamecenter/sdk/statistics/DataCollectFactory;->trackNum(Lcom/xiaomi/gamecenter/sdk/statistics/OneTrackNumBean;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "qHttpResponse code = "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/gamecenter/sdk/request/QHttpResponse;->f()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/xiaomi/gamecenter/sdk/log/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_1
    return-void
.end method
