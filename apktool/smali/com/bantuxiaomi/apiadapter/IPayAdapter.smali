.class public interface abstract Lcom/bantuxiaomi/apiadapter/IPayAdapter;
.super Ljava/lang/Object;
.source "IPayAdapter.java"


# virtual methods
.method public abstract charge(Landroid/app/Activity;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V
.end method

.method public abstract getPayParams()Ljava/lang/String;
.end method

.method public abstract pay(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/bantuxiaomi/entity/OrderInfo;Lcom/bantuxiaomi/entity/GameRoleInfo;)V
.end method
