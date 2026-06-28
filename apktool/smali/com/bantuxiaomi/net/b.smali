.class public final Lcom/bantuxiaomi/net/b;
.super Ljava/lang/Object;
.source "PostParameter.java"

# interfaces
.implements Ljava/io/Serializable;
.implements Ljava/lang/Comparable;


# static fields
.field private static final d:J = -0x78d96ac49142488cL

.field private static final e:Ljava/lang/String; = "image/jpeg"

.field private static final f:Ljava/lang/String; = "image/gif"

.field private static final g:Ljava/lang/String; = "image/png"

.field private static final h:Ljava/lang/String; = "application/octet-stream"


# instance fields
.field a:Ljava/lang/String;

.field b:Ljava/lang/String;

.field private c:Ljava/io/File;


# direct methods
.method private constructor <init>(Ljava/lang/String;D)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # D

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/net/b;->c:Ljava/io/File;

    .line 26
    iput-object p1, p0, Lcom/bantuxiaomi/net/b;->a:Ljava/lang/String;

    .line 27
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/net/b;->b:Ljava/lang/String;

    .line 28
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # I

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/net/b;->c:Ljava/io/File;

    .line 31
    iput-object p1, p0, Lcom/bantuxiaomi/net/b;->a:Ljava/lang/String;

    .line 32
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bantuxiaomi/net/b;->b:Ljava/lang/String;

    .line 33
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/io/File;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "file"    # Ljava/io/File;

    .prologue
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/net/b;->c:Ljava/io/File;

    .line 36
    iput-object p1, p0, Lcom/bantuxiaomi/net/b;->a:Ljava/lang/String;

    .line 37
    iput-object p2, p0, Lcom/bantuxiaomi/net/b;->c:Ljava/io/File;

    .line 38
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bantuxiaomi/net/b;->c:Ljava/io/File;

    .line 21
    iput-object p1, p0, Lcom/bantuxiaomi/net/b;->a:Ljava/lang/String;

    .line 22
    iput-object p2, p0, Lcom/bantuxiaomi/net/b;->b:Ljava/lang/String;

    .line 23
    return-void
.end method

.method private a()Ljava/lang/String;
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lcom/bantuxiaomi/net/b;->a:Ljava/lang/String;

    return-object v0
.end method

.method private static a(Ljava/util/List;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/bantuxiaomi/net/b;",
            ">;)Z"
        }
    .end annotation

    .prologue
    .line 115
    .local p0, "params":Ljava/util/List;, "Ljava/util/List<Lcom/bantuxiaomi/net/b;>;"
    const/4 v0, 0x0

    .line 116
    .local v0, "containsFile":Z
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    .line 122
    :goto_0
    return v0

    .line 116
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bantuxiaomi/net/b;

    .line 117
    invoke-direct {v1}, Lcom/bantuxiaomi/net/b;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 118
    const/4 v0, 0x1

    .line 119
    goto :goto_0
.end method

.method private static a([Lcom/bantuxiaomi/net/b;)Z
    .locals 4
    .param p0, "params"    # [Lcom/bantuxiaomi/net/b;

    .prologue
    const/4 v1, 0x0

    .line 101
    const/4 v0, 0x0

    .line 102
    .local v0, "containsFile":Z
    if-nez p0, :cond_0

    .line 111
    :goto_0
    return v1

    .line 105
    :cond_0
    array-length v2, p0

    :goto_1
    if-lt v1, v2, :cond_1

    :goto_2
    move v1, v0

    .line 111
    goto :goto_0

    .line 105
    :cond_1
    aget-object v3, p0, v1

    .line 106
    invoke-direct {v3}, Lcom/bantuxiaomi/net/b;->d()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 107
    const/4 v0, 0x1

    .line 108
    goto :goto_2

    .line 105
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method private static a(Ljava/lang/String;I)[Lcom/bantuxiaomi/net/b;
    .locals 4
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "value"    # I

    .prologue
    .line 130
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/bantuxiaomi/net/b;

    const/4 v2, 0x0

    new-instance v3, Lcom/bantuxiaomi/net/b;

    invoke-direct {v3, p0, v0}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v3, v1, v2

    return-object v1
.end method

.method private static a(Ljava/lang/String;ILjava/lang/String;I)[Lcom/bantuxiaomi/net/b;
    .locals 5
    .param p0, "name1"    # Ljava/lang/String;
    .param p1, "value1"    # I
    .param p2, "name2"    # Ljava/lang/String;
    .param p3, "value2"    # I

    .prologue
    .line 138
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Lcom/bantuxiaomi/net/b;

    const/4 v3, 0x0

    new-instance v4, Lcom/bantuxiaomi/net/b;

    invoke-direct {v4, p0, v0}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v4, v2, v3

    const/4 v0, 0x1

    new-instance v3, Lcom/bantuxiaomi/net/b;

    invoke-direct {v3, p2, v1}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v3, v2, v0

    return-object v2
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;)[Lcom/bantuxiaomi/net/b;
    .locals 3
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "value"    # Ljava/lang/String;

    .prologue
    .line 126
    const/4 v0, 0x1

    new-array v0, v0, [Lcom/bantuxiaomi/net/b;

    const/4 v1, 0x0

    new-instance v2, Lcom/bantuxiaomi/net/b;

    invoke-direct {v2, p0, p1}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    return-object v0
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Lcom/bantuxiaomi/net/b;
    .locals 3
    .param p0, "name1"    # Ljava/lang/String;
    .param p1, "value1"    # Ljava/lang/String;
    .param p2, "name2"    # Ljava/lang/String;
    .param p3, "value2"    # Ljava/lang/String;

    .prologue
    .line 134
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/bantuxiaomi/net/b;

    const/4 v1, 0x0

    new-instance v2, Lcom/bantuxiaomi/net/b;

    invoke-direct {v2, p0, p1}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x1

    new-instance v2, Lcom/bantuxiaomi/net/b;

    invoke-direct {v2, p2, p3}, Lcom/bantuxiaomi/net/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    return-object v0
.end method

.method private b()Ljava/lang/String;
    .locals 1

    .prologue
    .line 45
    iget-object v0, p0, Lcom/bantuxiaomi/net/b;->b:Ljava/lang/String;

    return-object v0
.end method

.method private static b([Lcom/bantuxiaomi/net/b;)Ljava/lang/String;
    .locals 5
    .param p0, "httpParams"    # [Lcom/bantuxiaomi/net/b;

    .prologue
    .line 184
    if-nez p0, :cond_0

    .line 185
    const-string v2, ""

    .line 200
    :goto_0
    return-object v2

    .line 187
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 188
    .local v0, "buf":Ljava/lang/StringBuffer;
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_1
    array-length v2, p0

    if-lt v1, v2, :cond_1

    .line 200
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 189
    :cond_1
    aget-object v2, p0, v1

    invoke-direct {v2}, Lcom/bantuxiaomi/net/b;->d()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 190
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "parameter ["

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v4, p0, v1

    iget-object v4, v4, Lcom/bantuxiaomi/net/b;->a:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "]should be text"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 192
    :cond_2
    if-eqz v1, :cond_3

    .line 193
    const-string v2, "&"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 196
    :cond_3
    :try_start_0
    aget-object v2, p0, v1

    iget-object v2, v2, Lcom/bantuxiaomi/net/b;->a:Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-static {v2, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, "="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    aget-object v3, p0, v1

    iget-object v3, v3, Lcom/bantuxiaomi/net/b;->b:Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-static {v3, v4}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 188
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :catch_0
    move-exception v2

    goto :goto_2
.end method

.method private c()Ljava/io/File;
    .locals 1

    .prologue
    .line 49
    iget-object v0, p0, Lcom/bantuxiaomi/net/b;->c:Ljava/io/File;

    return-object v0
.end method

.method private d()Z
    .locals 1

    .prologue
    .line 53
    iget-object v0, p0, Lcom/bantuxiaomi/net/b;->c:Ljava/io/File;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private e()Ljava/lang/String;
    .locals 5

    .prologue
    .line 66
    invoke-direct {p0}, Lcom/bantuxiaomi/net/b;->d()Z

    move-result v3

    if-nez v3, :cond_0

    .line 67
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "not a file"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 70
    :cond_0
    iget-object v3, p0, Lcom/bantuxiaomi/net/b;->c:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 71
    .local v1, "extensions":Ljava/lang/String;
    const-string v3, "."

    invoke-virtual {v1, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    .line 72
    .local v2, "index":I
    const/4 v3, -0x1

    if-eq v3, v2, :cond_6

    .line 74
    const-string v3, "."

    invoke-virtual {v1, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 77
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_4

    .line 78
    const-string v3, "gif"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 79
    const-string v0, "image/gif"

    .line 97
    .local v0, "contentType":Ljava/lang/String;
    :goto_0
    return-object v0

    .line 80
    .end local v0    # "contentType":Ljava/lang/String;
    :cond_1
    const-string v3, "png"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 81
    const-string v0, "image/png"

    .line 82
    .restart local v0    # "contentType":Ljava/lang/String;
    goto :goto_0

    .end local v0    # "contentType":Ljava/lang/String;
    :cond_2
    const-string v3, "jpg"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 83
    const-string v0, "image/jpeg"

    .line 84
    .restart local v0    # "contentType":Ljava/lang/String;
    goto :goto_0

    .line 85
    .end local v0    # "contentType":Ljava/lang/String;
    :cond_3
    const-string v0, "application/octet-stream"

    .line 87
    .restart local v0    # "contentType":Ljava/lang/String;
    goto :goto_0

    .end local v0    # "contentType":Ljava/lang/String;
    :cond_4
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_6

    .line 88
    const-string v3, "jpeg"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 89
    const-string v0, "image/jpeg"

    .line 90
    .restart local v0    # "contentType":Ljava/lang/String;
    goto :goto_0

    .line 91
    .end local v0    # "contentType":Ljava/lang/String;
    :cond_5
    const-string v0, "application/octet-stream"

    .line 93
    .restart local v0    # "contentType":Ljava/lang/String;
    goto :goto_0

    .line 94
    .end local v0    # "contentType":Ljava/lang/String;
    :cond_6
    const-string v0, "application/octet-stream"

    .restart local v0    # "contentType":Ljava/lang/String;
    goto :goto_0
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .locals 4
    .param p1, "o"    # Ljava/lang/Object;

    .prologue
    .line 175
    move-object v1, p1

    check-cast v1, Lcom/bantuxiaomi/net/b;

    .line 176
    .local v1, "that":Lcom/bantuxiaomi/net/b;
    iget-object v2, p0, Lcom/bantuxiaomi/net/b;->a:Ljava/lang/String;

    iget-object v3, v1, Lcom/bantuxiaomi/net/b;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    .line 177
    .local v0, "compared":I
    if-nez v0, :cond_0

    .line 178
    iget-object v2, p0, Lcom/bantuxiaomi/net/b;->b:Ljava/lang/String;

    iget-object v3, v1, Lcom/bantuxiaomi/net/b;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    .line 180
    :cond_0
    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 151
    if-nez p1, :cond_1

    .line 165
    :cond_0
    :goto_0
    return v1

    .line 154
    :cond_1
    if-ne p0, p1, :cond_2

    move v1, v2

    .line 155
    goto :goto_0

    .line 157
    :cond_2
    instance-of v3, p1, Lcom/bantuxiaomi/net/b;

    if-eqz v3, :cond_0

    move-object v0, p1

    .line 158
    check-cast v0, Lcom/bantuxiaomi/net/b;

    .line 160
    .local v0, "that":Lcom/bantuxiaomi/net/b;
    iget-object v3, p0, Lcom/bantuxiaomi/net/b;->c:Ljava/io/File;

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/bantuxiaomi/net/b;->c:Ljava/io/File;

    iget-object v4, v0, Lcom/bantuxiaomi/net/b;->c:Ljava/io/File;

    invoke-virtual {v3, v4}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 163
    :cond_3
    iget-object v3, p0, Lcom/bantuxiaomi/net/b;->a:Ljava/lang/String;

    iget-object v4, v0, Lcom/bantuxiaomi/net/b;->a:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/bantuxiaomi/net/b;->b:Ljava/lang/String;

    iget-object v4, v0, Lcom/bantuxiaomi/net/b;->b:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v1, v2

    goto :goto_0

    .line 160
    :cond_4
    iget-object v3, v0, Lcom/bantuxiaomi/net/b;->c:Ljava/io/File;

    if-eqz v3, :cond_3

    goto :goto_0
.end method

.method public final hashCode()I
    .locals 3

    .prologue
    .line 143
    iget-object v1, p0, Lcom/bantuxiaomi/net/b;->a:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v0

    .line 144
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/bantuxiaomi/net/b;->b:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int v0, v1, v2

    .line 145
    mul-int/lit8 v2, v0, 0x1f

    iget-object v1, p0, Lcom/bantuxiaomi/net/b;->c:Ljava/io/File;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bantuxiaomi/net/b;->c:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v1, v2

    .line 146
    return v1

    .line 145
    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    .prologue
    const/16 v2, 0x27

    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PostParameter{name=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bantuxiaomi/net/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", value=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/net/b;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", file="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/bantuxiaomi/net/b;->c:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
