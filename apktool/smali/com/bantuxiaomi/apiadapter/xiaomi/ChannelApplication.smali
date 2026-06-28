.class public Lcom/bantuxiaomi/apiadapter/xiaomi/ChannelApplication;
.super Landroid/app/Application;
.source "ChannelApplication.java"


# instance fields
.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    .line 16
    const-string v0, "channel.xiaomi"

    iput-object v0, p0, Lcom/bantuxiaomi/apiadapter/xiaomi/ChannelApplication;->tag:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 0

    .line 20
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    return-void
.end method
