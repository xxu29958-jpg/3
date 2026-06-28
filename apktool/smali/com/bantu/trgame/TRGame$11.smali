.class Lcom/bantu/trgame/TRGame$11;
.super Ljava/lang/Object;
.source "TRGame.java"

# interfaces
.implements Lcom/xinyue/sdk/quick/XinyueUserCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bantu/trgame/TRGame;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bantu/trgame/TRGame;


# direct methods
.method constructor <init>(Lcom/bantu/trgame/TRGame;)V
    .locals 0

    .line 1065
    iput-object p1, p0, Lcom/bantu/trgame/TRGame$11;->this$0:Lcom/bantu/trgame/TRGame;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ExitCallback(ILjava/lang/String;)V
    .locals 2

    .line 1177
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v0, "name"

    const-string v1, "userCenterExit"

    .line 1179
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "jsonStr"

    .line 1180
    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1185
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1186
    iget-object p2, p0, Lcom/bantu/trgame/TRGame$11;->this$0:Lcom/bantu/trgame/TRGame;

    new-instance v0, Lcom/bantu/trgame/TRGame$11$7;

    invoke-direct {v0, p0, p1}, Lcom/bantu/trgame/TRGame$11$7;-><init>(Lcom/bantu/trgame/TRGame$11;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/bantu/trgame/TRGame;->runOnGLThread(Ljava/lang/Runnable;)V

    return-void

    :catch_0
    move-exception p1

    .line 1182
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 1183
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public GameTimeOut(ILjava/lang/String;)V
    .locals 2

    .line 1156
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v0, "name"

    const-string v1, "userCenterGameTimeOut"

    .line 1158
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "jsonStr"

    .line 1159
    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1164
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1165
    iget-object p2, p0, Lcom/bantu/trgame/TRGame$11;->this$0:Lcom/bantu/trgame/TRGame;

    new-instance v0, Lcom/bantu/trgame/TRGame$11$6;

    invoke-direct {v0, p0, p1}, Lcom/bantu/trgame/TRGame$11$6;-><init>(Lcom/bantu/trgame/TRGame$11;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/bantu/trgame/TRGame;->runOnGLThread(Ljava/lang/Runnable;)V

    return-void

    :catch_0
    move-exception p1

    .line 1161
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 1162
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public InitCallback(ILjava/lang/String;)V
    .locals 6

    .line 1069
    sget-object v0, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/bantu/trgame/TRGame;->isQuickSDKInitResponse:Z

    if-nez p1, :cond_0

    .line 1072
    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    const/4 p1, 0x0

    sput p1, Lcom/bantu/trgame/TRGame;->SDKInitNum:I

    .line 1073
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v0, "name"

    const-string v1, "userCenterInitSuccess"

    .line 1075
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "jsonStr"

    .line 1076
    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1081
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1082
    iget-object p2, p0, Lcom/bantu/trgame/TRGame$11;->this$0:Lcom/bantu/trgame/TRGame;

    new-instance v0, Lcom/bantu/trgame/TRGame$11$1;

    invoke-direct {v0, p0, p1}, Lcom/bantu/trgame/TRGame$11$1;-><init>(Lcom/bantu/trgame/TRGame$11;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/bantu/trgame/TRGame;->runOnGLThread(Ljava/lang/Runnable;)V

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1078
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 1079
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 1091
    :cond_0
    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sget p1, Lcom/bantu/trgame/TRGame;->SDKInitNum:I

    add-int/2addr p1, v1

    sput p1, Lcom/bantu/trgame/TRGame;->SDKInitNum:I

    .line 1092
    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sget p1, Lcom/bantu/trgame/TRGame;->SDKInitNum:I

    sget-object p2, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sget p2, Lcom/bantu/trgame/TRGame;->tryRepeatNum:I

    if-gt p1, p2, :cond_1

    .line 1093
    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sget-object v0, Lcom/bantu/trgame/TRGame;->SDKAppId:Ljava/lang/String;

    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sget-object v1, Lcom/bantu/trgame/TRGame;->DeviceId:Ljava/lang/String;

    sget-object p1, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    sget v2, Lcom/bantu/trgame/TRGame;->SDKEnvType:I

    const/4 v3, 0x1

    const-string v4, ""

    const-string v5, ""

    invoke-static/range {v0 .. v5}, Lcom/bantu/trgame/TRGame;->initUserCenter(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1097
    :cond_1
    new-instance p1, Landroid/app/AlertDialog$Builder;

    sget-object p2, Lcom/bantu/trgame/TRGame;->instance:Lcom/bantu/trgame/TRGame;

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p2, "\u63d0\u793a"

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "SDK\u767b\u9304\u6a21\u584a\u9aee\u751f\u932f\u8aa4\uff0c\u9ede\u64ca\u78ba\u5b9a\u518d\u6b21\u5690\u8a66\uff0c\u9ede\u64ca\u53d6\u6d88\u9000\u51fa\u904a\u6232\uff01"

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/bantu/trgame/TRGame$11$3;

    invoke-direct {p2, p0}, Lcom/bantu/trgame/TRGame$11$3;-><init>(Lcom/bantu/trgame/TRGame$11;)V

    const-string v0, "\u78ba\u5b9a"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/bantu/trgame/TRGame$11$2;

    invoke-direct {p2, p0}, Lcom/bantu/trgame/TRGame$11$2;-><init>(Lcom/bantu/trgame/TRGame$11;)V

    const-string v0, "\u53d6\u6d88"

    .line 1102
    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1107
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :goto_0
    return-void
.end method

.method public LoginCallback(ILjava/lang/String;)V
    .locals 2

    .line 1116
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v0, "name"

    const-string v1, "userCenterLoginSuccess"

    .line 1118
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "jsonStr"

    .line 1119
    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1124
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1125
    iget-object p2, p0, Lcom/bantu/trgame/TRGame$11;->this$0:Lcom/bantu/trgame/TRGame;

    new-instance v0, Lcom/bantu/trgame/TRGame$11$4;

    invoke-direct {v0, p0, p1}, Lcom/bantu/trgame/TRGame$11$4;-><init>(Lcom/bantu/trgame/TRGame$11;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/bantu/trgame/TRGame;->runOnGLThread(Ljava/lang/Runnable;)V

    return-void

    :catch_0
    move-exception p1

    .line 1121
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 1122
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public LogoutCallback(ILjava/lang/String;)V
    .locals 2

    .line 1136
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v0, "name"

    const-string v1, "userCenterLogout"

    .line 1138
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "jsonStr"

    .line 1139
    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1144
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1145
    iget-object p2, p0, Lcom/bantu/trgame/TRGame$11;->this$0:Lcom/bantu/trgame/TRGame;

    new-instance v0, Lcom/bantu/trgame/TRGame$11$5;

    invoke-direct {v0, p0, p1}, Lcom/bantu/trgame/TRGame$11$5;-><init>(Lcom/bantu/trgame/TRGame$11;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/bantu/trgame/TRGame;->runOnGLThread(Ljava/lang/Runnable;)V

    return-void

    :catch_0
    move-exception p1

    .line 1141
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 1142
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method
