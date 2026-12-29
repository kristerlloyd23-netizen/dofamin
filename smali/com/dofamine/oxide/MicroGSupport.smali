###### Class com.dofamine.oxide.MicroGSupport (com.dofamine.oxide.MicroGSupport)
.class final Lcom/dofamine/oxide/MicroGSupport;
.super Ljava/lang/Object;
.source "MicroGSupport.java"


# static fields
.field static final ASSETS:[Ljava/lang/String;

.field static final CERT:Ljava/lang/String; = "9bd06727e62796c0130eb6dab39b73157451582cbd138e86c468acc395d14165"

.field static final COMPANION:Ljava/lang/String; = "com.android.vending"

.field static final CORE:Ljava/lang/String; = "com.google.android.gms"

.field static final DIGESTS:[Ljava/lang/String;

.field static final PACKAGES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 13
    const-string v0, "com.google.android.gms"

    const-string v1, "com.android.vending"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/dofamine/oxide/MicroGSupport;->PACKAGES:[Ljava/lang/String;

    .line 14
    const-string v0, "microg/com.google.android.gms-252432036.apk"

    const-string v1, "microg/com.android.vending-84022636.apk"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/dofamine/oxide/MicroGSupport;->ASSETS:[Ljava/lang/String;

    .line 15
    const-string v0, "1094fa60ace2367ac52bd08d1bd4f33fa8144ba930e355121b28234b8ebbf382"

    const-string v1, "3f1bde2f72bca746fbb53b61a32c2a85fcb026f886ee96d6fe9a05de9a6c6d5b"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/dofamine/oxide/MicroGSupport;->DIGESTS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static copy(Ljava/io/File;Ljava/io/File;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_5
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_2b

    const/high16 p1, 0x40000

    :try_start_c
    new-array p1, p1, [B

    :goto_e
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1a

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, v1}, Ljava/io/OutputStream;->write([BII)V
    :try_end_19
    .catchall {:try_start_c .. :try_end_19} :catchall_21

    goto :goto_e

    :cond_1a
    :try_start_1a
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_2b

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 88
    return-void

    .line 87
    :catchall_21
    move-exception p1

    :try_start_22
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_26

    goto :goto_2a

    :catchall_26
    move-exception p0

    :try_start_27
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2a
    throw p1
    :try_end_2b
    .catchall {:try_start_27 .. :try_end_2b} :catchall_2b

    :catchall_2b
    move-exception p0

    :try_start_2c
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_30

    goto :goto_34

    :catchall_30
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_34
    throw p0
.end method

.method static digest([B)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v1, :cond_2d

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

    goto :goto_11

    :cond_2d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized ensureReady()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/dofamine/oxide/MicroGSupport;

    monitor-enter v0

    .line 32
    :try_start_3
    invoke-static {}, Lcom/dofamine/oxide/MicroGSupport;->ready()Z

    move-result v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_1e

    if-eqz v1, :cond_b

    monitor-exit v0

    return-void

    .line 33
    :cond_b
    :try_start_b
    const-string v1, "DofamineStartup"

    const-string v2, "Preparing bundled Google services before guest launch"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    invoke-static {}, Lcom/dofamine/oxide/MicroGSupport;->install()V

    .line 35
    const-string v1, "DofamineStartup"

    const-string v2, "Bundled Google services ready"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1c
    .catchall {:try_start_b .. :try_end_1c} :catchall_1e

    .line 36
    monitor-exit v0

    return-void

    .line 31
    :catchall_1e
    move-exception v1

    :try_start_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_1e

    throw v1
.end method

.method private static env(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 41
    const-string v0, "top.niunaijun.blackbox.core.env.BEnvironment"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/io/File;

    return-object p0
.end method

.method static info(Ljava/lang/String;)Landroid/content/pm/PackageInfo;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 18
    const-string v0, "top.niunaijun.blackbox.BlackBoxCore"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getBPackageManager"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 19
    const-class v2, Ljava/lang/String;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3, v4}, [Ljava/lang/Class;

    move-result-object v2

    const/16 v3, 0x40

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p0, v3, v1}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "getPackageInfo"

    invoke-static {v0, v1, v2, p0}, Lcom/dofamine/oxide/UnifiedBridge;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/pm/PackageInfo;

    return-object p0
.end method

.method private static install()V
    .registers 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 43
    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->host()Landroid/content/Context;

    move-result-object v0

    .line 44
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "microg-install"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_24

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_1c

    goto :goto_24

    :cond_1c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u041d\u0435 \u0441\u043e\u0437\u0434\u0430\u0442\u044c \u043a\u0430\u0442\u0430\u043b\u043e\u0433 microG"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 46
    :cond_24
    :goto_24
    const/4 v2, 0x2

    new-array v3, v2, [Ljava/io/File;

    .line 47
    const/4 v4, 0x0

    move v5, v4

    :goto_29
    const-string v6, ".apk"

    if-ge v5, v2, :cond_111

    .line 48
    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v9, Lcom/dofamine/oxide/MicroGSupport;->PACKAGES:[Ljava/lang/String;

    aget-object v9, v9, v5

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    aput-object v7, v3, v5

    .line 49
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    sget-object v8, Lcom/dofamine/oxide/MicroGSupport;->ASSETS:[Ljava/lang/String;

    aget-object v8, v8, v5

    invoke-virtual {v6, v8}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v6

    :try_start_55
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5a
    .catchall {:try_start_55 .. :try_end_5a} :catchall_104

    const/high16 v9, 0x40000

    :try_start_5c
    new-array v10, v9, [B

    :goto_5e
    invoke-virtual {v6, v10}, Ljava/io/InputStream;->read([B)I

    move-result v11

    const/4 v12, -0x1

    if-eq v11, v12, :cond_69

    invoke-virtual {v8, v10, v4, v11}, Ljava/io/OutputStream;->write([BII)V
    :try_end_68
    .catchall {:try_start_5c .. :try_end_68} :catchall_f9

    goto :goto_5e

    :cond_69
    :try_start_69
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V
    :try_end_6c
    .catchall {:try_start_69 .. :try_end_6c} :catchall_104

    if-eqz v6, :cond_71

    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 50
    :cond_71
    const-string v6, "SHA-256"

    invoke-static {v6}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v6

    new-instance v8, Ljava/io/FileInputStream;

    invoke-direct {v8, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_7c
    new-array v9, v9, [B

    :goto_7e
    invoke-virtual {v8, v9}, Ljava/io/InputStream;->read([B)I

    move-result v10

    if-eq v10, v12, :cond_88

    invoke-virtual {v6, v9, v4, v10}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_87
    .catchall {:try_start_7c .. :try_end_87} :catchall_ee

    goto :goto_7e

    :cond_88
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V

    .line 51
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v6

    array-length v9, v6

    move v10, v4

    :goto_96
    if-ge v10, v9, :cond_b2

    aget-byte v11, v6, v10

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v11, v11, 0xff

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    const-string v13, "%02x"

    invoke-static {v12, v13, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v10, v10, 0x1

    goto :goto_96

    .line 52
    :cond_b2
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    const/16 v9, 0x40

    invoke-virtual {v6, v7, v9}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v6

    .line 53
    sget-object v7, Lcom/dofamine/oxide/MicroGSupport;->DIGESTS:[Ljava/lang/String;

    aget-object v7, v7, v5

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_e6

    if-eqz v6, :cond_e6

    sget-object v7, Lcom/dofamine/oxide/MicroGSupport;->PACKAGES:[Ljava/lang/String;

    aget-object v7, v7, v5

    iget-object v8, v6, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_e6

    invoke-static {v6}, Lcom/dofamine/oxide/MicroGSupport;->official(Landroid/content/pm/PackageInfo;)Z

    move-result v6

    if-eqz v6, :cond_e6

    .line 47
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_29

    .line 53
    :cond_e6
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u043e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u043e\u0433\u043e APK microG \u043d\u0435 \u043f\u0440\u043e\u0439\u0434\u0435\u043d\u0430"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 50
    :catchall_ee
    move-exception v0

    move-object v1, v0

    :try_start_f0
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_f3
    .catchall {:try_start_f0 .. :try_end_f3} :catchall_f4

    goto :goto_f8

    :catchall_f4
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_f8
    throw v1

    .line 49
    :catchall_f9
    move-exception v0

    move-object v1, v0

    :try_start_fb
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V
    :try_end_fe
    .catchall {:try_start_fb .. :try_end_fe} :catchall_ff

    goto :goto_103

    :catchall_ff
    move-exception v0

    :try_start_100
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_103
    throw v1
    :try_end_104
    .catchall {:try_start_100 .. :try_end_104} :catchall_104

    :catchall_104
    move-exception v0

    move-object v1, v0

    if-eqz v6, :cond_110

    :try_start_108
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_10b
    .catchall {:try_start_108 .. :try_end_10b} :catchall_10c

    goto :goto_110

    :catchall_10c
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_110
    :goto_110
    throw v1

    .line 55
    :cond_111
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "microg-backups/"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v5, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 56
    move v0, v4

    :goto_132
    if-ge v0, v2, :cond_2e3

    .line 57
    sget-object v5, Lcom/dofamine/oxide/MicroGSupport;->PACKAGES:[Ljava/lang/String;

    aget-object v5, v5, v0

    invoke-static {v5}, Lcom/dofamine/oxide/MicroGSupport;->info(Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v7

    const/4 v8, 0x1

    if-eqz v7, :cond_147

    invoke-static {v7}, Lcom/dofamine/oxide/MicroGSupport;->official(Landroid/content/pm/PackageInfo;)Z

    move-result v9

    if-nez v9, :cond_147

    move v9, v8

    goto :goto_148

    :cond_147
    move v9, v4

    .line 58
    :goto_148
    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->core()Ljava/lang/Object;

    move-result-object v10

    const-class v11, Ljava/lang/String;

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v11, v12}, [Ljava/lang/Class;

    move-result-object v11

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    filled-new-array {v5, v12}, [Ljava/lang/Object;

    move-result-object v12

    const-string v13, "stopPackage"

    invoke-static {v10, v13, v11, v12}, Lcom/dofamine/oxide/UnifiedBridge;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 61
    const/4 v11, 0x0

    if-eqz v9, :cond_26c

    .line 62
    :try_start_169
    new-instance v9, Ljava/io/File;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "/code"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v9, v1, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->mkdirs()Z

    move-result v12

    if-eqz v12, :cond_25e

    .line 63
    new-instance v12, Ljava/io/File;

    const-string v13, "base.apk"

    invoke-direct {v12, v9, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_18e
    .catch Ljava/lang/Exception; {:try_start_169 .. :try_end_18e} :catch_268

    :try_start_18e
    new-instance v11, Ljava/io/File;

    iget-object v13, v7, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v13, v13, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v11, v13}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v11, v12}, Lcom/dofamine/oxide/MicroGSupport;->copy(Ljava/io/File;Ljava/io/File;)V

    .line 64
    iget-object v7, v7, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v7, v7, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    .line 65
    if-eqz v7, :cond_1e1

    array-length v11, v7

    if-lez v11, :cond_1e1

    move v11, v4

    :goto_1a4
    array-length v13, v7

    if-ge v11, v13, :cond_1d4

    new-instance v13, Ljava/io/File;

    aget-object v14, v7, v11

    invoke-direct {v13, v14}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v14, Ljava/io/File;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_1b5
    .catch Ljava/lang/Exception; {:try_start_18e .. :try_end_1b5} :catch_258

    move/from16 v16, v4

    :try_start_1b7
    const-string v4, "split-"

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v14, v9, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v13, v14}, Lcom/dofamine/oxide/MicroGSupport;->copy(Ljava/io/File;Ljava/io/File;)V

    add-int/lit8 v11, v11, 0x1

    move/from16 v4, v16

    goto :goto_1a4

    :cond_1d4
    move/from16 v16, v4

    new-instance v4, Ljava/io/File;

    const-string v7, ".blackbox-cluster"

    invoke-direct {v4, v9, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->createNewFile()Z

    goto :goto_1e3

    :cond_1e1
    move/from16 v16, v4

    .line 66
    :goto_1e3
    const-string v4, "getDataDir"

    const-string v7, "getDeDataDir"

    filled-new-array {v4, v7}, [Ljava/lang/String;

    move-result-object v4

    move/from16 v7, v16

    :goto_1ed
    if-ge v7, v2, :cond_254

    aget-object v9, v4, v7

    .line 67
    invoke-static {v9, v5}, Lcom/dofamine/oxide/MicroGSupport;->env(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v11

    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v13

    if-nez v13, :cond_1fc

    goto :goto_237

    .line 68
    :cond_1fc
    new-instance v13, Ljava/io/File;

    invoke-virtual {v11}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v15, ".before-microg-"

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v13, v14, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 69
    invoke-virtual {v13}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_23b

    invoke-virtual {v11, v13}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_23b

    .line 70
    filled-new-array {v11, v13}, [Ljava/io/File;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 66
    :goto_237
    add-int/lit8 v7, v7, 0x1

    const/4 v2, 0x2

    goto :goto_1ed

    .line 69
    :cond_23b
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041d\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u043f\u0440\u0435\u0436\u043d\u0438\u0435 \u0434\u0430\u043d\u043d\u044b\u0435 Google: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_254
    .catch Ljava/lang/Exception; {:try_start_1b7 .. :try_end_254} :catch_256

    .line 66
    :cond_254
    move-object v11, v12

    goto :goto_26e

    .line 74
    :catch_256
    move-exception v0

    goto :goto_25b

    :catch_258
    move-exception v0

    move/from16 v16, v4

    :goto_25b
    move-object v2, v0

    move-object v11, v12

    goto :goto_27d

    .line 62
    :cond_25e
    move/from16 v16, v4

    :try_start_260
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u041d\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0440\u0435\u0437\u0435\u0440\u0432\u043d\u0443\u044e \u043a\u043e\u043f\u0438\u044e Google"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 74
    :catch_268
    move-exception v0

    move/from16 v16, v4

    goto :goto_27c

    .line 61
    :cond_26c
    move/from16 v16, v4

    .line 73
    :goto_26e
    aget-object v2, v3, v0

    invoke-static {v2}, Lcom/dofamine/oxide/MicroGSupport;->installApk(Ljava/io/File;)V
    :try_end_273
    .catch Ljava/lang/Exception; {:try_start_260 .. :try_end_273} :catch_27b

    .line 78
    nop

    .line 56
    add-int/lit8 v0, v0, 0x1

    move/from16 v4, v16

    const/4 v2, 0x2

    goto/16 :goto_132

    .line 74
    :catch_27b
    move-exception v0

    :goto_27c
    move-object v2, v0

    .line 75
    :goto_27d
    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_281
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2d1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/io/File;

    aget-object v4, v3, v16

    aget-object v3, v3, v8

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_2c2

    new-instance v5, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, ".failed-microg-"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    :cond_2c2
    invoke-virtual {v3, v4}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_2c9

    goto :goto_281

    :cond_2c9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0421\u0431\u043e\u0439 \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f Google; \u0440\u0435\u0437\u0435\u0440\u0432\u043d\u044b\u0435 \u0434\u0430\u043d\u043d\u044b\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u044b"

    invoke-direct {v0, v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 76
    :cond_2d1
    if-eqz v11, :cond_2db

    :try_start_2d3
    invoke-static {v11}, Lcom/dofamine/oxide/MicroGSupport;->installApk(Ljava/io/File;)V
    :try_end_2d6
    .catch Ljava/lang/Exception; {:try_start_2d3 .. :try_end_2d6} :catch_2d7

    goto :goto_2db

    :catch_2d7
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Exception;->addSuppressed(Ljava/lang/Throwable;)V

    .line 77
    :cond_2db
    :goto_2db
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 microG \u043d\u0435 \u0437\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u0430; \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0430 \u0440\u0435\u0437\u0435\u0440\u0432\u043d\u0430\u044f \u043a\u043e\u043f\u0438\u044f \u043f\u0440\u0435\u0436\u043d\u0438\u0445 \u0441\u0435\u0440\u0432\u0438\u0441\u043e\u0432"

    invoke-direct {v0, v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 80
    :cond_2e3
    invoke-static {}, Lcom/dofamine/oxide/MicroGSupport;->ready()Z

    move-result v0

    if-eqz v0, :cond_2ea

    .line 81
    return-void

    .line 80
    :cond_2ea
    new-instance v0, Ljava/io/IOException;

    const-string v1, "microG \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d, \u043d\u043e \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u0441\u0435\u0440\u0432\u0438\u0441\u043e\u0432 \u043d\u0435 \u043f\u0440\u043e\u0439\u0434\u0435\u043d\u0430"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static installApk(Ljava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 83
    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->core()Ljava/lang/Object;

    move-result-object v0

    const-class v1, Ljava/io/File;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p0, v2}, [Ljava/lang/Object;

    move-result-object p0

    const-string v2, "installPackageAsUser"

    invoke-static {v0, v2, v1, p0}, Lcom/dofamine/oxide/UnifiedBridge;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 84
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "success"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 85
    return-void

    .line 84
    :cond_2c
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "msg"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static official(Landroid/content/pm/PackageInfo;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 22
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 25
    :cond_4
    iget-object v1, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v1, :cond_2c

    iget-object v1, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    if-eqz v1, :cond_2c

    iget-object v1, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    const-string v2, "/blackbox/data/app/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 26
    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->host()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    const/16 v2, 0x40

    invoke-virtual {v1, p0, v2}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 27
    :cond_2c
    if-eqz p0, :cond_4d

    iget-object v1, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    if-eqz v1, :cond_4d

    iget-object v1, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length v1, v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4d

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p0

    invoke-static {p0}, Lcom/dofamine/oxide/MicroGSupport;->digest([B)Ljava/lang/String;

    move-result-object p0

    const-string v1, "9bd06727e62796c0130eb6dab39b73157451582cbd138e86c468acc395d14165"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4d

    move v0, v2

    :cond_4d
    return v0
.end method

.method static ready()Z
    .registers 2

    .line 29
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "com.google.android.gms"

    invoke-static {v1}, Lcom/dofamine/oxide/MicroGSupport;->info(Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v1

    invoke-static {v1}, Lcom/dofamine/oxide/MicroGSupport;->official(Landroid/content/pm/PackageInfo;)Z

    move-result v1

    if-eqz v1, :cond_1a

    const-string v1, "com.android.vending"

    invoke-static {v1}, Lcom/dofamine/oxide/MicroGSupport;->info(Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v1

    invoke-static {v1}, Lcom/dofamine/oxide/MicroGSupport;->official(Landroid/content/pm/PackageInfo;)Z

    move-result v1
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_17} :catch_1b

    if-eqz v1, :cond_1a

    const/4 v0, 0x1

    :cond_1a
    return v0

    :catch_1b
    move-exception v1

    return v0
.end method

.method static declared-synchronized start()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/dofamine/oxide/MicroGSupport;

    monitor-enter v0

    .line 38
    :try_start_3
    invoke-static {}, Lcom/dofamine/oxide/MicroGSupport;->ensureReady()V

    .line 39
    invoke-static {}, Lcom/dofamine/oxide/VirtualGoogleLogin;->start()Ljava/lang/String;

    move-result-object v1
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_c

    monitor-exit v0

    return-object v1

    .line 37
    :catchall_c
    move-exception v1

    :try_start_d
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_c

    throw v1
.end method
