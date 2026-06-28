.class Lcom/bantu/trgame/TRGame$11$2;
.super Ljava/lang/Object;
.source "TRGame.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantu/trgame/TRGame$11;->InitCallback(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/bantu/trgame/TRGame$11;


# direct methods
.method constructor <init>(Lcom/bantu/trgame/TRGame$11;)V
    .locals 0

    .line 1102
    iput-object p1, p0, Lcom/bantu/trgame/TRGame$11$2;->this$1:Lcom/bantu/trgame/TRGame$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    const/4 p1, 0x0

    .line 1105
    invoke-static {p1}, Ljava/lang/System;->exit(I)V

    return-void
.end method
