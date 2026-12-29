###### Class com.dofamine.oxide.VipAccess (com.dofamine.oxide.VipAccess)
.class final Lcom/dofamine/oxide/VipAccess;
.super Ljava/lang/Object;
.source "VipAccess.java"


# static fields
.field static final CHANNEL:Ljava/lang/String; = "https://t.me/fyxod_cpp"

.field private static final DEVICE:Ljava/lang/String; = "DofaminePanelDeviceV1"

.field private static final ENDPOINT:Ljava/lang/String; = "https://p1084164.ihc.xyz/connect"

.field private static final LOCK:Ljava/lang/Object;

.field private static final START_LOCK:Ljava/lang/Object;

.field private static final STATE:Ljava/lang/String; = "DofaminePanelStorageV1"

.field private static scheduled:Z

.field private static volatile trusted:Z

.field private static volatile trustedAt:J


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 25
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/dofamine/oxide/VipAccess;->LOCK:Ljava/lang/Object;

    .line 26
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/dofamine/oxide/VipAccess;->START_LOCK:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 10

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/dofamine/oxide/VipAccess;->context:Landroid/content/Context;

    sget-object p1, Lcom/dofamine/oxide/VipAccess;->START_LOCK:Ljava/lang/Object;

    monitor-enter p1

    :try_start_c
    sget-boolean v0, Lcom/dofamine/oxide/VipAccess;->scheduled:Z

    if-nez v0, :cond_2a

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dofamine/oxide/VipAccess;->scheduled:Z

    new-instance v0, Lcom/dofamine/oxide/VipAccess$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/dofamine/oxide/VipAccess$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v1

    new-instance v2, Lcom/dofamine/oxide/VipAccess$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/dofamine/oxide/VipAccess$$ExternalSyntheticLambda1;-><init>(Lcom/dofamine/oxide/VipAccess;)V

    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x1

    const-wide/16 v5, 0x3c

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    :cond_2a
    monitor-exit p1

    return-void

    :catchall_2c
    move-exception v0

    monitor-exit p1
    :try_end_2e
    .catchall {:try_start_c .. :try_end_2e} :catchall_2c

    throw v0
.end method

.method static atomic(Ljava/io/File;[B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    const-string v0, ".tmp"

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const-string v2, "panel-"

    invoke-static {v2, v0, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    :try_start_d
    invoke-virtual {v0, v1, v1}, Ljava/io/File;->setReadable(ZZ)Z

    invoke-virtual {v0, v1, v1}, Ljava/io/File;->setWritable(ZZ)Z

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Ljava/io/File;->setReadable(ZZ)Z

    move-result v2

    if-eqz v2, :cond_4e

    invoke-virtual {v0, v1, v1}, Ljava/io/File;->setWritable(ZZ)Z

    move-result v1

    if-eqz v1, :cond_4e

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_25
    .catchall {:try_start_d .. :try_end_25} :catchall_56

    :try_start_25
    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V
    :try_end_2f
    .catchall {:try_start_25 .. :try_end_2f} :catchall_44

    :try_start_2f
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v0, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0
    :try_end_36
    .catchall {:try_start_2f .. :try_end_36} :catchall_56

    if-eqz p0, :cond_3c

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-void

    :cond_3c
    :try_start_3c
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0434\u043e\u043f\u0443\u0441\u043a."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_43
    throw p0
    :try_end_44
    .catchall {:try_start_3c .. :try_end_44} :catchall_56

    :catchall_44
    move-exception p0

    :try_start_45
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_48
    .catchall {:try_start_45 .. :try_end_48} :catchall_49

    goto :goto_43

    :catchall_49
    move-exception p1

    :try_start_4a
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_43

    :cond_4e
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u0449\u0438\u0442\u0438\u0442\u044c \u0444\u0430\u0439\u043b \u0434\u043e\u043f\u0443\u0441\u043a\u0430."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_55
    .catchall {:try_start_4a .. :try_end_55} :catchall_56

    goto :goto_43

    :catchall_56
    move-exception p0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    throw p0
.end method

.method private expectedDevice(Ljava/security/KeyStore;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 39
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/VipAccess;->serial(Ljava/security/KeyStore;)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p1

    invoke-static {p1}, Lcom/dofamine/oxide/VipAccess;->hex([B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private hash(Ljava/io/File;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 41
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_5
    const-string p1, "SHA-512"

    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    const/16 v1, 0x4000

    new-array v1, v1, [B

    :goto_f
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1b

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3, v2}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_f

    :cond_1b
    invoke-virtual {p1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    invoke-static {p1}, Lcom/dofamine/oxide/VipAccess;->hex([B)Ljava/lang/String;

    move-result-object p1
    :try_end_23
    .catchall {:try_start_5 .. :try_end_23} :catchall_27

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-object p1

    :catchall_27
    move-exception p1

    :try_start_28
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_2c

    goto :goto_30

    :catchall_2c
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_30
    throw p1
.end method

.method private static hex([B)Ljava/lang/String;
    .registers 7

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_23

    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%02x"

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_23
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private keys()Ljava/security/KeyStore;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    const-string v0, "AndroidKeyStore"

    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 35
    const-string v2, "DofaminePanelDeviceV1"

    invoke-virtual {v1, v2}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3e

    const-string v3, "EC"

    invoke-static {v3, v0}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    move-result-object v3

    new-instance v4, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    const/16 v5, 0xc

    invoke-direct {v4, v2, v5}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    new-instance v2, Ljava/security/spec/ECGenParameterSpec;

    const-string v5, "secp256r1"

    invoke-direct {v2, v5}, Ljava/security/spec/ECGenParameterSpec;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setAlgorithmParameterSpec(Ljava/security/spec/AlgorithmParameterSpec;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    const-string v4, "SHA-256"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setDigests([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/security/KeyPairGenerator;->initialize(Ljava/security/spec/AlgorithmParameterSpec;)V

    invoke-virtual {v3}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    .line 36
    :cond_3e
    const-string v2, "DofaminePanelStorageV1"

    invoke-virtual {v1, v2}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_70

    const-string v3, "AES"

    invoke-static {v3, v0}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/KeyGenerator;

    move-result-object v0

    new-instance v3, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    const/4 v4, 0x3

    invoke-direct {v3, v2, v4}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    const-string v2, "GCM"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setBlockModes([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    const-string v3, "NoPadding"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setEncryptionPaddings([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljavax/crypto/KeyGenerator;->init(Ljava/security/spec/AlgorithmParameterSpec;)V

    invoke-virtual {v0}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    :cond_70
    return-object v1
.end method

.method static synthetic lambda$new$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 30
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "dofamine-license-renew"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method private loadKey(Ljava/security/KeyStore;)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Lcom/dofamine/oxide/VipAccess;->stateFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_d

    const-string p1, ""

    return-object p1

    :cond_d
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {p0}, Lcom/dofamine/oxide/VipAccess;->stateFile()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/16 v1, 0x400

    :try_start_18
    invoke-static {v0, v1}, Lcom/dofamine/oxide/ConfigDocument;->bounded(Ljava/io/InputStream;I)[B

    move-result-object v1
    :try_end_1c
    .catchall {:try_start_18 .. :try_end_1c} :catchall_5e

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    array-length v0, v1

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_56

    const-string v0, "AES/GCM/NoPadding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    const/4 v2, 0x0

    const-string v3, "DofaminePanelStorageV1"

    invoke-virtual {p1, v3, v2}, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;

    move-result-object p1

    new-instance v2, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v4, 0x80

    const/4 v5, 0x0

    const/16 v6, 0xc

    invoke-direct {v2, v4, v1, v5, v6}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[BII)V

    const/4 v4, 0x2

    invoke-virtual {v0, v4, p1, v2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    sget-object p1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v3, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljavax/crypto/Cipher;->updateAAD([B)V

    new-instance p1, Ljava/lang/String;

    array-length v2, v1

    sub-int/2addr v2, v6

    invoke-virtual {v0, v1, v6, v2}, Ljavax/crypto/Cipher;->doFinal([BII)[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p1

    :cond_56
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u041f\u043e\u0432\u0440\u0435\u0436\u0434\u0435\u043d\u043e \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u043a\u043b\u044e\u0447\u0430."

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_5e
    move-exception p1

    :try_start_5f
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_62
    .catchall {:try_start_5f .. :try_end_62} :catchall_63

    goto :goto_67

    :catchall_63
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_67
    throw p1
.end method

.method private localAccess()Z
    .registers 4

    new-instance v0, Lcom/dofamine/oxide/KeyAccess;

    iget-object v1, p0, Lcom/dofamine/oxide/VipAccess;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/dofamine/oxide/KeyAccess;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/dofamine/oxide/KeyAccess;->hasAccess()Z

    move-result v0

    if-nez v0, :cond_f

    const/4 v0, 0x0

    return v0

    :cond_f
    iget-object v0, p0, Lcom/dofamine/oxide/VipAccess;->context:Landroid/content/Context;

    const-string v1, "fyxod_local_vip_v1"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "active"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private networkError(Ljava/lang/Exception;)Ljava/io/IOException;
    .registers 4

    .line 49
    new-instance v0, Ljava/io/IOException;

    invoke-direct {p0}, Lcom/dofamine/oxide/VipAccess;->vpnActive()Z

    move-result v1

    if-eqz v1, :cond_b

    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u043a\u043b\u044e\u0447. \u041e\u0431\u043d\u0430\u0440\u0443\u0436\u0435\u043d VPN: \u0432\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435 VPN \u0438 \u043f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0435 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0443."

    goto :goto_d

    :cond_b
    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u0432\u044f\u0437\u0430\u0442\u044c\u0441\u044f \u0441 \u043f\u0430\u043d\u0435\u043b\u044c\u044e. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442; \u0435\u0441\u043b\u0438 \u0432\u043a\u043b\u044e\u0447\u0451\u043d VPN, \u0432\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0435\u0433\u043e \u0438 \u043f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0435. \u042d\u0442\u043e \u043d\u0435 \u043e\u0437\u043d\u0430\u0447\u0430\u0435\u0442, \u0447\u0442\u043e \u043a\u043b\u044e\u0447 \u043d\u0435\u0432\u0435\u0440\u043d\u044b\u0439."

    :goto_d
    invoke-direct {v0, v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method private request(Ljava/security/KeyStore;Ljava/lang/String;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 53
    const-string v0, "\n"

    const-string v1, "DofaminePanelDeviceV1"

    const-string v2, "af4f85158fef99d2a7a13fcba95ac35dcda3cd33bc1305e982fc76e93d84544c7333ec3c33a4547de6bb9c7dbf8773d8b443245911452c97c51e0533f24af061"

    const-string v3, "UTF-8"

    invoke-direct {p0}, Lcom/dofamine/oxide/VipAccess;->trustedBuild()Z

    move-result v4

    if-eqz v4, :cond_26b

    .line 54
    nop

    .line 56
    const/4 v4, 0x0

    :try_start_10
    new-instance v5, Ljava/net/URL;

    const-string v6, "https://p1084164.ihc.xyz/connect"

    invoke-direct {v5, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v5

    check-cast v5, Ljavax/net/ssl/HttpsURLConnection;
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_1d} :catch_25f
    .catchall {:try_start_10 .. :try_end_1d} :catchall_25d

    const/4 v6, 0x0

    :try_start_1e
    invoke-virtual {v5, v6}, Ljavax/net/ssl/HttpsURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v7, 0x2ee0

    invoke-virtual {v5, v7}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v5, v7}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    const-string v7, "POST"

    invoke-virtual {v5, v7}, Ljavax/net/ssl/HttpsURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v7, "Content-Type"

    const-string v8, "application/x-www-form-urlencoded; charset=UTF-8"

    invoke-virtual {v5, v7, v8}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v7, "Accept"

    const-string v8, "application/json"

    invoke-virtual {v5, v7, v8}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v7, "User-Agent"

    const-string v8, "DofamineOxide/0.122 Android"

    invoke-virtual {v5, v7, v8}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x1

    invoke-virtual {v5, v7}, Ljavax/net/ssl/HttpsURLConnection;->setDoOutput(Z)V

    .line 57
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "game=OXIDE&user_key="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {p2, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "&serial="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/VipAccess;->serial(Ljava/security/KeyStore;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "&build="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 58
    invoke-virtual {p1, v1}, Ljava/security/KeyStore;->getCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;

    move-result-object v8

    invoke-virtual {v8}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v8

    invoke-interface {v8}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object v8

    const-string v9, "SHA256withECDSA"

    invoke-static {v9}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v9

    invoke-virtual {p1, v1, v4}, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;

    move-result-object v1

    check-cast v1, Ljava/security/PrivateKey;

    invoke-virtual {v9, v1}, Ljava/security/Signature;->initSign(Ljava/security/PrivateKey;)V

    .line 59
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DofamineDeviceMigration 2\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "SHA-256"

    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v4

    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v10}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p2

    invoke-static {p2}, Lcom/dofamine/oxide/VipAccess;->hex([B)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/VipAccess;->serial(Ljava/security/KeyStore;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-virtual {v9, p2}, Ljava/security/Signature;->update([B)V

    .line 60
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "&legacy_public="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const/4 v0, 0x2

    invoke-static {v8, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "&legacy_signature="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {v9}, Ljava/security/Signature;->sign()[B

    move-result-object v1

    invoke-static {v1, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 62
    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    array-length v1, p2

    invoke-virtual {v5, v1}, Ljavax/net/ssl/HttpsURLConnection;->setFixedLengthStreamingMode(I)V

    invoke-virtual {v5}, Ljavax/net/ssl/HttpsURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1
    :try_end_115
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_115} :catch_25a
    .catchall {:try_start_1e .. :try_end_115} :catchall_257

    :try_start_115
    invoke-virtual {v1, p2}, Ljava/io/OutputStream;->write([B)V
    :try_end_118
    .catchall {:try_start_115 .. :try_end_118} :catchall_24b

    if-eqz v1, :cond_11d

    :try_start_11a
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    :cond_11d
    invoke-virtual {v5}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result p2

    const/16 v1, 0x190

    if-ge p2, v1, :cond_12a

    invoke-virtual {v5}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    goto :goto_12e

    :cond_12a
    invoke-virtual {v5}, Ljavax/net/ssl/HttpsURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v3
    :try_end_12e
    .catch Ljava/io/IOException; {:try_start_11a .. :try_end_12e} :catch_25a
    .catchall {:try_start_11a .. :try_end_12e} :catchall_257

    :goto_12e
    if-eqz v3, :cond_243

    :try_start_130
    new-instance v4, Ljava/lang/String;

    const v7, 0x8000

    invoke-static {v3, v7}, Lcom/dofamine/oxide/ConfigDocument;->bounded(Ljava/io/InputStream;I)[B

    move-result-object v7

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v7, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_13e
    .catchall {:try_start_130 .. :try_end_13e} :catchall_237

    if-eqz v3, :cond_143

    :try_start_140
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_143
    .catch Ljava/io/IOException; {:try_start_140 .. :try_end_143} :catch_25a
    .catchall {:try_start_140 .. :try_end_143} :catchall_257

    .line 63
    :cond_143
    if-eqz v5, :cond_148

    invoke-virtual {v5}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 64
    :cond_148
    :try_start_148
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_14d
    .catch Lorg/json/JSONException; {:try_start_148 .. :try_end_14d} :catch_231

    .line 65
    const-string v4, "status"

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    const-string v5, ""

    if-eqz v4, :cond_1bd

    const/16 v4, 0xc8

    if-eq p2, v4, :cond_15c

    goto :goto_1bd

    .line 66
    :cond_15c
    const-string p2, "data"

    invoke-virtual {v3, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    if-nez p2, :cond_165

    goto :goto_16b

    :cond_165
    const-string v1, "native_receipt"

    invoke-virtual {p2, v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_16b
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1b5

    .line 67
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/VipAccess;->expectedDevice(Ljava/security/KeyStore;)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v6, 0x3e8

    div-long/2addr v3, v6

    invoke-static {v5, p1, v2, v3, v4}, Lcom/dofamine/oxide/LicenseBridge;->panelStatus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)I

    move-result p1

    .line 68
    if-eqz p1, :cond_1a7

    new-instance p2, Ljava/io/IOException;

    if-eq p1, v0, :cond_1a1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_19e

    const/4 v0, 0x4

    if-eq p1, v0, :cond_19b

    const/4 v0, 0x5

    if-eq p1, v0, :cond_198

    const/4 v0, 0x6

    if-ne p1, v0, :cond_195

    const-string p1, "VIP: \u0434\u043e\u043f\u0443\u0441\u043a \u0443\u0436\u0435 \u0438\u0441\u0442\u0451\u043a \u043f\u043e \u0447\u0430\u0441\u0430\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 (P6). \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0430\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435 \u0432\u0440\u0435\u043c\u044f \u0438 \u043f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0435."

    goto :goto_1a3

    :cond_195
    const-string p1, "VIP: \u043d\u0435\u0432\u0435\u0440\u043d\u044b\u0439 \u0444\u043e\u0440\u043c\u0430\u0442 \u043e\u0442\u0432\u0435\u0442\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0430 (P1)."

    goto :goto_1a3

    :cond_198
    const-string p1, "VIP: \u0447\u0430\u0441\u044b \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u043e\u0442\u0441\u0442\u0430\u044e\u0442 \u043e\u0442 \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u0431\u043e\u043b\u0435\u0435 \u0447\u0435\u043c \u043d\u0430 30 \u0441\u0435\u043a\u0443\u043d\u0434 (P5). \u0412\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0430\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435 \u0432\u0440\u0435\u043c\u044f."

    goto :goto_1a3

    :cond_19b
    const-string p1, "VIP: \u0434\u043e\u043f\u0443\u0441\u043a \u0432\u044b\u0434\u0430\u043d \u0434\u0440\u0443\u0433\u043e\u0439 \u0441\u0431\u043e\u0440\u043a\u0435 (P4)."

    goto :goto_1a3

    :cond_19e
    const-string p1, "VIP: \u0434\u043e\u043f\u0443\u0441\u043a \u0432\u044b\u0434\u0430\u043d \u0434\u0440\u0443\u0433\u043e\u043c\u0443 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0443 (P3)."

    goto :goto_1a3

    :cond_1a1
    const-string p1, "VIP: \u043f\u043e\u0434\u043f\u0438\u0441\u044c \u043e\u0442\u0432\u0435\u0442\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u043d\u0435\u0432\u0435\u0440\u043d\u0430 (P2)."

    :goto_1a3
    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 69
    :cond_1a7
    invoke-virtual {p0}, Lcom/dofamine/oxide/VipAccess;->file()Ljava/io/File;

    move-result-object p1

    sget-object p2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v5, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-static {p1, p2}, Lcom/dofamine/oxide/VipAccess;->atomic(Ljava/io/File;[B)V

    .line 70
    return-void

    .line 66
    :cond_1b5
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u041f\u0430\u043d\u0435\u043b\u044c \u0435\u0449\u0451 \u043d\u0435 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0435\u0442 \u044d\u0442\u0443 \u0441\u0431\u043e\u0440\u043a\u0443. \u0422\u0440\u0435\u0431\u0443\u0435\u0442\u0441\u044f \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 API."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 65
    :cond_1bd
    :goto_1bd
    const-string p1, "reason"

    invoke-virtual {v3, p1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x193

    if-eq p2, v0, :cond_1e7

    if-ne p2, v1, :cond_1ca

    goto :goto_1e7

    :cond_1ca
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HTTP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/VipAccess;->networkError(Ljava/lang/Exception;)Ljava/io/IOException;

    move-result-object p1

    throw p1

    :cond_1e7
    :goto_1e7
    invoke-virtual {p0}, Lcom/dofamine/oxide/VipAccess;->file()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    new-instance p2, Ljava/io/IOException;

    const-string v0, "EXPIRED KEY"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22b

    const-string v0, "MAX DEVICE REACHED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_228

    const-string v0, "USER BLOCKED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_225

    const-string v0, "\u0437\u0430\u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u0430\u043d"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_211

    goto :goto_225

    :cond_211
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041f\u0430\u043d\u0435\u043b\u044c \u043e\u0442\u043a\u043b\u043e\u043d\u0438\u043b\u0430 \u043a\u043b\u044e\u0447: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_22d

    :cond_225
    :goto_225
    const-string p1, "\u041a\u043b\u044e\u0447 \u0438\u043b\u0438 \u0440\u0435\u0441\u0435\u043b\u043b\u0435\u0440 \u0437\u0430\u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u0430\u043d."

    goto :goto_22d

    :cond_228
    const-string p1, "\u0414\u043e\u0441\u0442\u0438\u0433\u043d\u0443\u0442 \u043b\u0438\u043c\u0438\u0442 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432 \u043a\u043b\u044e\u0447\u0430. \u0415\u0441\u043b\u0438 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u0431\u044b\u043b\u043e \u0443\u0434\u0430\u043b\u0435\u043d\u043e \u0434\u043e \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u043f\u0440\u0438\u0432\u044f\u0437\u043a\u0438, \u043f\u043e\u043f\u0440\u043e\u0441\u0438\u0442\u0435 \u0432\u043b\u0430\u0434\u0435\u043b\u044c\u0446\u0430 \u043f\u0430\u043d\u0435\u043b\u0438 \u043e\u0434\u0438\u043d \u0440\u0430\u0437 \u0441\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430 \u043a\u043b\u044e\u0447\u0430."

    goto :goto_22d

    :cond_22b
    const-string p1, "\u0421\u0440\u043e\u043a \u043a\u043b\u044e\u0447\u0430 \u0438\u0441\u0442\u0451\u043a."

    :goto_22d
    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 64
    :catch_231
    move-exception p1

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/VipAccess;->networkError(Ljava/lang/Exception;)Ljava/io/IOException;

    move-result-object p1

    throw p1

    .line 62
    :catchall_237
    move-exception p1

    if-eqz v3, :cond_242

    :try_start_23a
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_23d
    .catchall {:try_start_23a .. :try_end_23d} :catchall_23e

    goto :goto_242

    :catchall_23e
    move-exception p2

    :try_start_23f
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_242
    :goto_242
    throw p1

    :cond_243
    new-instance p1, Ljava/io/IOException;

    const-string p2, "No response"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_24a
    .catch Ljava/io/IOException; {:try_start_23f .. :try_end_24a} :catch_25a
    .catchall {:try_start_23f .. :try_end_24a} :catchall_257

    goto :goto_242

    :catchall_24b
    move-exception p1

    if-eqz v1, :cond_242

    :try_start_24e
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_251
    .catchall {:try_start_24e .. :try_end_251} :catchall_252

    goto :goto_242

    :catchall_252
    move-exception p2

    :try_start_253
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
    :try_end_256
    .catch Ljava/io/IOException; {:try_start_253 .. :try_end_256} :catch_25a
    .catchall {:try_start_253 .. :try_end_256} :catchall_257

    goto :goto_242

    .line 63
    :catchall_257
    move-exception p1

    move-object v4, v5

    goto :goto_265

    :catch_25a
    move-exception p1

    move-object v4, v5

    goto :goto_260

    :catchall_25d
    move-exception p1

    goto :goto_265

    :catch_25f
    move-exception p1

    :goto_260
    :try_start_260
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/VipAccess;->networkError(Ljava/lang/Exception;)Ljava/io/IOException;

    move-result-object p1

    throw p1
    :try_end_265
    .catchall {:try_start_260 .. :try_end_265} :catchall_25d

    :goto_265
    if-eqz v4, :cond_26a

    invoke-virtual {v4}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    :cond_26a
    throw p1

    .line 53
    :cond_26b
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u041f\u043e\u0434\u043f\u0438\u0441\u044c APK \u0438\u043b\u0438 \u0446\u0435\u043b\u043e\u0441\u0442\u043d\u043e\u0441\u0442\u044c \u043c\u043e\u0434\u0443\u043b\u0435\u0439 \u043d\u0435 \u0441\u043e\u0432\u043f\u0430\u0434\u0430\u0435\u0442. \u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u043e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u044c\u043d\u0443\u044e \u0441\u0431\u043e\u0440\u043a\u0443."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private saveKey(Ljava/security/KeyStore;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 47
    const-string v0, "AES/GCM/NoPadding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "DofaminePanelStorageV1"

    invoke-virtual {p1, v2, v1}, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    sget-object p1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v2, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljavax/crypto/Cipher;->updateAAD([B)V

    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-virtual {v0}, Ljavax/crypto/Cipher;->getIV()[B

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-virtual {v0, p2}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    invoke-direct {p0}, Lcom/dofamine/oxide/VipAccess;->stateFile()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    invoke-static {p2, p1}, Lcom/dofamine/oxide/VipAccess;->atomic(Ljava/io/File;[B)V

    return-void
.end method

.method private serial(Ljava/security/KeyStore;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 38
    iget-object p1, p0, Lcom/dofamine/oxide/VipAccess;->context:Landroid/content/Context;

    invoke-static {p1}, Lcom/dofamine/oxide/StableDeviceIdentity;->read(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private stateFile()Ljava/io/File;
    .registers 4

    .line 32
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/dofamine/oxide/VipAccess;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "panel-key-state-v1"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private trustedBuild()Z
    .registers 9

    .line 42
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/dofamine/oxide/VipAccess;->trustedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7530

    cmp-long v2, v2, v4

    if-gez v2, :cond_19

    sget-wide v2, Lcom/dofamine/oxide/VipAccess;->trustedAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_19

    :goto_16
    sget-boolean v0, Lcom/dofamine/oxide/VipAccess;->trusted:Z

    return v0

    :cond_19
    const/4 v2, 0x0

    :try_start_1a
    iget-object v3, p0, Lcom/dofamine/oxide/VipAccess;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    iget-object v4, p0, Lcom/dofamine/oxide/VipAccess;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x40

    invoke-virtual {v3, v4, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    iget-object v4, v3, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    if-eqz v4, :cond_97

    iget-object v4, v3, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length v4, v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_97

    const-string v4, "428b549823a4f3010218b270db81b8dea32f9115edcf58898a38839826ed3a5ece86fe792c4e0db47aab7c940e3968220bb16dfcca36052070d6e6ab2c482b96"

    const-string v6, "SHA-512"

    invoke-static {v6}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v6

    iget-object v3, v3, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v3

    invoke-static {v3}, Lcom/dofamine/oxide/VipAccess;->hex([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_97

    const-string v3, "af4f85158fef99d2a7a13fcba95ac35dcda3cd33bc1305e982fc76e93d84544c7333ec3c33a4547de6bb9c7dbf8773d8b443245911452c97c51e0533f24af061"

    new-instance v4, Ljava/io/File;

    iget-object v6, p0, Lcom/dofamine/oxide/VipAccess;->context:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    iget-object v6, v6, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v7, "libdofamine_exec.so"

    invoke-direct {v4, v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v4}, Lcom/dofamine/oxide/VipAccess;->hash(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_97

    const-string v3, "2e6b6ae892d2865770d0607261968dd90998d38e2371a13f38f12456ddcb5a8f1f935bc2e151ac9148126b35e3c3f909a18bdd975613dd4bc8ca06cd712d8119"

    new-instance v4, Ljava/io/File;

    iget-object v6, p0, Lcom/dofamine/oxide/VipAccess;->context:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    iget-object v6, v6, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v7, "libdofamine_license.so"

    invoke-direct {v4, v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v4}, Lcom/dofamine/oxide/VipAccess;->hash(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_97

    iget-object v3, p0, Lcom/dofamine/oxide/VipAccess;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v3, v3, 0x2

    if-nez v3, :cond_97

    goto :goto_98

    :cond_97
    move v5, v2

    :goto_98
    sput-boolean v5, Lcom/dofamine/oxide/VipAccess;->trusted:Z
    :try_end_9a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_9a} :catch_9b

    goto :goto_9e

    :catch_9b
    move-exception v3

    sput-boolean v2, Lcom/dofamine/oxide/VipAccess;->trusted:Z

    :goto_9e
    sput-wide v0, Lcom/dofamine/oxide/VipAccess;->trustedAt:J

    goto/16 :goto_16
.end method

.method private vpnActive()Z
    .registers 8

    .line 48
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/dofamine/oxide/VipAccess;->context:Landroid/content/Context;

    const-class v2, Landroid/net/ConnectivityManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v2

    array-length v3, v2

    move v4, v0

    :goto_11
    if-ge v4, v3, :cond_28

    aget-object v5, v2, v4

    invoke-virtual {v1, v5}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v5

    if-eqz v5, :cond_24

    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v5
    :try_end_20
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_20} :catch_27

    if-eqz v5, :cond_24

    const/4 v0, 0x1

    return v0

    :cond_24
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    :catch_27
    move-exception v1

    :cond_28
    return v0
.end method


# virtual methods
.method activate(Ljava/lang/String;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_40

    invoke-static {p1}, Lcom/dofamine/oxide/KeyAccess;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_40

    new-instance v0, Lcom/dofamine/oxide/KeyAccess;

    iget-object v1, p0, Lcom/dofamine/oxide/VipAccess;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/dofamine/oxide/KeyAccess;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/dofamine/oxide/KeyAccess;->hasAccess()Z

    move-result v0

    if-nez v0, :cond_1d

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Local access required."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1d
    iget-object v0, p0, Lcom/dofamine/oxide/VipAccess;->context:Landroid/content/Context;

    const-string v1, "fyxod_local_vip_v1"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "active"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    if-nez v0, :cond_3f

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Could not save VIP key"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3f
    return v2

    .line 50
    :cond_40
    iget-object v0, p0, Lcom/dofamine/oxide/VipAccess;->context:Landroid/content/Context;

    const-string v1, "fyxod_local_vip_v1"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "active"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    sget-object v0, Lcom/dofamine/oxide/VipAccess;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_59
    invoke-direct {p0}, Lcom/dofamine/oxide/VipAccess;->keys()Ljava/security/KeyStore;

    move-result-object v1

    if-nez p1, :cond_62

    const-string p1, ""

    goto :goto_66

    :cond_62
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_66
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_70

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/VipAccess;->loadKey(Ljava/security/KeyStore;)Ljava/lang/String;

    move-result-object p1

    :cond_70
    invoke-static {p1}, Lcom/dofamine/oxide/LicenseKey;->valid(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7f

    invoke-direct {p0, v1, p1}, Lcom/dofamine/oxide/VipAccess;->request(Ljava/security/KeyStore;Ljava/lang/String;)V

    invoke-direct {p0, v1, p1}, Lcom/dofamine/oxide/VipAccess;->saveKey(Ljava/security/KeyStore;Ljava/lang/String;)V
    :try_end_7c
    .catch Ljava/io/IOException; {:try_start_59 .. :try_end_7c} :catch_92
    .catch Ljava/lang/Exception; {:try_start_59 .. :try_end_7c} :catch_89
    .catchall {:try_start_59 .. :try_end_7c} :catchall_87

    :try_start_7c
    monitor-exit v0
    :try_end_7d
    .catchall {:try_start_7c .. :try_end_7d} :catchall_87

    const/4 p1, 0x1

    return p1

    :cond_7f
    :try_start_7f
    new-instance p1, Ljava/io/IOException;

    const-string v1, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u0432\u0430\u0448 VIP \u043a\u043b\u044e\u0447."

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_87
    .catch Ljava/io/IOException; {:try_start_7f .. :try_end_87} :catch_92
    .catch Ljava/lang/Exception; {:try_start_7f .. :try_end_87} :catch_89
    .catchall {:try_start_7f .. :try_end_87} :catchall_87

    :catchall_87
    move-exception p1

    goto :goto_94

    :catch_89
    move-exception p1

    :try_start_8a
    new-instance v1, Ljava/io/IOException;

    const-string v2, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u0449\u0438\u0442\u0438\u0442\u044c \u043a\u043b\u044e\u0447 \u043d\u0430 \u044d\u0442\u043e\u0439 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0435."

    invoke-direct {v1, v2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_92
    move-exception p1

    throw p1

    :goto_94
    monitor-exit v0
    :try_end_95
    .catchall {:try_start_8a .. :try_end_95} :catchall_87

    throw p1
.end method

.method file()Ljava/io/File;
    .registers 4

    .line 31
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/dofamine/oxide/VipAccess;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "access-v1.vip"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method hasAccess()Z
    .registers 9

    new-instance v0, Lcom/dofamine/oxide/KeyAccess;

    iget-object v1, p0, Lcom/dofamine/oxide/VipAccess;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/dofamine/oxide/KeyAccess;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/dofamine/oxide/KeyAccess;->hasAccess()Z

    move-result v0

    if-nez v0, :cond_f

    const/4 v0, 0x0

    return v0

    :cond_f
    invoke-direct {p0}, Lcom/dofamine/oxide/VipAccess;->localAccess()Z

    move-result v0

    if-eqz v0, :cond_16

    return v0

    .line 43
    :cond_16
    const/4 v0, 0x0

    :try_start_17
    invoke-virtual {p0}, Lcom/dofamine/oxide/VipAccess;->file()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_6f

    invoke-virtual {p0}, Lcom/dofamine/oxide/VipAccess;->file()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x800

    cmp-long v1, v1, v3

    if-gtz v1, :cond_6f

    invoke-direct {p0}, Lcom/dofamine/oxide/VipAccess;->trustedBuild()Z

    move-result v1

    if-eqz v1, :cond_6f

    invoke-static {}, Lcom/dofamine/oxide/LicenseBridge;->available()Z

    move-result v1

    if-nez v1, :cond_3c

    goto :goto_6f

    :cond_3c
    new-instance v1, Ljava/lang/String;

    invoke-virtual {p0}, Lcom/dofamine/oxide/VipAccess;->file()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x800

    if-gt v2, v3, :cond_6f

    invoke-direct {p0}, Lcom/dofamine/oxide/VipAccess;->keys()Ljava/security/KeyStore;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/VipAccess;->expectedDevice(Ljava/security/KeyStore;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "af4f85158fef99d2a7a13fcba95ac35dcda3cd33bc1305e982fc76e93d84544c7333ec3c33a4547de6bb9c7dbf8773d8b443245911452c97c51e0533f24af061"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    invoke-static {v1, v2, v3, v4, v5}, Lcom/dofamine/oxide/LicenseBridge;->panelCheck(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v1
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_6c} :catch_70

    if-eqz v1, :cond_6f

    const/4 v0, 0x1

    :cond_6f
    :goto_6f
    return v0

    :catch_70
    move-exception v1

    return v0
.end method

.method synthetic lambda$new$1$com-dofamine-oxide-VipAccess()V
    .registers 2

    .line 30
    :try_start_0
    invoke-direct {p0}, Lcom/dofamine/oxide/VipAccess;->stateFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lcom/dofamine/oxide/VipAccess;->prepare()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_d} :catch_e

    goto :goto_f

    :catch_e
    move-exception v0

    :cond_f
    :goto_f
    return-void
.end method

.method openChannelOnce(Ljava/lang/Runnable;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    const/4 p1, 0x0

    return p1
.end method

.method prepare()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/dofamine/oxide/KeyAccess;

    iget-object v1, p0, Lcom/dofamine/oxide/VipAccess;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/dofamine/oxide/KeyAccess;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/dofamine/oxide/KeyAccess;->hasAccess()Z

    move-result v0

    if-nez v0, :cond_15

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Local access required."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_15
    invoke-direct {p0}, Lcom/dofamine/oxide/VipAccess;->localAccess()Z

    move-result v0

    if-eqz v0, :cond_1c

    return-void

    .line 51
    :cond_1c
    sget-object v0, Lcom/dofamine/oxide/VipAccess;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_1f
    invoke-direct {p0}, Lcom/dofamine/oxide/VipAccess;->keys()Ljava/security/KeyStore;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/VipAccess;->loadKey(Ljava/security/KeyStore;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_32

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/VipAccess;->request(Ljava/security/KeyStore;Ljava/lang/String;)V
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_30} :catch_45
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_30} :catch_3c
    .catchall {:try_start_1f .. :try_end_30} :catchall_3a

    :try_start_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_30 .. :try_end_31} :catchall_3a

    return-void

    :cond_32
    :try_start_32
    new-instance v1, Ljava/io/IOException;

    const-string v2, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0432\u0432\u0435\u0434\u0438\u0442\u0435 \u043a\u043b\u044e\u0447 \u043f\u0430\u043d\u0435\u043b\u0438."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_3a
    .catch Ljava/io/IOException; {:try_start_32 .. :try_end_3a} :catch_45
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_3a} :catch_3c
    .catchall {:try_start_32 .. :try_end_3a} :catchall_3a

    :catchall_3a
    move-exception v1

    goto :goto_47

    :catch_3c
    move-exception v1

    :try_start_3d
    new-instance v2, Ljava/io/IOException;

    const-string v3, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d\u043d\u044b\u0439 \u043a\u043b\u044e\u0447."

    invoke-direct {v2, v3, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :catch_45
    move-exception v1

    throw v1

    :goto_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_3d .. :try_end_48} :catchall_3a

    throw v1
.end method

.method revokeRuntime()V
    .registers 2

    .line 72
    invoke-virtual {p0}, Lcom/dofamine/oxide/VipAccess;->file()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-void
.end method

###### Class com.dofamine.oxide.VipAccess$$ExternalSyntheticLambda0 (com.dofamine.oxide.VipAccess$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/dofamine/oxide/VipAccess$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 2

    .line 0
    invoke-static {p1}, Lcom/dofamine/oxide/VipAccess;->lambda$new$0(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object p1

    return-object p1
.end method

###### Class com.dofamine.oxide.VipAccess$$ExternalSyntheticLambda1 (com.dofamine.oxide.VipAccess$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/dofamine/oxide/VipAccess$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/VipAccess;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/VipAccess;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/VipAccess$$ExternalSyntheticLambda1;->f$0:Lcom/dofamine/oxide/VipAccess;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/VipAccess$$ExternalSyntheticLambda1;->f$0:Lcom/dofamine/oxide/VipAccess;

    invoke-virtual {v0}, Lcom/dofamine/oxide/VipAccess;->lambda$new$1$com-dofamine-oxide-VipAccess()V

    return-void
.end method
