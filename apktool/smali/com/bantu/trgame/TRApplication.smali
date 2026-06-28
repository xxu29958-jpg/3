.class public Lcom/bantu/trgame/TRApplication;
.super Lcom/bantuxiaomi/GameApplication;
.source "TRApplication.java"


# static fields
.field public static TRInstance:Lcom/bantu/trgame/TRApplication;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Lcom/bantuxiaomi/GameApplication;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 0

    .line 14
    invoke-super {p0}, Lcom/bantuxiaomi/GameApplication;->onCreate()V

    .line 15
    sput-object p0, Lcom/bantu/trgame/TRApplication;->TRInstance:Lcom/bantu/trgame/TRApplication;

    return-void
.end method

.method public onTerminate()V
    .locals 0

    .line 20
    invoke-super {p0}, Lcom/bantuxiaomi/GameApplication;->onTerminate()V

    return-void
.end method
