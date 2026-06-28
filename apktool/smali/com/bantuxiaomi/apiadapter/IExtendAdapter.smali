.class public interface abstract Lcom/bantuxiaomi/apiadapter/IExtendAdapter;
.super Ljava/lang/Object;
.source "IExtendAdapter.java"


# virtual methods
.method public abstract callFunction(Landroid/app/Activity;I)Ljava/lang/String;
.end method

.method public varargs abstract callFunctionWithParams(Landroid/app/Activity;I[Ljava/lang/Object;)V
.end method

.method public varargs abstract callFunctionWithParamsCallBack(Landroid/app/Activity;ILcom/bantuxiaomi/BaseCallBack;[Ljava/lang/Object;)V
.end method

.method public abstract isFunctionSupported(I)Z
.end method
