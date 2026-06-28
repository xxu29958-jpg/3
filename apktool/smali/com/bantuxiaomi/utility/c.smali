.class public Lcom/bantuxiaomi/utility/c;
.super Ljava/lang/Object;
.source "AssetHelper.java"


# static fields
.field public static a:Ljava/lang/String; = null

.field private static final b:Ljava/lang/String; = "AppConfig"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 19
    const-string v0, ""

    sput-object v0, Lcom/bantuxiaomi/utility/c;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a()Ljava/lang/String;
    .locals 2

    .prologue
    .line 104
    const-class v0, Lcom/bantuxiaomi/utility/c;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/bantuxiaomi/utility/k;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bantuxiaomi/utility/k;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ".xml"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const-string v0, "channelcfg.xml"

    goto :goto_0
.end method

.method public static a(Landroid/content/Context;)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 22
    const-class v0, Lcom/bantuxiaomi/utility/c;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/bantuxiaomi/utility/k;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bantuxiaomi/utility/k;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ".xml"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-static {p0, v0}, Lcom/bantuxiaomi/utility/c;->a(Landroid/content/Context;Ljava/lang/String;)V

    .line 23
    return-void

    .line 22
    :cond_0
    const-string v0, "channelcfg.xml"

    goto :goto_0
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;)V
    .locals 15
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "xmlName"    # Ljava/lang/String;

    .prologue
    .line 26
    invoke-static/range {p0 .. p1}, Lcom/bantuxiaomi/utility/c;->b(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 28
    .local v1, "content":Ljava/lang/String;
    const-string v12, ""

    invoke-virtual {v1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    .line 101
    :cond_0
    :goto_0
    return-void

    .line 32
    :cond_1
    const/4 v4, 0x0

    .line 33
    .local v4, "inputStream":Ljava/io/InputStream;
    const/4 v10, 0x0

    .line 36
    .local v10, "stringReader":Ljava/io/StringReader;
    :try_start_0
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v8

    .line 37
    .local v8, "pullParser":Lorg/xmlpull/v1/XmlPullParser;
    const-string v12, "resources"

    invoke-virtual {v1, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_3

    .line 38
    new-instance v11, Ljava/io/StringReader;

    invoke-direct {v11, v1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 39
    .end local v10    # "stringReader":Ljava/io/StringReader;
    .local v11, "stringReader":Ljava/io/StringReader;
    :try_start_1
    invoke-interface {v8, v11}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 40
    sput-object v1, Lcom/bantuxiaomi/utility/c;->a:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v10, v11

    .line 47
    .end local v11    # "stringReader":Ljava/io/StringReader;
    .restart local v10    # "stringReader":Ljava/io/StringReader;
    :goto_1
    :try_start_2
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-result v2

    .line 48
    .local v2, "event":I
    :goto_2
    const/4 v12, 0x1

    if-ne v2, v12, :cond_4

    .line 91
    if-eqz v10, :cond_2

    .line 92
    :try_start_3
    invoke-virtual {v10}, Ljava/io/StringReader;->close()V

    .line 94
    :cond_2
    if-eqz v4, :cond_0

    .line 95
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    .line 98
    :catch_0
    move-exception v12

    invoke-virtual {v12}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 42
    .end local v2    # "event":I
    :cond_3
    :try_start_4
    invoke-static {}, Lcom/bantuxiaomi/utility/i;->a()Ljava/lang/String;

    move-result-object v12

    invoke-static {v1, v12}, Lcom/bantuxiaomi/utility/k;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    sput-object v12, Lcom/bantuxiaomi/utility/c;->a:Ljava/lang/String;

    .line 43
    new-instance v5, Ljava/io/ByteArrayInputStream;

    sget-object v12, Lcom/bantuxiaomi/utility/c;->a:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->getBytes()[B

    move-result-object v12

    invoke-direct {v5, v12}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 44
    .end local v4    # "inputStream":Ljava/io/InputStream;
    .local v5, "inputStream":Ljava/io/InputStream;
    :try_start_5
    const-string v12, "UTF-8"

    invoke-interface {v8, v5, v12}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    move-object v4, v5

    .end local v5    # "inputStream":Ljava/io/InputStream;
    .restart local v4    # "inputStream":Ljava/io/InputStream;
    goto :goto_1

    .line 49
    .restart local v2    # "event":I
    :cond_4
    packed-switch v2, :pswitch_data_0

    .line 85
    :cond_5
    :goto_3
    :try_start_6
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    goto :goto_2

    .line 51
    :pswitch_0
    const-string v12, "string"

    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_6

    const-string v12, "name"

    const/4 v13, 0x0

    invoke-interface {v8, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_6

    .line 52
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v12

    const/4 v13, 0x0

    invoke-interface {v8, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v13, v14}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    :cond_6
    const-string v12, "string-array"

    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_5

    const-string v12, "name"

    const/4 v13, 0x0

    invoke-interface {v8, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_5

    .line 55
    const/4 v12, 0x0

    invoke-interface {v8, v12}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v0

    .line 56
    .local v0, "configName":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_5

    .line 57
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 60
    .local v9, "strList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 62
    :cond_7
    :goto_4
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v3

    .line 63
    .local v3, "eventType":I
    const/4 v12, 0x2

    if-ne v3, v12, :cond_a

    .line 64
    const-string v12, "item"

    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_8

    .line 65
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v6

    .line 66
    .local v6, "itemStr":Ljava/lang/String;
    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 68
    .end local v6    # "itemStr":Ljava/lang/String;
    :cond_8
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_4

    .end local v0    # "configName":Ljava/lang/String;
    .end local v2    # "event":I
    .end local v3    # "eventType":I
    .end local v8    # "pullParser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v9    # "strList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :catch_1
    move-exception v12

    .line 91
    :goto_5
    if-eqz v10, :cond_9

    .line 92
    :try_start_7
    invoke-virtual {v10}, Ljava/io/StringReader;->close()V

    .line 94
    :cond_9
    if-eqz v4, :cond_0

    .line 95
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2

    goto/16 :goto_0

    .line 98
    :catch_2
    move-exception v12

    invoke-virtual {v12}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_0

    .line 71
    .restart local v0    # "configName":Ljava/lang/String;
    .restart local v2    # "event":I
    .restart local v3    # "eventType":I
    .restart local v8    # "pullParser":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v9    # "strList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :cond_a
    const/4 v12, 0x3

    if-ne v3, v12, :cond_7

    .line 72
    :try_start_8
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    .line 73
    .local v7, "name":Ljava/lang/String;
    const-string v12, "string-array"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_d

    .line 74
    invoke-static {}, Lcom/bantuxiaomi/utility/AppConfig;->getInstance()Lcom/bantuxiaomi/utility/AppConfig;

    move-result-object v12

    invoke-virtual {v12, v0, v9}, Lcom/bantuxiaomi/utility/AppConfig;->addConfigArrays(Ljava/lang/String;Ljava/util/List;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto/16 :goto_3

    .line 89
    .end local v0    # "configName":Ljava/lang/String;
    .end local v2    # "event":I
    .end local v3    # "eventType":I
    .end local v7    # "name":Ljava/lang/String;
    .end local v8    # "pullParser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v9    # "strList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :catchall_0
    move-exception v12

    .line 91
    :goto_6
    if-eqz v10, :cond_b

    .line 92
    :try_start_9
    invoke-virtual {v10}, Ljava/io/StringReader;->close()V

    .line 94
    :cond_b
    if-eqz v4, :cond_c

    .line 95
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_3

    .line 100
    :cond_c
    :goto_7
    throw v12

    .line 77
    .restart local v0    # "configName":Ljava/lang/String;
    .restart local v2    # "event":I
    .restart local v3    # "eventType":I
    .restart local v7    # "name":Ljava/lang/String;
    .restart local v8    # "pullParser":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v9    # "strList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :cond_d
    :try_start_a
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    goto :goto_4

    .line 98
    .end local v0    # "configName":Ljava/lang/String;
    .end local v2    # "event":I
    .end local v3    # "eventType":I
    .end local v7    # "name":Ljava/lang/String;
    .end local v8    # "pullParser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v9    # "strList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :catch_3
    move-exception v13

    invoke-virtual {v13}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_7

    .line 89
    .end local v10    # "stringReader":Ljava/io/StringReader;
    .restart local v8    # "pullParser":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v11    # "stringReader":Ljava/io/StringReader;
    :catchall_1
    move-exception v12

    move-object v10, v11

    .end local v11    # "stringReader":Ljava/io/StringReader;
    .restart local v10    # "stringReader":Ljava/io/StringReader;
    goto :goto_6

    .end local v4    # "inputStream":Ljava/io/InputStream;
    .restart local v5    # "inputStream":Ljava/io/InputStream;
    :catchall_2
    move-exception v12

    move-object v4, v5

    .end local v5    # "inputStream":Ljava/io/InputStream;
    .restart local v4    # "inputStream":Ljava/io/InputStream;
    goto :goto_6

    .end local v10    # "stringReader":Ljava/io/StringReader;
    .restart local v11    # "stringReader":Ljava/io/StringReader;
    :catch_4
    move-exception v12

    move-object v10, v11

    .end local v11    # "stringReader":Ljava/io/StringReader;
    .restart local v10    # "stringReader":Ljava/io/StringReader;
    goto :goto_5

    .end local v4    # "inputStream":Ljava/io/InputStream;
    .restart local v5    # "inputStream":Ljava/io/InputStream;
    :catch_5
    move-exception v12

    move-object v4, v5

    .end local v5    # "inputStream":Ljava/io/InputStream;
    .restart local v4    # "inputStream":Ljava/io/InputStream;
    goto :goto_5

    .line 49
    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method

.method private static b(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "xmlName"    # Ljava/lang/String;

    .prologue
    .line 108
    const-string v1, ""

    .line 110
    .local v1, "data":Ljava/lang/String;
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    invoke-virtual {v5, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    .line 111
    .local v4, "in":Ljava/io/InputStream;
    invoke-virtual {v4}, Ljava/io/InputStream;->available()I

    move-result v5

    .line 112
    new-array v0, v5, [B

    .line 113
    .local v0, "buffer":[B
    invoke-virtual {v4, v0}, Ljava/io/InputStream;->read([B)I

    .line 114
    new-instance v2, Ljava/lang/String;

    const-string v5, "utf-8"

    invoke-direct {v2, v0, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 115
    .end local v1    # "data":Ljava/lang/String;
    .local v2, "data":Ljava/lang/String;
    :try_start_1
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object v1, v2

    .line 119
    .end local v0    # "buffer":[B
    .end local v2    # "data":Ljava/lang/String;
    .end local v4    # "in":Ljava/io/InputStream;
    .restart local v1    # "data":Ljava/lang/String;
    :goto_0
    return-object v1

    .line 116
    :catch_0
    move-exception v3

    .line 117
    .local v3, "e":Ljava/lang/Exception;
    :goto_1
    const-string v5, "AppConfig"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u65e0\u6cd5\u8bfb\u53d6\u5230xml\u914d\u7f6e\u6587\u4ef6\uff1a "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 116
    .end local v1    # "data":Ljava/lang/String;
    .end local v3    # "e":Ljava/lang/Exception;
    .restart local v0    # "buffer":[B
    .restart local v2    # "data":Ljava/lang/String;
    .restart local v4    # "in":Ljava/io/InputStream;
    :catch_1
    move-exception v3

    move-object v1, v2

    .end local v2    # "data":Ljava/lang/String;
    .restart local v1    # "data":Ljava/lang/String;
    goto :goto_1
.end method
