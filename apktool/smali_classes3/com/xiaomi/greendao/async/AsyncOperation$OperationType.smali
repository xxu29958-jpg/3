.class public final enum Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/greendao/async/AsyncOperation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "OperationType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;",
        ">;"
    }
.end annotation


# static fields
.field public static final synthetic $VALUES:[Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum Count:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum Delete:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum DeleteAll:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum DeleteByKey:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum DeleteInTxArray:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum DeleteInTxIterable:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum Insert:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum InsertInTxArray:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum InsertInTxIterable:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum InsertOrReplace:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum InsertOrReplaceInTxArray:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum InsertOrReplaceInTxIterable:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum Load:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum LoadAll:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum QueryList:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum QueryUnique:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum Refresh:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum TransactionCallable:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum TransactionRunnable:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum Update:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum UpdateInTxArray:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

.field public static final enum UpdateInTxIterable:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;


# direct methods
.method public static constructor <clinit>()V
    .locals 45

    new-instance v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    const-string v1, "Insert"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->Insert:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v1, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    const-string v3, "InsertInTxIterable"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->InsertInTxIterable:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v3, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    const-string v5, "InsertInTxArray"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->InsertInTxArray:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v5, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    const-string v7, "InsertOrReplace"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->InsertOrReplace:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v7, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    const-string v9, "InsertOrReplaceInTxIterable"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->InsertOrReplaceInTxIterable:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v9, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    const-string v11, "InsertOrReplaceInTxArray"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->InsertOrReplaceInTxArray:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v11, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    const-string v13, "Update"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->Update:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v13, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    const-string v15, "UpdateInTxIterable"

    move/from16 v16, v2

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->UpdateInTxIterable:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v15, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    move/from16 v17, v2

    const-string v2, "UpdateInTxArray"

    move/from16 v18, v4

    const/16 v4, 0x8

    invoke-direct {v15, v2, v4}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->UpdateInTxArray:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v2, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    move/from16 v19, v4

    const-string v4, "Delete"

    move/from16 v20, v6

    const/16 v6, 0x9

    invoke-direct {v2, v4, v6}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->Delete:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v4, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    move/from16 v21, v6

    const-string v6, "DeleteInTxIterable"

    move/from16 v22, v8

    const/16 v8, 0xa

    invoke-direct {v4, v6, v8}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->DeleteInTxIterable:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v6, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    move/from16 v23, v8

    const-string v8, "DeleteInTxArray"

    move/from16 v24, v10

    const/16 v10, 0xb

    invoke-direct {v6, v8, v10}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->DeleteInTxArray:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v8, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    move/from16 v25, v10

    const-string v10, "DeleteByKey"

    move/from16 v26, v12

    const/16 v12, 0xc

    invoke-direct {v8, v10, v12}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->DeleteByKey:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v10, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    move/from16 v27, v12

    const-string v12, "DeleteAll"

    move/from16 v28, v14

    const/16 v14, 0xd

    invoke-direct {v10, v12, v14}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->DeleteAll:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v12, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    move/from16 v29, v14

    const-string v14, "TransactionRunnable"

    move-object/from16 v30, v0

    const/16 v0, 0xe

    invoke-direct {v12, v14, v0}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v12, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->TransactionRunnable:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v14, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    move/from16 v31, v0

    const-string v0, "TransactionCallable"

    move-object/from16 v32, v1

    const/16 v1, 0xf

    invoke-direct {v14, v0, v1}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v14, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->TransactionCallable:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    move/from16 v33, v1

    const-string v1, "QueryList"

    move-object/from16 v34, v2

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->QueryList:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v1, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    move/from16 v35, v2

    const-string v2, "QueryUnique"

    move-object/from16 v36, v0

    const/16 v0, 0x11

    invoke-direct {v1, v2, v0}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->QueryUnique:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v2, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    move/from16 v37, v0

    const-string v0, "Load"

    move-object/from16 v38, v1

    const/16 v1, 0x12

    invoke-direct {v2, v0, v1}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->Load:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    move/from16 v39, v1

    const-string v1, "LoadAll"

    move-object/from16 v40, v2

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->LoadAll:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v1, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    move/from16 v41, v2

    const-string v2, "Count"

    move-object/from16 v42, v0

    const/16 v0, 0x14

    invoke-direct {v1, v2, v0}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->Count:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    new-instance v2, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    move/from16 v43, v0

    const-string v0, "Refresh"

    move-object/from16 v44, v1

    const/16 v1, 0x15

    invoke-direct {v2, v0, v1}, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->Refresh:Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    const/16 v0, 0x16

    new-array v0, v0, [Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    aput-object v30, v0, v16

    aput-object v32, v0, v18

    aput-object v3, v0, v20

    aput-object v5, v0, v22

    aput-object v7, v0, v24

    aput-object v9, v0, v26

    aput-object v11, v0, v28

    aput-object v13, v0, v17

    aput-object v15, v0, v19

    aput-object v34, v0, v21

    aput-object v4, v0, v23

    aput-object v6, v0, v25

    aput-object v8, v0, v27

    aput-object v10, v0, v29

    aput-object v12, v0, v31

    aput-object v14, v0, v33

    aput-object v36, v0, v35

    aput-object v38, v0, v37

    aput-object v40, v0, v39

    aput-object v42, v0, v41

    aput-object v44, v0, v43

    aput-object v2, v0, v1

    sput-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->$VALUES:[Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;
    .locals 1

    const-class v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    return-object p0
.end method

.method public static values()[Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;
    .locals 1

    sget-object v0, Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->$VALUES:[Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    invoke-virtual {v0}, [Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/xiaomi/greendao/async/AsyncOperation$OperationType;

    return-object v0
.end method
