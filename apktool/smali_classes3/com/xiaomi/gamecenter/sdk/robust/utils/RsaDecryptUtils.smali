.class public Lcom/xiaomi/gamecenter/sdk/robust/utils/RsaDecryptUtils;
.super Ljava/lang/Object;


# static fields
.field public static final KEY_ALGORITHM:Ljava/lang/String; = "RSA"

.field public static final MAX_DECRYPT_BLOCK:I = 0x100

.field public static final PUBLICK_KEY:Ljava/lang/String; = "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAygz/acLzRxXz8fDpyzt1\nGULlNCMphgYc4ZhB1h6IThN5cru2QvDb/hkyuIFhlozB13ll8kBXEEUwfFbd3iby\nlKKH04Z8c0Xan6G1K93+qNtQX12XFtC4xbItEqTlEXsoQb9BxlrlVEoVzGAfJVqH\ntssFuNYVGCjM86WWi45WPd3FefdMgfu3HyzayQDOM2mYh0RxXTf92VdE9Dpkpzf0\n5kbrbV7SVNSIAdZarPzfS4IzaKmxV0rjBlVj1JzbSJ/kBVvguLZvUseisoeI2YVw\nPGFGkw5jzVto6dvLf0933NkoVWM6yxPHLrBmJ3oczQHc/5OAGF8EzAgHXhmc2Cd/\nGQIDAQAB"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decryptPatchFile(Ljava/io/File;Ljava/io/File;)Ljava/nio/ByteBuffer;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const-string v0, "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAygz/acLzRxXz8fDpyzt1\nGULlNCMphgYc4ZhB1h6IThN5cru2QvDb/hkyuIFhlozB13ll8kBXEEUwfFbd3iby\nlKKH04Z8c0Xan6G1K93+qNtQX12XFtC4xbItEqTlEXsoQb9BxlrlVEoVzGAfJVqH\ntssFuNYVGCjM86WWi45WPd3FefdMgfu3HyzayQDOM2mYh0RxXTf92VdE9Dpkpzf0\n5kbrbV7SVNSIAdZarPzfS4IzaKmxV0rjBlVj1JzbSJ/kBVvguLZvUseisoeI2YVw\nPGFGkw5jzVto6dvLf0933NkoVWM6yxPHLrBmJ3oczQHc/5OAGF8EzAgHXhmc2Cd/\nGQIDAQAB"

    invoke-static {v0}, Lcom/xiaomi/gamecenter/sdk/robust/utils/RsaDecryptUtils;->getCipher(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    if-eqz p1, :cond_0

    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    :goto_0
    const/16 v2, 0x100

    new-array v2, v2, [B

    :goto_1
    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    const/4 v4, 0x0

    :try_start_0
    invoke-virtual {v0, v2, v4, v3}, Ljavax/crypto/Cipher;->doFinal([BII)[B

    move-result-object v3

    array-length v5, v3

    invoke-virtual {p0, v3, v4, v5}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v3

    invoke-virtual {v3}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    instance-of v0, p0, Ljava/io/ByteArrayOutputStream;

    if-eqz v0, :cond_2

    check-cast p0, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0

    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "decrypted file size "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "RobustCallBack"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private static getCipher(Ljava/lang/String;)Ljavax/crypto/Cipher;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/NoSuchAlgorithmException;,
            Ljava/security/spec/InvalidKeySpecException;,
            Ljavax/crypto/NoSuchPaddingException;,
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    invoke-static {p0}, Lcom/xiaomi/gamecenter/sdk/robust/utils/Base64Utils;->decode(Ljava/lang/String;)[B

    move-result-object p0

    new-instance v0, Ljava/security/spec/X509EncodedKeySpec;

    invoke-direct {v0, p0}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    const-string p0, "RSA"

    invoke-static {p0}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p0

    const-string v0, "RSA/ECB/PKCS1PADDING"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    return-object v0
.end method
