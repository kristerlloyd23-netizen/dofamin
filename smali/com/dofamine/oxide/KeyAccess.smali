###### Class com.dofamine.oxide.KeyAccess (com.dofamine.oxide.KeyAccess)
.class final Lcom/dofamine/oxide/KeyAccess;
.super Ljava/lang/Object;
.source "KeyAccess.java"


# static fields
.field static final CHANNEL:Ljava/lang/String; = "https://t.me/fyxod_cpp"

.field static final KEY:Ljava/lang/String; = "@fyxod_cpp"

.field static final RECEIPT:Ljava/lang/String; = "DofamineAccess 1\n0085fd0bfc0204e3c266961d328d710a2d7371370829882059a1821ac54c5056\n"

.field private static localActivity:Ljava/lang/ref/WeakReference;

.field private static localContext:Landroid/content/Context;

.field private static volatile localGeneration:I

.field private static volatile localRevoked:Z


# instance fields
.field private final context:Landroid/content/Context;

.field private final file:Ljava/io/File;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v2, p1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/dofamine/oxide/KeyAccess;->context:Landroid/content/Context;

    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v1, "access-fyxod-v1"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/dofamine/oxide/KeyAccess;->file:Ljava/io/File;

    iget-object v0, p0, Lcom/dofamine/oxide/KeyAccess;->context:Landroid/content/Context;

    sput-object v0, Lcom/dofamine/oxide/KeyAccess;->localContext:Landroid/content/Context;

    instance-of v0, v2, Lcom/dofamine/oxide/MainActivity;

    if-eqz v0, :cond_26

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/dofamine/oxide/KeyAccess;->localActivity:Ljava/lang/ref/WeakReference;

    :cond_26
    return-void
.end method

.method private certificate()Ljava/lang/String;
    .registers 5

    .line 20
    const-string v0, ""

    :try_start_2
    iget-object v1, p0, Lcom/dofamine/oxide/KeyAccess;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v2, p0, Lcom/dofamine/oxide/KeyAccess;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x40

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v2, v1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    if-eqz v2, :cond_36

    iget-object v2, v1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length v2, v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_1f

    goto :goto_36

    :cond_1f
    const-string v2, "SHA-512"

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    const/4 v3, 0x0

    aget-object v1, v1, v3

    invoke-virtual {v1}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v1

    invoke-static {v1}, Lcom/dofamine/oxide/KeyAccess;->hex([B)Ljava/lang/String;

    move-result-object v0
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_36} :catch_37

    :cond_36
    :goto_36
    return-object v0

    :catch_37
    move-exception v1

    return-object v0
.end method

.method static generation()I
    .registers 1

    sget v0, Lcom/dofamine/oxide/KeyAccess;->localGeneration:I

    return v0
.end method

.method private static hex([B)Ljava/lang/String;
    .registers 7

    .line 19
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_27

    aget-byte v3, p0, v2

    shr-int/lit8 v4, v3, 0x4

    and-int/lit8 v4, v4, 0xf

    const-string v5, "0123456789abcdef"

    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v3, v3, 0xf

    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_27
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private inputFile()Ljava/io/File;
    .registers 4

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/dofamine/oxide/KeyAccess;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "local-key-fyxod-v1"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private inputMatches()Z
    .registers 7

    const/4 v0, 0x0

    :try_start_1
    invoke-direct {p0}, Lcom/dofamine/oxide/KeyAccess;->inputFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    invoke-static {v5}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result v3

    if-nez v3, :cond_2e

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v1, 0xa

    cmp-long v1, v3, v1

    if-nez v1, :cond_2e

    invoke-static {v5}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v1

    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v2}, Lcom/dofamine/oxide/KeyAccess;->matches(Ljava/lang/String;)Z

    move-result v0
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_2e} :catch_2f

    :cond_2e
    return v0

    :catch_2f
    move-exception v1

    return v0
.end method

.method static isCurrentRevocation(I)Z
    .registers 2

    sget v0, Lcom/dofamine/oxide/KeyAccess;->localGeneration:I

    if-ne p0, v0, :cond_7

    sget-boolean v0, Lcom/dofamine/oxide/KeyAccess;->localRevoked:Z

    return v0

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method static matches(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "@fyxod_cpp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private moduleMatches()Z
    .registers 14

    .line 22
    invoke-static {}, Landroid/os/Process;->is64Bit()Z

    move-result v0

    const-string v1, "af4f85158fef99d2a7a13fcba95ac35dcda3cd33bc1305e982fc76e93d84544c7333ec3c33a4547de6bb9c7dbf8773d8b443245911452c97c51e0533f24af061"

    const/4 v2, -0x1

    const/16 v3, 0x4000

    const-string v4, "SHA-512"

    const-wide/32 v5, 0x2000000

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    if-nez v0, :cond_7e

    .line 25
    :try_start_13
    new-instance v0, Ljava/util/zip/ZipFile;

    iget-object v10, p0, Lcom/dofamine/oxide/KeyAccess;->context:Landroid/content/Context;

    invoke-virtual {v10}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v10

    iget-object v10, v10, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v0, v10}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_20} :catch_7c

    .line 26
    :try_start_20
    const-string v10, "lib/arm64-v8a/libdofamine_exec.so"

    invoke-virtual {v0, v10}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v10

    .line 27
    if-eqz v10, :cond_6e

    invoke-virtual {v10}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v11

    cmp-long v7, v11, v7

    if-lez v7, :cond_6e

    invoke-virtual {v10}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v7

    cmp-long v5, v7, v5

    if-lez v5, :cond_39

    goto :goto_6e

    .line 28
    :cond_39
    invoke-virtual {v0, v10}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v5
    :try_end_3d
    .catchall {:try_start_20 .. :try_end_3d} :catchall_72

    :try_start_3d
    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v4

    new-array v3, v3, [B

    :goto_43
    invoke-virtual {v5, v3}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-eq v6, v2, :cond_4d

    invoke-virtual {v4, v3, v9, v6}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_43

    :cond_4d
    invoke-virtual {v4}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v2

    invoke-static {v2}, Lcom/dofamine/oxide/KeyAccess;->hex([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_59
    .catchall {:try_start_3d .. :try_end_59} :catchall_62

    if-eqz v5, :cond_5e

    :try_start_5b
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_5e
    .catchall {:try_start_5b .. :try_end_5e} :catchall_72

    .line 29
    :cond_5e
    :try_start_5e
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_61
    .catch Ljava/lang/Exception; {:try_start_5e .. :try_end_61} :catch_7c

    .line 28
    return v1

    :catchall_62
    move-exception v1

    if-eqz v5, :cond_6d

    :try_start_65
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_68
    .catchall {:try_start_65 .. :try_end_68} :catchall_69

    goto :goto_6d

    :catchall_69
    move-exception v2

    :try_start_6a
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6d
    :goto_6d
    throw v1
    :try_end_6e
    .catchall {:try_start_6a .. :try_end_6e} :catchall_72

    .line 29
    :cond_6e
    :goto_6e
    :try_start_6e
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_6e .. :try_end_71} :catch_7c

    .line 27
    return v9

    .line 25
    :catchall_72
    move-exception v1

    :try_start_73
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_76
    .catchall {:try_start_73 .. :try_end_76} :catchall_77

    goto :goto_7b

    :catchall_77
    move-exception v0

    :try_start_78
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7b
    throw v1
    :try_end_7c
    .catch Ljava/lang/Exception; {:try_start_78 .. :try_end_7c} :catch_7c

    .line 29
    :catch_7c
    move-exception v0

    return v9

    .line 31
    :cond_7e
    new-instance v0, Ljava/io/File;

    iget-object v10, p0, Lcom/dofamine/oxide/KeyAccess;->context:Landroid/content/Context;

    invoke-virtual {v10}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v10

    iget-object v10, v10, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v11, "libdofamine_exec.so"

    invoke-direct {v0, v10, v11}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v10

    if-eqz v10, :cond_d5

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v10

    cmp-long v7, v10, v7

    if-lez v7, :cond_d5

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v7

    cmp-long v5, v7, v5

    if-lez v5, :cond_a4

    goto :goto_d5

    .line 33
    :cond_a4
    :try_start_a4
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_a9
    .catch Ljava/lang/Exception; {:try_start_a4 .. :try_end_a9} :catch_d3

    :try_start_a9
    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    new-array v3, v3, [B

    :goto_af
    invoke-virtual {v5, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-eq v4, v2, :cond_b9

    invoke-virtual {v0, v3, v9, v4}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_af

    :cond_b9
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    invoke-static {v0}, Lcom/dofamine/oxide/KeyAccess;->hex([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_c5
    .catchall {:try_start_a9 .. :try_end_c5} :catchall_c9

    :try_start_c5
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_c8
    .catch Ljava/lang/Exception; {:try_start_c5 .. :try_end_c8} :catch_d3

    return v0

    :catchall_c9
    move-exception v0

    :try_start_ca
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_cd
    .catchall {:try_start_ca .. :try_end_cd} :catchall_ce

    goto :goto_d2

    :catchall_ce
    move-exception v1

    :try_start_cf
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_d2
    throw v0
    :try_end_d3
    .catch Ljava/lang/Exception; {:try_start_cf .. :try_end_d3} :catch_d3

    :catch_d3
    move-exception v0

    return v9

    .line 32
    :cond_d5
    :goto_d5
    return v9
.end method

.method private revokeSignals()V
    .registers 5

    const-string v0, "virtual-runtime"

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/KeyAccess;->signalDirectory(Ljava/lang/String;)V

    const-string v0, "unified-nonroot"

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/KeyAccess;->signalDirectory(Ljava/lang/String;)V

    :try_start_a
    iget-object v0, p0, Lcom/dofamine/oxide/KeyAccess;->context:Landroid/content/Context;

    const-string v1, "fyxod_local_vip_v1"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "active"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_20} :catch_21

    goto :goto_22

    :catch_21
    move-exception v0

    :goto_22
    :try_start_22
    iget-object v0, p0, Lcom/dofamine/oxide/KeyAccess;->context:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/dofamine/oxide/OverlayService;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/dofamine/oxide/ScreenRecordService;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_38} :catch_39

    goto :goto_3a

    :catch_39
    move-exception v0

    :goto_3a
    :try_start_3a
    sget-object v0, Lcom/dofamine/oxide/KeyAccess;->localActivity:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_4d

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lcom/dofamine/oxide/MainActivity;

    if-eqz v1, :cond_4d

    check-cast v0, Lcom/dofamine/oxide/MainActivity;

    sget v1, Lcom/dofamine/oxide/KeyAccess;->localGeneration:I

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/MainActivity;->requestLocalStop(I)V
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_4d} :catch_4e

    :cond_4d
    return-void

    :catch_4e
    move-exception v0

    return-void
.end method

.method static runtimeAllowed()Z
    .registers 2

    sget-object v0, Lcom/dofamine/oxide/KeyAccess;->localContext:Landroid/content/Context;

    if-eqz v0, :cond_e

    new-instance v1, Lcom/dofamine/oxide/KeyAccess;

    invoke-direct {v1, v0}, Lcom/dofamine/oxide/KeyAccess;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lcom/dofamine/oxide/KeyAccess;->hasAccess()Z

    move-result v0

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method private static save(Ljava/io/File;[B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    const-string v0, ".tmp"

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const-string v2, "access-"

    invoke-static {v2, v0, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 51
    const/4 v1, 0x0

    :try_start_d
    invoke-virtual {v0, v1, v1}, Ljava/io/File;->setReadable(ZZ)Z

    move-result v2

    if-eqz v2, :cond_54

    invoke-virtual {v0, v1, v1}, Ljava/io/File;->setWritable(ZZ)Z

    move-result v1

    if-eqz v1, :cond_54

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Ljava/io/File;->setReadable(ZZ)Z

    move-result v2

    if-eqz v2, :cond_54

    invoke-virtual {v0, v1, v1}, Ljava/io/File;->setWritable(ZZ)Z

    move-result v1

    if-eqz v1, :cond_54

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2b
    .catchall {:try_start_d .. :try_end_2b} :catchall_5c

    :try_start_2b
    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V
    :try_end_35
    .catchall {:try_start_2b .. :try_end_35} :catchall_4a

    :try_start_35
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v0, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0
    :try_end_3c
    .catchall {:try_start_35 .. :try_end_3c} :catchall_5c

    if-eqz p0, :cond_42

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 52
    return-void

    .line 51
    :cond_42
    :try_start_42
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Cannot save license"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_49
    throw p0
    :try_end_4a
    .catchall {:try_start_42 .. :try_end_4a} :catchall_5c

    :catchall_4a
    move-exception p0

    :try_start_4b
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_4e
    .catchall {:try_start_4b .. :try_end_4e} :catchall_4f

    goto :goto_49

    :catchall_4f
    move-exception p1

    :try_start_50
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_49

    :cond_54
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Cannot protect license"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_5b
    .catchall {:try_start_50 .. :try_end_5b} :catchall_5c

    goto :goto_49

    :catchall_5c
    move-exception p0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    throw p0
.end method

.method private saveInput(Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Lcom/dofamine/oxide/KeyAccess;->inputFile()Ljava/io/File;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/dofamine/oxide/KeyAccess;->save(Ljava/io/File;[B)V

    return-void
.end method

.method private signalDirectory(Ljava/lang/String;)V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/dofamine/oxide/KeyAccess;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1b

    new-instance v0, Ljava/io/File;

    const-string v2, "stop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1b} :catch_1c

    :cond_1b
    return-void

    :catch_1c
    move-exception v0

    return-void
.end method

.method private trustedBuild()Z
    .registers 3

    .line 35
    const-string v0, "428b549823a4f3010218b270db81b8dea32f9115edcf58898a38839826ed3a5ece86fe792c4e0db47aab7c940e3968220bb16dfcca36052070d6e6ab2c482b96"

    invoke-direct {p0}, Lcom/dofamine/oxide/KeyAccess;->certificate()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-direct {p0}, Lcom/dofamine/oxide/KeyAccess;->moduleMatches()Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method


# virtual methods
.method activate(Ljava/lang/String;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v3, Lcom/dofamine/oxide/KeyAccess;

    monitor-enter v3

    :try_start_3
    sget v0, Lcom/dofamine/oxide/KeyAccess;->localGeneration:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/dofamine/oxide/KeyAccess;->localGeneration:I

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dofamine/oxide/KeyAccess;->localRevoked:Z

    invoke-static {p1}, Lcom/dofamine/oxide/KeyAccess;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/KeyAccess;->saveInput(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dofamine/oxide/KeyAccess;->file:Ljava/io/File;

    const-string v1, "DofamineAccess 1\n0085fd0bfc0204e3c266961d328d710a2d7371370829882059a1821ac54c5056\n"

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/dofamine/oxide/KeyAccess;->save(Ljava/io/File;[B)V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dofamine/oxide/KeyAccess;->localRevoked:Z

    monitor-exit v3

    const/4 v0, 0x1

    return v0

    :cond_28
    iget-object v0, p0, Lcom/dofamine/oxide/KeyAccess;->file:Ljava/io/File;

    const/4 v1, 0x0

    new-array v1, v1, [B

    invoke-static {v0, v1}, Lcom/dofamine/oxide/KeyAccess;->save(Ljava/io/File;[B)V

    const-string v0, ""

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/KeyAccess;->saveInput(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/dofamine/oxide/KeyAccess;->revokeSignals()V

    monitor-exit v3

    const/4 v0, 0x0

    return v0
    :try_end_3b
    .catchall {:try_start_3 .. :try_end_3b} :catchall_3b

    :catchall_3b
    move-exception v0

    :try_start_3c
    invoke-direct {p0}, Lcom/dofamine/oxide/KeyAccess;->revokeSignals()V

    monitor-exit v3
    :try_end_40
    .catchall {:try_start_3c .. :try_end_40} :catchall_3b

    throw v0
.end method

.method file()Ljava/io/File;
    .registers 2

    .line 18
    iget-object v0, p0, Lcom/dofamine/oxide/KeyAccess;->file:Ljava/io/File;

    return-object v0
.end method

.method hasAccess()Z
    .registers 7

    sget-boolean v0, Lcom/dofamine/oxide/KeyAccess;->localRevoked:Z

    if-nez v0, :cond_a

    invoke-direct {p0}, Lcom/dofamine/oxide/KeyAccess;->inputMatches()Z

    move-result v0

    if-nez v0, :cond_c

    :cond_a
    const/4 v0, 0x0

    return v0

    .line 37
    :cond_c
    const-string v0, "DofamineAccess 1\n0085fd0bfc0204e3c266961d328d710a2d7371370829882059a1821ac54c5056\n"

    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 38
    const/4 v1, 0x0

    :try_start_15
    iget-object v2, p0, Lcom/dofamine/oxide/KeyAccess;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result v2

    if-nez v2, :cond_46

    iget-object v2, p0, Lcom/dofamine/oxide/KeyAccess;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_46

    iget-object v2, p0, Lcom/dofamine/oxide/KeyAccess;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    array-length v4, v0

    int-to-long v4, v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_46

    iget-object v2, p0, Lcom/dofamine/oxide/KeyAccess;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v2

    invoke-static {v2, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_43} :catch_49
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_43} :catch_47

    if-eqz v0, :cond_46

    const/4 v1, 0x1

    :cond_46
    return v1

    :catch_47
    move-exception v0

    goto :goto_4a

    :catch_49
    move-exception v0

    :goto_4a
    return v1
.end method

.method declared-synchronized openChannelOnce(Ljava/lang/Runnable;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 45
    :try_start_1
    invoke-virtual {p0}, Lcom/dofamine/oxide/KeyAccess;->hasAccess()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_45

    const/4 v1, 0x0

    if-nez v0, :cond_a

    monitor-exit p0

    return v1

    :cond_a
    :try_start_a
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lcom/dofamine/oxide/KeyAccess;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    const-string v3, "channel-opened-fyxod-v1"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 46
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result v2

    if-nez v2, :cond_33

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_33

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2
    :try_end_2b
    .catchall {:try_start_a .. :try_end_2b} :catchall_45

    const-wide/16 v4, 0x1

    cmp-long v2, v2, v4

    if-nez v2, :cond_33

    monitor-exit p0

    return v1

    .line 47
    :cond_33
    const/4 v2, 0x1

    :try_start_34
    new-array v3, v2, [B

    aput-byte v2, v3, v1

    invoke-static {v0, v3}, Lcom/dofamine/oxide/KeyAccess;->save(Ljava/io/File;[B)V
    :try_end_3b
    .catchall {:try_start_34 .. :try_end_3b} :catchall_45

    :try_start_3b
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_3e
    .catch Ljava/lang/RuntimeException; {:try_start_3b .. :try_end_3e} :catch_40
    .catchall {:try_start_3b .. :try_end_3e} :catchall_45

    monitor-exit p0

    return v2

    :catch_40
    move-exception p1

    :try_start_41
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    throw p1

    .line 44
    :catchall_45
    move-exception p1

    monitor-exit p0
    :try_end_47
    .catchall {:try_start_41 .. :try_end_47} :catchall_45

    throw p1
.end method
