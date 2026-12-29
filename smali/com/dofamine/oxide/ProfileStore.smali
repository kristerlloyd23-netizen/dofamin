###### Class com.dofamine.oxide.ProfileStore (com.dofamine.oxide.ProfileStore)
.class final Lcom/dofamine/oxide/ProfileStore;
.super Ljava/lang/Object;
.source "ProfileStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dofamine/oxide/ProfileStore$Entry;
    }
.end annotation


# static fields
.field static final LIMIT:I = 0x20


# instance fields
.field private final directory:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/dofamine/oxide/ProfileStore;->directory:Ljava/io/File;

    iget-object p1, p0, Lcom/dofamine/oxide/ProfileStore;->directory:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-nez p1, :cond_22

    iget-object p1, p0, Lcom/dofamine/oxide/ProfileStore;->directory:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result p1

    if-eqz p1, :cond_1a

    goto :goto_22

    :cond_1a
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Cannot create profiles"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_22
    :goto_22
    return-void
.end method

.method static atomic(Ljava/io/File;[B)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    const-string v0, ".tmp"

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const-string v2, "profile-"

    invoke-static {v2, v0, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    :try_start_d
    invoke-virtual {v0, v1, v1}, Ljava/io/File;->setReadable(ZZ)Z

    move-result v2

    if-eqz v2, :cond_6f

    invoke-virtual {v0, v1, v1}, Ljava/io/File;->setWritable(ZZ)Z

    move-result v2

    if-eqz v2, :cond_6f

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v2}, Ljava/io/File;->setReadable(ZZ)Z

    move-result v3

    if-eqz v3, :cond_6f

    invoke-virtual {v0, v2, v2}, Ljava/io/File;->setWritable(ZZ)Z

    move-result v3

    if-eqz v3, :cond_6f

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2b
    .catchall {:try_start_d .. :try_end_2b} :catchall_77

    :try_start_2b
    invoke-virtual {v3, p1}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V
    :try_end_35
    .catchall {:try_start_2b .. :try_end_35} :catchall_65

    :try_start_35
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_77

    :try_start_38
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/nio/file/CopyOption;

    sget-object v5, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v5, v4, v1

    sget-object v5, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v5, v4, v2

    invoke-static {p1, v3, v4}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_4e
    .catch Ljava/nio/file/AtomicMoveNotSupportedException; {:try_start_38 .. :try_end_4e} :catch_4f
    .catchall {:try_start_38 .. :try_end_4e} :catchall_77

    goto :goto_61

    :catch_4f
    move-exception p1

    :try_start_50
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    new-array v2, v2, [Ljava/nio/file/CopyOption;

    sget-object v3, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v3, v2, v1

    invoke-static {p1, p0, v2}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_61
    .catchall {:try_start_50 .. :try_end_61} :catchall_77

    :goto_61
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-void

    :catchall_65
    move-exception p0

    :try_start_66
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_6a

    goto :goto_6e

    :catchall_6a
    move-exception p1

    :try_start_6b
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6e
    throw p0

    :cond_6f
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Cannot protect file"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_76
    .catchall {:try_start_6b .. :try_end_76} :catchall_77

    goto :goto_6e

    :catchall_77
    move-exception p0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    throw p0
.end method

.method static synthetic lambda$list$0(Lcom/dofamine/oxide/ProfileStore$Entry;Lcom/dofamine/oxide/ProfileStore$Entry;)I
    .registers 4

    .line 16
    iget-wide v0, p1, Lcom/dofamine/oxide/ProfileStore$Entry;->modified:J

    iget-wide p0, p0, Lcom/dofamine/oxide/ProfileStore$Entry;->modified:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static name(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 13
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_9
    sget-object v0, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4e

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->codePointCount(II)I

    move-result v0

    const/16 v2, 0x30

    if-gt v0, v2, :cond_4e

    :goto_22
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v1, v0, :cond_4d

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isISOControl(C)Z

    move-result v0

    if-nez v0, :cond_45

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2f

    if-eq v0, v2, :cond_45

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x5c

    if-eq v0, v2, :cond_45

    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    :cond_45
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid profile name"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4d
    return-object p0

    :cond_4e
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Name must contain 1\u201348 characters"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static pack(Ljava/lang/String;[B)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 14
    invoke-static {p1}, Lcom/dofamine/oxide/ConfigDocument;->parse([B)Lcom/dofamine/oxide/ConfigDocument;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DofamineProfile 1\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v1

    invoke-static {p0}, Lcom/dofamine/oxide/ProfileStore;->name(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0
.end method

.method static read(Ljava/io/File;I)[B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_5
    invoke-static {v0, p1}, Lcom/dofamine/oxide/ConfigDocument;->bounded(Ljava/io/InputStream;I)[B

    move-result-object p0
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_d

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-object p0

    :catchall_d
    move-exception p0

    :try_start_e
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_12

    goto :goto_16

    :catchall_12
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_16
    throw p0
.end method

.method private resolve(Ljava/lang/String;)Ljava/io/File;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    const-string v0, "[a-f0-9-]{36}\\.dofprofile"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_32

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/dofamine/oxide/ProfileStore;->directory:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {p1}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result p1

    if-nez p1, :cond_2a

    iget-object p1, p0, Lcom/dofamine/oxide/ProfileStore;->directory:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2a

    return-object v0

    :cond_2a
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid profile path"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_32
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid profile id"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static unpack([B)Lcom/dofamine/oxide/ProfileStore$Entry;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 15
    array-length v0, p0

    const/16 v1, 0x4e20

    if-gt v0, v1, :cond_6a

    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/16 p0, 0xa

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {v0, p0, v2}, Ljava/lang/String;->indexOf(II)I

    move-result p0

    if-ltz v1, :cond_62

    if-ltz p0, :cond_62

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const-string v3, "DofamineProfile 1"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_62

    :try_start_29
    new-instance v1, Ljava/lang/String;

    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object v3

    invoke-virtual {v0, v2, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v1}, Lcom/dofamine/oxide/ProfileStore;->name(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_40
    .catch Ljava/lang/IllegalArgumentException; {:try_start_29 .. :try_end_40} :catch_59

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    invoke-static {v7}, Lcom/dofamine/oxide/ConfigDocument;->parse([B)Lcom/dofamine/oxide/ConfigDocument;

    new-instance v4, Lcom/dofamine/oxide/ProfileStore$Entry;

    const-string v5, ""

    const-wide/16 v8, 0x0

    invoke-direct/range {v4 .. v9}, Lcom/dofamine/oxide/ProfileStore$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;[BJ)V

    return-object v4

    :catch_59
    move-exception v0

    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid profile name"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_62
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid profile file"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6a
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Profile too large"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method declared-synchronized delete(Lcom/dofamine/oxide/ProfileStore$Entry;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 18
    :try_start_1
    iget-object p1, p1, Lcom/dofamine/oxide/ProfileStore$Entry;->id:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/ProfileStore;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_17

    if-eqz p1, :cond_f

    monitor-exit p0

    return-void

    :cond_f
    :try_start_f
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Cannot delete profile"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 18
    :catchall_17
    move-exception p1

    monitor-exit p0
    :try_end_19
    .catchall {:try_start_f .. :try_end_19} :catchall_17

    throw p1
.end method

.method declared-synchronized list()Ljava/util/List;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/dofamine/oxide/ProfileStore$Entry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 16
    :try_start_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Lcom/dofamine/oxide/ProfileStore;->directory:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_59

    array-length v3, v2

    const/4 v0, 0x0

    move v4, v0

    :goto_11
    if-ge v4, v3, :cond_4f

    aget-object v0, v2, v4

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "[a-f0-9-]{36}\\.dofprofile"

    invoke-virtual {v5, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4c

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    invoke-static {v5}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result v5
    :try_end_29
    .catchall {:try_start_1 .. :try_end_29} :catchall_61

    if-eqz v5, :cond_2c

    goto :goto_4c

    :cond_2c
    const/16 v5, 0x4e20

    :try_start_2e
    invoke-static {v0, v5}, Lcom/dofamine/oxide/ProfileStore;->read(Ljava/io/File;I)[B

    move-result-object v5

    invoke-static {v5}, Lcom/dofamine/oxide/ProfileStore;->unpack([B)Lcom/dofamine/oxide/ProfileStore$Entry;

    move-result-object v5

    new-instance v6, Lcom/dofamine/oxide/ProfileStore$Entry;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v5, Lcom/dofamine/oxide/ProfileStore$Entry;->name:Ljava/lang/String;

    iget-object v9, v5, Lcom/dofamine/oxide/ProfileStore$Entry;->config:[B

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    invoke-direct/range {v6 .. v11}, Lcom/dofamine/oxide/ProfileStore$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;[BJ)V

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_4a
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_4a} :catch_4b
    .catchall {:try_start_2e .. :try_end_4a} :catchall_61

    goto :goto_4c

    :catch_4b
    move-exception v0

    :cond_4c
    :goto_4c
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    :cond_4f
    :try_start_4f
    new-instance v0, Lcom/dofamine/oxide/ProfileStore$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/dofamine/oxide/ProfileStore$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v1, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V
    :try_end_57
    .catchall {:try_start_4f .. :try_end_57} :catchall_61

    monitor-exit p0

    return-object v1

    :cond_59
    :try_start_59
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cannot list profiles"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 16
    :catchall_61
    move-exception v0

    monitor-exit p0
    :try_end_63
    .catchall {:try_start_59 .. :try_end_63} :catchall_61

    throw v0
.end method

.method declared-synchronized save(Ljava/lang/String;[BZ)Lcom/dofamine/oxide/ProfileStore$Entry;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 17
    :try_start_1
    invoke-static {p1}, Lcom/dofamine/oxide/ProfileStore;->name(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/dofamine/oxide/ProfileStore;->list()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_e
    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/dofamine/oxide/ProfileStore$Entry;

    iget-object v4, v3, Lcom/dofamine/oxide/ProfileStore$Entry;->name:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_e

    move-object v1, v3

    goto :goto_e

    :cond_24
    if-eqz v1, :cond_31

    if-eqz p3, :cond_29

    goto :goto_31

    :cond_29
    new-instance p1, Ljava/io/IOException;

    const-string p2, "A profile with this name already exists"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_30
    throw p1

    :cond_31
    :goto_31
    if-nez v1, :cond_44

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/16 p3, 0x20

    if-ge p1, p3, :cond_3c

    goto :goto_44

    :cond_3c
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Profile limit: 32"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_30

    :cond_44
    :goto_44
    if-nez v1, :cond_5e

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ".dofprofile"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_60

    :cond_5e
    iget-object p1, v1, Lcom/dofamine/oxide/ProfileStore$Entry;->id:Ljava/lang/String;

    :goto_60
    move-object v1, p1

    new-instance p1, Ljava/io/File;

    iget-object p3, p0, Lcom/dofamine/oxide/ProfileStore;->directory:Ljava/io/File;

    invoke-direct {p1, p3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, p2}, Lcom/dofamine/oxide/ProfileStore;->pack(Ljava/lang/String;[B)[B

    move-result-object p3

    invoke-static {p1, p3}, Lcom/dofamine/oxide/ProfileStore;->atomic(Ljava/io/File;[B)V

    new-instance v0, Lcom/dofamine/oxide/ProfileStore$Entry;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    move-object v3, p2

    invoke-direct/range {v0 .. v5}, Lcom/dofamine/oxide/ProfileStore$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;[BJ)V
    :try_end_79
    .catchall {:try_start_1 .. :try_end_79} :catchall_7b

    monitor-exit p0

    return-object v0

    .line 17
    :catchall_7b
    move-exception v0

    move-object p1, v0

    :try_start_7d
    monitor-exit p0
    :try_end_7e
    .catchall {:try_start_7d .. :try_end_7e} :catchall_7b

    throw p1
.end method

###### Class com.dofamine.oxide.ProfileStore.Entry (com.dofamine.oxide.ProfileStore$Entry)
.class final Lcom/dofamine/oxide/ProfileStore$Entry;
.super Ljava/lang/Object;
.source "ProfileStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/ProfileStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field final config:[B

.field final id:Ljava/lang/String;

.field final modified:J

.field final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;[BJ)V
    .registers 6

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/ProfileStore$Entry;->id:Ljava/lang/String;

    iput-object p2, p0, Lcom/dofamine/oxide/ProfileStore$Entry;->name:Ljava/lang/String;

    iput-object p3, p0, Lcom/dofamine/oxide/ProfileStore$Entry;->config:[B

    iput-wide p4, p0, Lcom/dofamine/oxide/ProfileStore$Entry;->modified:J

    return-void
.end method

###### Class com.dofamine.oxide.ProfileStore$$ExternalSyntheticLambda0 (com.dofamine.oxide.ProfileStore$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/dofamine/oxide/ProfileStore$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 0
    check-cast p1, Lcom/dofamine/oxide/ProfileStore$Entry;

    check-cast p2, Lcom/dofamine/oxide/ProfileStore$Entry;

    invoke-static {p1, p2}, Lcom/dofamine/oxide/ProfileStore;->lambda$list$0(Lcom/dofamine/oxide/ProfileStore$Entry;Lcom/dofamine/oxide/ProfileStore$Entry;)I

    move-result p1

    return p1
.end method
