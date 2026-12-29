###### Class com.dofamine.oxide.StartupTrace (com.dofamine.oxide.StartupTrace)
.class final Lcom/dofamine/oxide/StartupTrace;
.super Ljava/lang/Object;
.source "StartupTrace.java"


# static fields
.field private static final firstCrash:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static installed:Z

.field private static stage:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 14
    const-string v0, "not_started"

    sput-object v0, Lcom/dofamine/oxide/StartupTrace;->stage:Ljava/lang/String;

    .line 15
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/dofamine/oxide/StartupTrace;->firstCrash:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static declared-synchronized install(Landroid/content/Context;)V
    .registers 4

    const-class v0, Lcom/dofamine/oxide/StartupTrace;

    monitor-enter v0

    .line 35
    :try_start_3
    sget-boolean v1, Lcom/dofamine/oxide/StartupTrace;->installed:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_1a

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    :cond_9
    const/4 v1, 0x1

    :try_start_a
    sput-boolean v1, Lcom/dofamine/oxide/StartupTrace;->installed:Z

    .line 36
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v1

    .line 37
    new-instance v2, Lcom/dofamine/oxide/StartupTrace$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v1}, Lcom/dofamine/oxide/StartupTrace$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v2}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    :try_end_18
    .catchall {:try_start_a .. :try_end_18} :catchall_1a

    .line 43
    monitor-exit v0

    return-void

    .line 34
    :catchall_1a
    move-exception p0

    :try_start_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1a

    throw p0
.end method

.method static synthetic lambda$install$0(Landroid/content/Context;Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 4

    .line 39
    invoke-static {p0, p2, p3}, Lcom/dofamine/oxide/StartupTrace;->recordCrash(Landroid/content/Context;Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 40
    if-eqz p1, :cond_9

    invoke-interface {p1, p2, p3}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    goto :goto_15

    .line 41
    :cond_9
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p0

    invoke-static {p0}, Landroid/os/Process;->killProcess(I)V

    const/16 p0, 0xa

    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    .line 42
    :goto_15
    return-void
.end method

.method static synthetic lambda$mark$0(Ljava/io/File;Ljava/lang/String;)Z
    .registers 2

    .line 29
    const-string p0, ".properties"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$report$0(Ljava/io/File;Ljava/lang/String;)Z
    .registers 2

    .line 61
    const-string p0, ".properties"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static declared-synchronized mark(Landroid/content/Context;Ljava/lang/String;)V
    .registers 9

    const-class v0, Lcom/dofamine/oxide/StartupTrace;

    monitor-enter v0

    .line 17
    :try_start_3
    sput-object p1, Lcom/dofamine/oxide/StartupTrace;->stage:Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_e1

    .line 19
    :try_start_5
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lcom/dofamine/oxide/UnifiedBridge;->directory(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    const-string v2, "startup"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 20
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_1e

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result p0
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_1a} :catch_d1
    .catchall {:try_start_5 .. :try_end_1a} :catchall_e1

    if-nez p0, :cond_1e

    monitor-exit v0

    return-void

    .line 21
    :cond_1e
    :try_start_1e
    new-instance p0, Ljava/util/Properties;

    invoke-direct {p0}, Ljava/util/Properties;-><init>()V

    const-string v2, "stage"

    invoke-virtual {p0, v2, p1}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 22
    const-string v2, "pid"

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 23
    const-string v2, "time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 24
    const-string v2, "uptime"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 25
    new-instance v2, Landroid/util/AtomicFile;

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "process-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".properties"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 26
    invoke-virtual {v2}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v3
    :try_end_7a
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_7a} :catch_d1
    .catchall {:try_start_1e .. :try_end_7a} :catchall_e1

    .line 27
    :try_start_7a
    const-string v4, "Non Root startup; local diagnostics only"

    invoke-virtual {p0, v3, v4}, Ljava/util/Properties;->store(Ljava/io/OutputStream;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_82
    .catch Ljava/io/IOException; {:try_start_7a .. :try_end_82} :catch_83
    .catch Ljava/lang/Exception; {:try_start_7a .. :try_end_82} :catch_d1
    .catchall {:try_start_7a .. :try_end_82} :catchall_e1

    goto :goto_87

    .line 28
    :catch_83
    move-exception p0

    :try_start_84
    invoke-virtual {v2, v3}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    :goto_87
    nop

    .line 29
    new-instance p0, Lcom/dofamine/oxide/StartupTrace$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lcom/dofamine/oxide/StartupTrace$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v1, p0}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p0

    .line 30
    if-eqz p0, :cond_d9

    array-length v2, p0

    const/16 v3, 0xc

    if-le v2, v3, :cond_d9

    new-instance v2, Lcom/dofamine/oxide/StartupTrace$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/dofamine/oxide/StartupTrace$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v2}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Comparator;->reversed()Ljava/util/Comparator;

    move-result-object v2

    invoke-static {p0, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    :goto_a8
    array-length v2, p0

    if-ge v3, v2, :cond_d9

    new-instance v2, Ljava/io/File;

    aget-object v4, p0, v3

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "process-"

    const-string v6, "java-"

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    const-string v5, ".properties"

    const-string v6, ".txt"

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    aget-object v2, p0, v3

    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_ce
    .catch Ljava/lang/Exception; {:try_start_84 .. :try_end_ce} :catch_d1
    .catchall {:try_start_84 .. :try_end_ce} :catchall_e1

    add-int/lit8 v3, v3, 0x1

    goto :goto_a8

    .line 31
    :catch_d1
    move-exception p0

    :try_start_d2
    const-string v1, "DofamineStartup"

    const-string v2, "Cannot persist startup phase"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_d9
    nop

    .line 32
    const-string p0, "DofamineStartup"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_df
    .catchall {:try_start_d2 .. :try_end_df} :catchall_e1

    .line 33
    monitor-exit v0

    return-void

    .line 16
    :catchall_e1
    move-exception p0

    :try_start_e2
    monitor-exit v0
    :try_end_e3
    .catchall {:try_start_e2 .. :try_end_e3} :catchall_e1

    throw p0
.end method

.method static declared-synchronized recordCrash(Landroid/content/Context;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 10

    const-class v0, Lcom/dofamine/oxide/StartupTrace;

    monitor-enter v0

    .line 45
    :try_start_3
    sget-object v1, Lcom/dofamine/oxide/StartupTrace;->firstCrash:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_a1

    if-nez v1, :cond_f

    monitor-exit v0

    return-void

    .line 47
    :cond_f
    :try_start_f
    sget-object v1, Lcom/dofamine/oxide/StartupTrace;->stage:Ljava/lang/String;

    .line 48
    if-nez p1, :cond_16

    const-string p1, "?"

    goto :goto_1a

    :cond_16
    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p1

    :goto_1a
    invoke-static {p1, v1, p2}, Lcom/dofamine/oxide/JavaCrashSummary;->format(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    .line 49
    new-instance v2, Ljava/io/File;

    invoke-static {p0}, Lcom/dofamine/oxide/UnifiedBridge;->directory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    const-string v4, "startup"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 50
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_37

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v3
    :try_end_33
    .catchall {:try_start_f .. :try_end_33} :catchall_9d

    if-nez v3, :cond_37

    monitor-exit v0

    return-void

    .line 51
    :cond_37
    :try_start_37
    new-instance v3, Landroid/util/AtomicFile;

    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "java-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".txt"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v3, v4}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 52
    invoke-virtual {v3}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v2
    :try_end_62
    .catchall {:try_start_37 .. :try_end_62} :catchall_9d

    .line 53
    :try_start_62
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v3, v2}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_6e
    .catch Ljava/io/IOException; {:try_start_62 .. :try_end_6e} :catch_6f
    .catchall {:try_start_62 .. :try_end_6e} :catchall_9d

    goto :goto_73

    .line 54
    :catch_6f
    move-exception p1

    :try_start_70
    invoke-virtual {v3, v2}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    :goto_73
    nop

    .line 55
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "java_crash:"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " after "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/dofamine/oxide/StartupTrace;->mark(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_9c
    .catchall {:try_start_70 .. :try_end_9c} :catchall_9d

    goto :goto_9e

    .line 56
    :catchall_9d
    move-exception p0

    :goto_9e
    nop

    .line 57
    monitor-exit v0

    return-void

    .line 44
    :catchall_a1
    move-exception p0

    :try_start_a2
    monitor-exit v0
    :try_end_a3
    .catchall {:try_start_a2 .. :try_end_a3} :catchall_a1

    throw p0
.end method

.method static report(Landroid/content/Context;)Ljava/lang/String;
    .registers 15

    .line 59
    const-string v0, " \u00b7 "

    const-string v1, "?"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\n\n\u042d\u0442\u0430\u043f\u044b \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0445 \u0437\u0430\u043f\u0443\u0441\u043a\u043e\u0432 Non Root:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 60
    new-instance v3, Ljava/io/File;

    invoke-static {p0}, Lcom/dofamine/oxide/UnifiedBridge;->directory(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    const-string v4, "startup"

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 61
    new-instance p0, Lcom/dofamine/oxide/StartupTrace$$ExternalSyntheticLambda2;

    invoke-direct {p0}, Lcom/dofamine/oxide/StartupTrace$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v3, p0}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p0

    .line 62
    if-eqz p0, :cond_13a

    array-length v4, p0

    if-nez v4, :cond_26

    goto/16 :goto_13a

    .line 63
    :cond_26
    new-instance v4, Lcom/dofamine/oxide/StartupTrace$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Lcom/dofamine/oxide/StartupTrace$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v4}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Comparator;->reversed()Ljava/util/Comparator;

    move-result-object v4

    invoke-static {p0, v4}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 64
    nop

    .line 65
    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    :goto_3a
    const/4 v7, 0x6

    array-length v8, p0

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    if-ge v5, v7, :cond_135

    :try_start_42
    new-instance v7, Landroid/util/AtomicFile;

    aget-object v8, p0, v5

    invoke-direct {v7, v8}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    invoke-virtual {v7}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v7
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_4d} :catch_130

    .line 66
    :try_start_4d
    new-instance v8, Ljava/util/Properties;

    invoke-direct {v8}, Ljava/util/Properties;-><init>()V

    invoke-virtual {v8, v7}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V

    .line 67
    const-string v9, "\nPID "

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "pid"

    invoke-virtual {v8, v10, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 68
    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "stage"

    invoke-virtual {v8, v10, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 69
    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    new-instance v10, Ljava/text/SimpleDateFormat;

    const-string v11, "dd.MM HH:mm:ss"

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v10, v11, v12}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v11, Ljava/util/Date;

    const-string v12, "time"

    const-string v13, "0"

    invoke-virtual {v8, v12, v13}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v12

    invoke-direct {v11, v12, v13}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v10, v11}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    new-instance v8, Ljava/io/File;

    aget-object v9, p0, v5

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "process-"

    const-string v11, "java-"

    invoke-virtual {v9, v10, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    const-string v10, ".properties"

    const-string v11, ".txt"

    invoke-virtual {v9, v10, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v3, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 71
    const/4 v9, 0x2

    if-ge v6, v9, :cond_11e

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-eqz v9, :cond_11e

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v9

    const-wide/32 v11, 0xc350

    cmp-long v9, v9, v11

    if-gtz v9, :cond_11e

    .line 72
    const/16 v9, 0x1000

    new-array v9, v9, [B

    new-instance v10, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v10}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 73
    new-instance v11, Landroid/util/AtomicFile;

    invoke-direct {v11, v8}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    invoke-virtual {v11}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v8
    :try_end_d9
    .catchall {:try_start_4d .. :try_end_d9} :catchall_124

    :goto_d9
    :try_start_d9
    invoke-virtual {v8, v9}, Ljava/io/InputStream;->read([B)I

    move-result v11

    const/4 v12, -0x1

    if-eq v11, v12, :cond_f6

    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v12

    add-int/2addr v12, v11

    const v13, 0xc350

    if-gt v12, v13, :cond_ee

    invoke-virtual {v10, v9, v4, v11}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_d9

    :cond_ee
    new-instance v9, Ljava/io/IOException;

    const-string v10, "Java stack size limit"

    invoke-direct {v9, v10}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v9
    :try_end_f6
    .catchall {:try_start_d9 .. :try_end_f6} :catchall_112

    :cond_f6
    if-eqz v8, :cond_fb

    :try_start_f8
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V

    .line 74
    :cond_fb
    const-string v8, "\n"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    new-instance v9, Ljava/lang/String;

    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v10

    sget-object v11, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v9, v10, v11}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_10f
    .catchall {:try_start_f8 .. :try_end_10f} :catchall_124

    add-int/lit8 v6, v6, 0x1

    goto :goto_11e

    .line 73
    :catchall_112
    move-exception v9

    if-eqz v8, :cond_11d

    :try_start_115
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_118
    .catchall {:try_start_115 .. :try_end_118} :catchall_119

    goto :goto_11d

    :catchall_119
    move-exception v8

    :try_start_11a
    invoke-virtual {v9, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_11d
    :goto_11d
    throw v9
    :try_end_11e
    .catchall {:try_start_11a .. :try_end_11e} :catchall_124

    .line 76
    :cond_11e
    :goto_11e
    if-eqz v7, :cond_131

    :try_start_120
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_123
    .catch Ljava/lang/Exception; {:try_start_120 .. :try_end_123} :catch_130

    goto :goto_131

    .line 65
    :catchall_124
    move-exception v8

    if-eqz v7, :cond_12f

    :try_start_127
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_12a
    .catchall {:try_start_127 .. :try_end_12a} :catchall_12b

    goto :goto_12f

    :catchall_12b
    move-exception v7

    :try_start_12c
    invoke-virtual {v8, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_12f
    :goto_12f
    throw v8
    :try_end_130
    .catch Ljava/lang/Exception; {:try_start_12c .. :try_end_130} :catch_130

    .line 76
    :catch_130
    move-exception v7

    .line 65
    :cond_131
    :goto_131
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_3a

    .line 77
    :cond_135
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 62
    :cond_13a
    :goto_13a
    const-string p0, " \u043d\u0435\u0442 \u0437\u0430\u043f\u0438\u0441\u0435\u0439"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

###### Class com.dofamine.oxide.StartupTrace$$ExternalSyntheticLambda0 (com.dofamine.oxide.StartupTrace$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/dofamine/oxide/StartupTrace$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/io/FilenameFilter;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/io/File;Ljava/lang/String;)Z
    .registers 3

    .line 0
    invoke-static {p1, p2}, Lcom/dofamine/oxide/StartupTrace;->lambda$mark$0(Ljava/io/File;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

###### Class com.dofamine.oxide.StartupTrace$$ExternalSyntheticLambda2 (com.dofamine.oxide.StartupTrace$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/dofamine/oxide/StartupTrace$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/io/FilenameFilter;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/io/File;Ljava/lang/String;)Z
    .registers 3

    .line 0
    invoke-static {p1, p2}, Lcom/dofamine/oxide/StartupTrace;->lambda$report$0(Ljava/io/File;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

###### Class com.dofamine.oxide.StartupTrace$$ExternalSyntheticLambda3 (com.dofamine.oxide.StartupTrace$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/dofamine/oxide/StartupTrace$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/StartupTrace$$ExternalSyntheticLambda3;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/dofamine/oxide/StartupTrace$$ExternalSyntheticLambda3;->f$1:Ljava/lang/Thread$UncaughtExceptionHandler;

    return-void
.end method


# virtual methods
.method public final uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/StartupTrace$$ExternalSyntheticLambda3;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/dofamine/oxide/StartupTrace$$ExternalSyntheticLambda3;->f$1:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-static {v0, v1, p1, p2}, Lcom/dofamine/oxide/StartupTrace;->lambda$install$0(Landroid/content/Context;Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method
