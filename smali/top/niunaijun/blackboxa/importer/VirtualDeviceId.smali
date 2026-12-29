###### Class top.niunaijun.blackboxa.importer.VirtualDeviceId (top.niunaijun.blackboxa.importer.VirtualDeviceId)
.class public final Ltop/niunaijun/blackboxa/importer/VirtualDeviceId;
.super Ljava/lang/Object;
.source "VirtualDeviceId.java"


# static fields
.field private static final GAME:Ljava/lang/String; = "com.catsbit.oxidesurvivalisland"

.field private static final RANDOM:Ljava/security/SecureRandom;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 15
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Ltop/niunaijun/blackboxa/importer/VirtualDeviceId;->RANDOM:Ljava/security/SecureRandom;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static file(I)Ljava/io/File;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 18
    if-ltz p0, :cond_49

    const/16 v0, 0x270f

    if-gt p0, v0, :cond_49

    .line 19
    const-string v0, "top.niunaijun.blackbox.core.env.BEnvironment"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getSystemDir"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 20
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "device-id/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "/"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "com.catsbit.oxidesurvivalisland"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ".id"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v0, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1

    .line 18
    :cond_49
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid virtual user"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static guestUser()I
    .registers 3

    .line 40
    const/4 v0, -0x1

    :try_start_1
    const-string v1, "com.catsbit.oxidesurvivalisland"

    const-string v2, "getAppPackageName"

    invoke-static {v2}, Ltop/niunaijun/blackboxa/importer/VirtualDeviceId;->thread(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    const-string v1, "getUserId"

    invoke-static {v1}, Ltop/niunaijun/blackboxa/importer/VirtualDeviceId;->thread(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1b} :catch_1c

    :cond_1b
    return v0

    .line 41
    :catch_1c
    move-exception v1

    return v0
.end method

.method public static intercept(Ljava/lang/reflect/Method;[Ljava/lang/Object;)[Ljava/lang/Object;
    .registers 11

    .line 51
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "call"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_16

    invoke-static {p1}, Ltop/niunaijun/blackboxa/importer/VirtualDeviceId;->isGet([Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    move v0, v1

    goto :goto_17

    :cond_16
    move v0, v2

    .line 52
    :goto_17
    nop

    .line 53
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v3, "query"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v3, 0x0

    if-eqz p0, :cond_62

    if-eqz p1, :cond_62

    .line 54
    move p0, v2

    :goto_28
    array-length v4, p1

    if-ge p0, v4, :cond_62

    aget-object v4, p1, p0

    instance-of v4, v4, Landroid/net/Uri;

    if-eqz v4, :cond_5f

    .line 55
    aget-object v4, p1, p0

    check-cast v4, Landroid/net/Uri;

    .line 56
    const-string v5, "settings"

    invoke-virtual {v4}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4f

    const-string v5, "/secure/android_id"

    invoke-virtual {v4}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4f

    move v4, v1

    goto :goto_50

    :cond_4f
    move v4, v2

    .line 57
    :goto_50
    add-int/2addr p0, v1

    array-length v5, p1

    if-ge p0, v5, :cond_63

    aget-object v5, p1, p0

    instance-of v5, v5, [Ljava/lang/String;

    if-eqz v5, :cond_63

    aget-object p0, p1, p0

    check-cast p0, [Ljava/lang/String;

    goto :goto_64

    .line 54
    :cond_5f
    add-int/lit8 p0, p0, 0x1

    goto :goto_28

    .line 61
    :cond_62
    move v4, v2

    :cond_63
    move-object p0, v3

    :goto_64
    if-nez v0, :cond_69

    if-nez v4, :cond_69

    return-object v3

    .line 63
    :cond_69
    :try_start_69
    invoke-static {}, Ltop/niunaijun/blackboxa/importer/VirtualDeviceId;->requestedId()Ljava/lang/String;

    move-result-object p1
    :try_end_6d
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_6d} :catch_c9

    if-nez p1, :cond_70

    return-object v3

    .line 64
    :cond_70
    const-string v4, "value"

    if-eqz v0, :cond_81

    :try_start_74
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {p0, v4, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_74 .. :try_end_80} :catch_c9

    return-object p0

    .line 65
    :cond_81
    const-string v0, "name"

    const-string v5, "_id"

    if-nez p0, :cond_8b

    :try_start_87
    filled-new-array {v5, v0, v4}, [Ljava/lang/String;

    move-result-object p0

    .line 66
    :cond_8b
    array-length v6, p0

    new-array v6, v6, [Ljava/lang/Object;

    .line 67
    move v7, v2

    :goto_8f
    array-length v8, p0

    if-ge v7, v8, :cond_bc

    .line 68
    aget-object v8, p0, v7

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v6, v7

    goto :goto_b8

    .line 69
    :cond_a1
    aget-object v8, p0, v7

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_ae

    const-string v8, "android_id"

    aput-object v8, v6, v7

    goto :goto_b8

    .line 70
    :cond_ae
    aget-object v8, p0, v7

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_bb

    aput-object p1, v6, v7

    .line 67
    :goto_b8
    add-int/lit8 v7, v7, 0x1

    goto :goto_8f

    .line 71
    :cond_bb
    return-object v3

    .line 73
    :cond_bc
    new-instance p1, Landroid/database/MatrixCursor;

    invoke-direct {p1, p0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;I)V

    invoke-virtual {p1, v6}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p0
    :try_end_c8
    .catch Ljava/lang/Exception; {:try_start_87 .. :try_end_c8} :catch_c9

    return-object p0

    .line 74
    :catch_c9
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Virtual Android ID unavailable"

    invoke-direct {p1, v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static isGet([Ljava/lang/Object;)Z
    .registers 5

    .line 45
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 46
    :cond_4
    move v1, v0

    :goto_5
    add-int/lit8 v2, v1, 0x1

    array-length v3, p0

    if-ge v2, v3, :cond_22

    const-string v3, "GET_secure"

    aget-object v1, p0, v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    const-string v1, "android_id"

    aget-object v3, p0, v2

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    const/4 p0, 0x1

    return p0

    :cond_20
    move v1, v2

    goto :goto_5

    .line 47
    :cond_22
    return v0
.end method

.method public static prepare()V
    .registers 4

    .line 79
    :try_start_0
    invoke-static {}, Ltop/niunaijun/blackboxa/importer/VirtualDeviceId;->requestedId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 80
    :cond_7
    const-string v0, "android.provider.Settings$Secure"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 81
    const-string v1, "sNameValueCache"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 82
    if-nez v0, :cond_1f

    return-void

    .line 83
    :cond_1f
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "mValues"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 84
    monitor-enter v0
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2d} :catch_41

    :try_start_2d
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Ljava/util/Map;

    if-eqz v2, :cond_3c

    check-cast v1, Ljava/util/Map;

    const-string v2, "android_id"

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3c
    monitor-exit v0

    .line 85
    goto :goto_49

    .line 84
    :catchall_3e
    move-exception v1

    monitor-exit v0
    :try_end_40
    .catchall {:try_start_2d .. :try_end_40} :catchall_3e

    :try_start_40
    throw v1
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_40 .. :try_end_41} :catch_41

    .line 85
    :catch_41
    move-exception v0

    const-string v1, "BBVirtualId"

    const-string v2, "Could not clear cached Android ID"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 86
    :goto_49
    return-void
.end method

.method static read(I)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 23
    invoke-static {p0}, Ltop/niunaijun/blackboxa/importer/VirtualDeviceId;->file(I)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2a

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".bak"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2a

    const/4 p0, 0x0

    return-object p0

    .line 24
    :cond_2a
    const/16 v0, 0x41

    new-array v0, v0, [B

    .line 25
    new-instance v1, Landroid/util/AtomicFile;

    invoke-direct {v1, p0}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object p0

    :try_start_37
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1
    :try_end_3b
    .catchall {:try_start_37 .. :try_end_3b} :catchall_66

    if-eqz p0, :cond_40

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 26
    :cond_40
    if-gez v1, :cond_45

    const-string p0, ""

    goto :goto_51

    :cond_45
    new-instance p0, Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "US-ASCII"

    invoke-direct {p0, v0, v2, v1, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 27
    :goto_51
    const/16 v0, 0x20

    if-gt v1, v0, :cond_5e

    const-string v0, "[0-9a-f]{16}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5e

    .line 28
    return-object p0

    .line 27
    :cond_5e
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid stored virtual Android ID"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 25
    :catchall_66
    move-exception v0

    if-eqz p0, :cond_71

    :try_start_69
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_6c
    .catchall {:try_start_69 .. :try_end_6c} :catchall_6d

    goto :goto_71

    :catchall_6d
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_71
    :goto_71
    throw v0
.end method

.method private static requestedId()Ljava/lang/String;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 43
    invoke-static {}, Ltop/niunaijun/blackboxa/importer/VirtualDeviceId;->guestUser()I

    move-result v0

    if-gez v0, :cond_8

    const/4 v0, 0x0

    goto :goto_c

    :cond_8
    invoke-static {v0}, Ltop/niunaijun/blackboxa/importer/VirtualDeviceId;->read(I)Ljava/lang/String;

    move-result-object v0

    :goto_c
    return-object v0
.end method

.method public static declared-synchronized rotate(I)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Ltop/niunaijun/blackboxa/importer/VirtualDeviceId;

    monitor-enter v0

    .line 31
    :try_start_3
    invoke-static {p0}, Ltop/niunaijun/blackboxa/importer/VirtualDeviceId;->file(I)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 32
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_20

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_18

    goto :goto_20

    :cond_18
    new-instance p0, Ljava/io/IOException;

    const-string v1, "Cannot create virtual device identity"

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 33
    :cond_20
    :goto_20
    const/16 v1, 0x8

    new-array v2, v1, [B

    sget-object v3, Ltop/niunaijun/blackboxa/importer/VirtualDeviceId;->RANDOM:Ljava/security/SecureRandom;

    invoke-virtual {v3, v2}, Ljava/security/SecureRandom;->nextBytes([B)V

    new-instance v3, Ljava/lang/StringBuilder;

    const/16 v4, 0x10

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 34
    const/4 v4, 0x0

    :goto_31
    if-ge v4, v1, :cond_50

    aget-byte v5, v2, v4

    const-string v6, "0123456789abcdef"

    ushr-int/lit8 v7, v5, 0x4

    and-int/lit8 v7, v7, 0xf

    invoke-virtual {v6, v7}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v6, "0123456789abcdef"

    and-int/lit8 v5, v5, 0xf

    invoke-virtual {v6, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_31

    .line 35
    :cond_50
    new-instance v1, Landroid/util/AtomicFile;

    invoke-direct {v1, p0}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object p0
    :try_end_59
    .catchall {:try_start_3 .. :try_end_59} :catchall_74

    .line 36
    :try_start_59
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "US-ASCII"

    invoke-virtual {v2, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v1, p0}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_69
    .catch Ljava/io/IOException; {:try_start_59 .. :try_end_69} :catch_6f
    .catchall {:try_start_59 .. :try_end_69} :catchall_74

    .line 37
    :try_start_69
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_6d
    .catchall {:try_start_69 .. :try_end_6d} :catchall_74

    monitor-exit v0

    return-object p0

    .line 36
    :catch_6f
    move-exception v2

    :try_start_70
    invoke-virtual {v1, p0}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    throw v2

    .line 30
    :catchall_74
    move-exception p0

    monitor-exit v0
    :try_end_76
    .catchall {:try_start_70 .. :try_end_76} :catchall_74

    throw p0
.end method

.method private static thread(Ljava/lang/String;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    const-string v0, "top.niunaijun.blackbox.app.BActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    const/4 v0, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
