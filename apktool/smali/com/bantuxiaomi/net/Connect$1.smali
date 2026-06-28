.class final Lcom/bantuxiaomi/net/Connect$1;
.super Landroid/os/Handler;
.source "Connect.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bantuxiaomi/net/Connect;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bantuxiaomi/net/Connect;


# direct methods
.method constructor <init>(Lcom/bantuxiaomi/net/Connect;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/bantuxiaomi/net/Connect$1;->a:Lcom/bantuxiaomi/net/Connect;

    .line 62
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 11
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 64
    iget v9, p1, Landroid/os/Message;->what:I

    packed-switch v9, :pswitch_data_0

    .line 178
    :goto_0
    :pswitch_0
    return-void

    .line 67
    :pswitch_1
    :try_start_0
    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Ljava/util/HashMap;

    .line 69
    .local v4, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v9, "channelType"

    invoke-virtual {v4, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    sput-object v9, Lcom/bantuxiaomi/a/a;->m:Ljava/lang/String;

    .line 70
    const-string v9, "messageTips"

    invoke-virtual {v4, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    sput-object v9, Lcom/bantuxiaomi/a/a;->n:Ljava/lang/String;

    .line 72
    const-string v9, "notifier"

    invoke-virtual {v4, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/bantuxiaomi/notifier/LoginNotifier;

    .line 73
    .local v5, "notifier":Lcom/bantuxiaomi/notifier/LoginNotifier;
    const-string v9, "userInfo"

    invoke-virtual {v4, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/bantuxiaomi/entity/UserInfo;

    .line 75
    .local v8, "userInfo":Lcom/bantuxiaomi/entity/UserInfo;
    invoke-interface {v5, v8}, Lcom/bantuxiaomi/notifier/LoginNotifier;->onSuccess(Lcom/bantuxiaomi/entity/UserInfo;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 81
    .end local v4    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v5    # "notifier":Lcom/bantuxiaomi/notifier/LoginNotifier;
    .end local v8    # "userInfo":Lcom/bantuxiaomi/entity/UserInfo;
    :catch_0
    move-exception v2

    .line 82
    .local v2, "ex":Ljava/lang/Exception;
    invoke-static {v2}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 83
    sget-object v9, Lcom/bantuxiaomi/ex/ExNode;->LOGIN:Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {v2, v9}, Lcom/bantuxiaomi/ex/ExCollector;->reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V

    goto :goto_0

    .line 88
    .end local v2    # "ex":Ljava/lang/Exception;
    :pswitch_2
    :try_start_1
    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Ljava/util/HashMap;

    .line 89
    .restart local v4    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v9, "notifier"

    invoke-virtual {v4, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/bantuxiaomi/notifier/LoginNotifier;

    .line 90
    .restart local v5    # "notifier":Lcom/bantuxiaomi/notifier/LoginNotifier;
    const-string v9, "error"

    invoke-virtual {v4, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 91
    .local v1, "error":Ljava/lang/String;
    const-string v9, "trace"

    invoke-virtual {v4, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 92
    .local v7, "trace":Ljava/lang/String;
    invoke-interface {v5, v1, v7}, Lcom/bantuxiaomi/notifier/LoginNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 93
    .end local v1    # "error":Ljava/lang/String;
    .end local v4    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v5    # "notifier":Lcom/bantuxiaomi/notifier/LoginNotifier;
    .end local v7    # "trace":Ljava/lang/String;
    :catch_1
    move-exception v2

    .line 94
    .restart local v2    # "ex":Ljava/lang/Exception;
    invoke-static {v2}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 95
    sget-object v9, Lcom/bantuxiaomi/ex/ExNode;->LOGIN:Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {v2, v9}, Lcom/bantuxiaomi/ex/ExCollector;->reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V

    goto :goto_0

    .line 100
    .end local v2    # "ex":Ljava/lang/Exception;
    :pswitch_3
    :try_start_2
    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Ljava/util/HashMap;

    .line 101
    .restart local v4    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v9, "notifier"

    invoke-virtual {v4, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/bantuxiaomi/notifier/PayNotifier;

    .line 102
    .local v5, "notifier":Lcom/bantuxiaomi/notifier/PayNotifier;
    const-string v9, "sdkOrderID"

    invoke-virtual {v4, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 103
    .local v6, "sdkOrderID":Ljava/lang/String;
    const-string v9, "cpOrderID"

    invoke-virtual {v4, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 104
    .local v0, "cpOrderID":Ljava/lang/String;
    const-string v9, "extrasParams"

    invoke-virtual {v4, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 106
    .local v3, "extrasParams":Ljava/lang/String;
    invoke-interface {v5, v6, v0, v3}, Lcom/bantuxiaomi/notifier/PayNotifier;->onSuccess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto/16 :goto_0

    .line 107
    .end local v0    # "cpOrderID":Ljava/lang/String;
    .end local v3    # "extrasParams":Ljava/lang/String;
    .end local v4    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v5    # "notifier":Lcom/bantuxiaomi/notifier/PayNotifier;
    .end local v6    # "sdkOrderID":Ljava/lang/String;
    :catch_2
    move-exception v2

    .line 108
    .restart local v2    # "ex":Ljava/lang/Exception;
    invoke-static {v2}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 109
    sget-object v9, Lcom/bantuxiaomi/ex/ExNode;->PAY:Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {v2, v9}, Lcom/bantuxiaomi/ex/ExCollector;->reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V

    goto/16 :goto_0

    .line 114
    .end local v2    # "ex":Ljava/lang/Exception;
    :pswitch_4
    :try_start_3
    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Ljava/util/HashMap;

    .line 115
    .restart local v4    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v9, "notifier"

    invoke-virtual {v4, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/bantuxiaomi/notifier/PayNotifier;

    .line 116
    .restart local v5    # "notifier":Lcom/bantuxiaomi/notifier/PayNotifier;
    const-string v9, "cpOrderID"

    invoke-virtual {v4, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 117
    .restart local v0    # "cpOrderID":Ljava/lang/String;
    const-string v9, "error"

    invoke-virtual {v4, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 118
    .restart local v1    # "error":Ljava/lang/String;
    const-string v9, "trace"

    invoke-virtual {v4, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 119
    .restart local v7    # "trace":Ljava/lang/String;
    invoke-interface {v5, v0, v1, v7}, Lcom/bantuxiaomi/notifier/PayNotifier;->onFailed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto/16 :goto_0

    .line 121
    .end local v0    # "cpOrderID":Ljava/lang/String;
    .end local v1    # "error":Ljava/lang/String;
    .end local v4    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v5    # "notifier":Lcom/bantuxiaomi/notifier/PayNotifier;
    .end local v7    # "trace":Ljava/lang/String;
    :catch_3
    move-exception v2

    .line 122
    .restart local v2    # "ex":Ljava/lang/Exception;
    invoke-static {v2}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    .line 123
    sget-object v9, Lcom/bantuxiaomi/ex/ExNode;->PAY:Lcom/bantuxiaomi/ex/ExNode;

    invoke-static {v2, v9}, Lcom/bantuxiaomi/ex/ExCollector;->reportError(Ljava/lang/Throwable;Lcom/bantuxiaomi/ex/ExNode;)V

    goto/16 :goto_0

    .line 128
    .end local v2    # "ex":Ljava/lang/Exception;
    :pswitch_5
    :try_start_4
    iget-object v9, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v9, Ljava/util/HashMap;

    .line 129
    const-string v10, "notifier"

    invoke-virtual {v9, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/bantuxiaomi/notifier/h;

    .line 130
    invoke-interface {v9}, Lcom/bantuxiaomi/notifier/h;->a()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto/16 :goto_0

    .line 132
    :catch_4
    move-exception v9

    invoke-static {v9}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto/16 :goto_0

    .line 137
    :pswitch_6
    :try_start_5
    iget-object v9, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v9, Ljava/util/HashMap;

    .line 138
    const-string v10, "notifier"

    invoke-virtual {v9, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/bantuxiaomi/notifier/h;

    .line 139
    invoke-interface {v9}, Lcom/bantuxiaomi/notifier/h;->b()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    goto/16 :goto_0

    .line 141
    :catch_5
    move-exception v9

    invoke-static {v9}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto/16 :goto_0

    .line 146
    :pswitch_7
    :try_start_6
    invoke-static {}, Lcom/bantuxiaomi/utility/g;->c()Lcom/bantuxiaomi/utility/g;

    move-result-object v9

    invoke-static {}, Lcom/bantuxiaomi/Sdk;->getInstance()Lcom/bantuxiaomi/Sdk;

    move-result-object v10

    invoke-virtual {v10}, Lcom/bantuxiaomi/Sdk;->getActivity()Landroid/app/Activity;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/bantuxiaomi/utility/g;->a(Landroid/content/Context;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6

    goto/16 :goto_0

    .line 148
    :catch_6
    move-exception v9

    invoke-static {v9}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto/16 :goto_0

    .line 153
    :pswitch_8
    :try_start_7
    invoke-static {}, Lcom/bantuxiaomi/utility/g;->c()Lcom/bantuxiaomi/utility/g;

    move-result-object v9

    invoke-virtual {v9}, Lcom/bantuxiaomi/utility/g;->b()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_7

    goto/16 :goto_0

    .line 155
    :catch_7
    move-exception v9

    invoke-static {v9}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto/16 :goto_0

    .line 167
    :pswitch_9
    :try_start_8
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$1;->a:Lcom/bantuxiaomi/net/Connect;

    const/4 v10, 0x1

    invoke-static {v9, v10}, Lcom/bantuxiaomi/net/Connect;->a(Lcom/bantuxiaomi/net/Connect;Z)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_8

    goto/16 :goto_0

    .line 169
    :catch_8
    move-exception v9

    invoke-static {v9}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto/16 :goto_0

    .line 174
    :pswitch_a
    :try_start_9
    iget-object v9, p0, Lcom/bantuxiaomi/net/Connect$1;->a:Lcom/bantuxiaomi/net/Connect;

    const/4 v10, 0x0

    invoke-static {v9, v10}, Lcom/bantuxiaomi/net/Connect;->a(Lcom/bantuxiaomi/net/Connect;Z)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_9

    goto/16 :goto_0

    .line 176
    :catch_9
    move-exception v9

    invoke-static {v9}, Lcom/bantuxiaomi/ex/ExUtils;->printThrowableInfo(Ljava/lang/Throwable;)V

    goto/16 :goto_0

    .line 64
    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_0
        :pswitch_9
        :pswitch_a
    .end packed-switch
.end method
