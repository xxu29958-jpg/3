.class public interface abstract Lcom/xiaomi/greendao/query/WhereCondition;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/greendao/query/WhereCondition$StringCondition;,
        Lcom/xiaomi/greendao/query/WhereCondition$PropertyCondition;,
        Lcom/xiaomi/greendao/query/WhereCondition$AbstractCondition;
    }
.end annotation


# virtual methods
.method public abstract a(Ljava/lang/StringBuilder;Ljava/lang/String;)V
.end method

.method public abstract a(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation
.end method
