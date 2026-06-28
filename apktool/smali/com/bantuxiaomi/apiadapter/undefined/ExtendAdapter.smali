.class public Lcom/bantuxiaomi/apiadapter/undefined/ExtendAdapter;
.super Ljava/lang/Object;
.source "ExtendAdapter.java"

# interfaces
.implements Lcom/bantuxiaomi/apiadapter/IExtendAdapter;


# instance fields
.field private final a:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    const-string v0, "quicksdk apiadapter.undefined"

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/undefined/ExtendAdapter;->a:Ljava/lang/String;

    .line 9
    return-void
.end method


# virtual methods
.method public callFunction(Landroid/app/Activity;I)Ljava/lang/String;
    .locals 3
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "funcType"    # I

    .prologue
    .line 15
    const-string v0, "quicksdk apiadapter.undefined"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "callFunction funcType:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    const-string v0, ""

    return-object v0
.end method

.method public varargs callFunctionWithParams(Landroid/app/Activity;I[Ljava/lang/Object;)V
    .locals 3
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "funcType"    # I
    .param p3, "infos"    # [Ljava/lang/Object;

    .prologue
    .line 21
    const-string v0, "quicksdk apiadapter.undefined"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "callFunctionWithParams funcType:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    return-void
.end method

.method public varargs callFunctionWithParamsCallBack(Landroid/app/Activity;ILcom/bantuxiaomi/BaseCallBack;[Ljava/lang/Object;)V
    .locals 3
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "funcType"    # I
    .param p3, "callBack"    # Lcom/bantuxiaomi/BaseCallBack;
    .param p4, "infos"    # [Ljava/lang/Object;

    .prologue
    .line 26
    const-string v0, "quicksdk apiadapter.undefined"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "callFunctionWithParamsCallBack funcType:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    return-void
.end method

.method public isFunctionSupported(I)Z
    .locals 3
    .param p1, "funcType"    # I

    .prologue
    .line 31
    const-string v0, "quicksdk apiadapter.undefined"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "isSupportedFunc funcType:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    const/4 v0, 0x0

    return v0
.end method
