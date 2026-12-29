###### Class com.dofamine.oxide.NonRootRuntime (com.dofamine.oxide.NonRootRuntime)
.class final Lcom/dofamine/oxide/NonRootRuntime;
.super Ljava/lang/Object;
.source "NonRootRuntime.java"


# static fields
.field private static final main:Landroid/os/Handler;

.field private static volatile running:Z

.field private static volatile starting:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 11
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/dofamine/oxide/NonRootRuntime;->main:Landroid/os/Handler;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static declared-synchronized attach(Landroid/app/Activity;)V
    .registers 10

    const-class v0, Lcom/dofamine/oxide/NonRootRuntime;

    monitor-enter v0

    .line 14
    const/4 v1, 0x0

    :try_start_4
    const-string v2, "top.niunaijun.blackbox.app.BActivityThread"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 15
    const-string v3, "com.catsbit.oxidesurvivalisland"

    const-string v4, "getAppPackageName"

    new-array v5, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v1, [Ljava/lang/Object;

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e9

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "getUserId"

    new-array v5, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v6, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3b

    goto/16 :goto_e9

    .line 17
    :cond_3b
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.catsbit.oxidesurvivalisland.OxideActivity"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_49} :catch_ef
    .catch Ljava/lang/LinkageError; {:try_start_4 .. :try_end_49} :catch_ed
    .catchall {:try_start_4 .. :try_end_49} :catchall_eb

    if-nez v2, :cond_4d

    monitor-exit v0

    return-void

    .line 18
    :cond_4d
    :try_start_4d
    sget-boolean v2, Lcom/dofamine/oxide/NonRootRuntime;->starting:Z

    if-nez v2, :cond_e4

    sget-boolean v2, Lcom/dofamine/oxide/NonRootRuntime;->running:Z

    if-eqz v2, :cond_57

    goto/16 :goto_e4

    .line 19
    :cond_57
    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->host()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/dofamine/oxide/UnifiedBridge;->read(Landroid/content/Context;)Ljava/util/Properties;

    move-result-object v3

    .line 20
    const-string v4, "DofamineNonRoot"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Oxide ready; requested="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "enabled"

    const-string v7, "false"

    invoke-virtual {v3, v6, v7}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 21
    const-string v4, "enabled"

    const-string v5, "false"

    invoke-virtual {v3, v4, v5}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v4

    .line 22
    invoke-static {v2}, Lcom/dofamine/oxide/StartupTrace;->install(Landroid/content/Context;)V

    if-eqz v4, :cond_93

    const-string v5, "guest_activity_created"

    goto :goto_95

    :cond_93
    const-string v5, "game_only_activity_created"

    :goto_95
    invoke-static {v2, v5}, Lcom/dofamine/oxide/StartupTrace;->mark(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_98
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_98} :catch_ef
    .catch Ljava/lang/LinkageError; {:try_start_4d .. :try_end_98} :catch_ed
    .catchall {:try_start_4d .. :try_end_98} :catchall_eb

    .line 23
    if-nez v4, :cond_9c

    monitor-exit v0

    return-void

    .line 24
    :cond_9c
    :try_start_9c
    invoke-static {v2}, Lcom/dofamine/oxide/UnifiedBridge;->requireNonRootCompatibility(Landroid/content/Context;)V

    .line 25
    const/4 v4, 0x1

    sput-boolean v4, Lcom/dofamine/oxide/NonRootRuntime;->starting:Z

    const-string v4, "vip"

    const-string v5, "false"

    invoke-virtual {v3, v4, v5}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v4

    .line 26
    const-string v5, "game_build"

    const-string v6, ""

    invoke-virtual {v3, v5, v6}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/dofamine/oxide/GameBuild;->fromId(Ljava/lang/String;)Lcom/dofamine/oxide/GameBuild;

    move-result-object v3

    .line 27
    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->gameInfo()Landroid/content/pm/PackageInfo;

    move-result-object v5

    .line 28
    if-eqz v5, :cond_dc

    iget-object v6, v5, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {v5}, Lcom/dofamine/oxide/GameReadiness;->code(Landroid/content/pm/PackageInfo;)J

    move-result-wide v7

    invoke-virtual {v3, v6, v7, v8}, Lcom/dofamine/oxide/GameBuild;->matches(Ljava/lang/String;J)Z

    move-result v5

    if-eqz v5, :cond_dc

    .line 29
    new-instance v5, Ljava/lang/Thread;

    new-instance v6, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda1;

    invoke-direct {v6, v2, v4, p0, v3}, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;ZLandroid/app/Activity;Lcom/dofamine/oxide/GameBuild;)V

    const-string p0, "dofamine-nonroot"

    invoke-direct {v5, v6, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/Thread;->start()V

    goto :goto_119

    .line 28
    :cond_dc
    new-instance p0, Ljava/io/IOException;

    const-string v2, "\u0412\u0435\u0440\u0441\u0438\u044f \u0438\u0433\u0440\u044b \u0438\u0437\u043c\u0435\u043d\u0438\u043b\u0430\u0441\u044c. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u0437\u0430\u043f\u0443\u0441\u043a \u0438 \u0432\u044b\u0431\u0435\u0440\u0438 \u0440\u0435\u043b\u0438\u0437 \u0438\u043b\u0438 \u0431\u0435\u0442\u0443."

    invoke-direct {p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 18
    :cond_e4
    :goto_e4
    invoke-static {v1}, Lcom/dofamine/oxide/VirtualOverlay;->setLauncherVisible(Z)V
    :try_end_e7
    .catch Ljava/lang/Exception; {:try_start_9c .. :try_end_e7} :catch_ef
    .catch Ljava/lang/LinkageError; {:try_start_9c .. :try_end_e7} :catch_ed
    .catchall {:try_start_9c .. :try_end_e7} :catchall_eb

    monitor-exit v0

    return-void

    .line 15
    :cond_e9
    :goto_e9
    monitor-exit v0

    return-void

    .line 13
    :catchall_eb
    move-exception p0

    goto :goto_11c

    .line 30
    :catch_ed
    move-exception p0

    goto :goto_f0

    :catch_ef
    move-exception p0

    :goto_f0
    :try_start_f0
    const-string v2, "DofamineNonRoot"

    const-string v3, "Cannot start runtime"

    invoke-static {v2, v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_f7
    .catchall {:try_start_f0 .. :try_end_f7} :catchall_eb

    :try_start_f7
    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->host()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Non Root: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/dofamine/oxide/NonRootRuntime;->status(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_115
    .catch Ljava/lang/Exception; {:try_start_f7 .. :try_end_115} :catch_116
    .catchall {:try_start_f7 .. :try_end_115} :catchall_eb

    goto :goto_117

    :catch_116
    move-exception p0

    :goto_117
    :try_start_117
    sput-boolean v1, Lcom/dofamine/oxide/NonRootRuntime;->starting:Z
    :try_end_119
    .catchall {:try_start_117 .. :try_end_119} :catchall_eb

    :goto_119
    nop

    .line 31
    monitor-exit v0

    return-void

    .line 13
    :goto_11c
    :try_start_11c
    monitor-exit v0
    :try_end_11d
    .catchall {:try_start_11c .. :try_end_11d} :catchall_eb

    throw p0
.end method

.method private static awaitGameWindow(Landroid/app/Activity;Landroid/content/Context;Ljava/io/File;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 91
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x7530

    add-long/2addr v0, v2

    .line 92
    :goto_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-gez v2, :cond_53

    .line 93
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_4b

    invoke-static {p1}, Lcom/dofamine/oxide/UnifiedBridge;->read(Landroid/content/Context;)Ljava/util/Properties;

    move-result-object v2

    const-string v3, "enabled"

    const-string v4, "false"

    invoke-virtual {v2, v3, v4}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4b

    .line 94
    const/4 v2, 0x2

    new-array v2, v2, [Z

    .line 95
    new-instance v3, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2, p0}, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda0;-><init>([ZLandroid/app/Activity;)V

    invoke-static {v3}, Lcom/dofamine/oxide/UnifiedBridge;->onMain(Ljava/lang/Runnable;)V

    .line 100
    const/4 v3, 0x0

    aget-boolean v3, v2, v3

    if-nez v3, :cond_43

    .line 101
    const/4 v3, 0x1

    aget-boolean v2, v2, v3

    if-eqz v2, :cond_3d

    return-void

    .line 102
    :cond_3d
    const-wide/16 v2, 0x64

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 103
    goto :goto_7

    .line 100
    :cond_43
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u0418\u0433\u0440\u0430 \u0437\u0430\u043a\u0440\u044b\u043b\u0430 \u043e\u043a\u043d\u043e \u0434\u043e \u0437\u0430\u043f\u0443\u0441\u043a\u0430 \u043c\u043e\u0434\u0443\u043b\u044f"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 93
    :cond_4b
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u0417\u0430\u043f\u0443\u0441\u043a \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 104
    :cond_53
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u041e\u043a\u043d\u043e \u0438\u0433\u0440\u044b \u043d\u0435 \u0441\u0442\u0430\u043b\u043e \u0433\u043e\u0442\u043e\u0432\u043e \u0437\u0430 30 \u0441\u0435\u043a\u0443\u043d\u0434. \u041e\u0442\u043a\u0440\u043e\u0439 \u0438\u0433\u0440\u0443 \u043d\u0430 \u043f\u0435\u0440\u0435\u0434\u043d\u0435\u043c \u043f\u043b\u0430\u043d\u0435 \u0438 \u043f\u043e\u0432\u0442\u043e\u0440\u0438 \u0437\u0430\u043f\u0443\u0441\u043a."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$attach$0(Landroid/content/Context;ZLandroid/app/Activity;Lcom/dofamine/oxide/GameBuild;)V
    .registers 4

    .line 29
    invoke-static {p0, p1, p2, p3}, Lcom/dofamine/oxide/NonRootRuntime;->run(Landroid/content/Context;ZLandroid/app/Activity;Lcom/dofamine/oxide/GameBuild;)V

    return-void
.end method

.method static synthetic lambda$awaitGameWindow$0([ZLandroid/app/Activity;)V
    .registers 5

    .line 96
    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_11

    invoke-virtual {p1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_11

    :cond_f
    move v0, v2

    goto :goto_12

    :cond_11
    :goto_11
    move v0, v1

    :goto_12
    aput-boolean v0, p0, v2

    .line 97
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    .line 98
    aget-boolean v0, p0, v2

    if-nez v0, :cond_3f

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-virtual {p1}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-virtual {p1}, Landroid/view/View;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_3f

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    if-lez p1, :cond_3f

    move v2, v1

    :cond_3f
    aput-boolean v2, p0, v1

    .line 99
    return-void
.end method

.method static synthetic lambda$run$0(Ljava/io/File;Landroid/content/Context;Lcom/dofamine/oxide/VirtualOverlay;Ljava/io/File;)V
    .registers 8

    .line 62
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/16 v2, 0x1c2

    if-ge v1, v2, :cond_2d

    sget-boolean v2, Lcom/dofamine/oxide/NonRootRuntime;->starting:Z

    if-eqz v2, :cond_2d

    .line 63
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_23

    const/4 p0, 0x1

    sput-boolean p0, Lcom/dofamine/oxide/NonRootRuntime;->running:Z

    sput-boolean v0, Lcom/dofamine/oxide/NonRootRuntime;->starting:Z

    const-string p0, "runtime_ready"

    invoke-static {p1, p0}, Lcom/dofamine/oxide/StartupTrace;->mark(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/dofamine/oxide/VirtualOverlay;->startInput()V

    const-string p0, "\u0421\u043e\u0444\u0442 \u0437\u0430\u043f\u0443\u0449\u0435\u043d \u0432\u043d\u0443\u0442\u0440\u0438 Oxide \u00b7 Non Root"

    invoke-static {p1, p0}, Lcom/dofamine/oxide/NonRootRuntime;->status(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 64
    :cond_23
    const-wide/16 v2, 0x64

    :try_start_25
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_28
    .catch Ljava/lang/InterruptedException; {:try_start_25 .. :try_end_28} :catch_2b

    .line 62
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 64
    :catch_2b
    move-exception p0

    return-void

    .line 66
    :cond_2d
    sget-boolean p0, Lcom/dofamine/oxide/NonRootRuntime;->starting:Z

    if-eqz p0, :cond_3d

    :try_start_31
    invoke-virtual {p3}, Ljava/io/File;->createNewFile()Z
    :try_end_34
    .catch Ljava/io/IOException; {:try_start_31 .. :try_end_34} :catch_35

    goto :goto_36

    :catch_35
    move-exception p0

    :goto_36
    const-string p0, "Non Root: \u043c\u0435\u043d\u044e \u043d\u0435 \u0443\u0441\u043f\u0435\u043b\u043e \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c\u0441\u044f, \u043f\u043e\u0432\u0442\u043e\u0440\u0438 \u0437\u0430\u043f\u0443\u0441\u043a"

    invoke-static {p1, p0}, Lcom/dofamine/oxide/NonRootRuntime;->status(Landroid/content/Context;Ljava/lang/String;)V

    sput-boolean v0, Lcom/dofamine/oxide/NonRootRuntime;->starting:Z

    .line 67
    :cond_3d
    return-void
.end method

.method static pause(Landroid/app/Activity;)V
    .registers 2

    .line 33
    sget-boolean v0, Lcom/dofamine/oxide/NonRootRuntime;->starting:Z

    if-nez v0, :cond_8

    sget-boolean v0, Lcom/dofamine/oxide/NonRootRuntime;->running:Z

    if-eqz v0, :cond_1c

    :cond_8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "com.catsbit.oxidesurvivalisland.OxideActivity"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1c

    const/4 p0, 0x1

    invoke-static {p0}, Lcom/dofamine/oxide/VirtualOverlay;->setLauncherVisible(Z)V

    .line 34
    :cond_1c
    return-void
.end method

.method private static run(Landroid/content/Context;ZLandroid/app/Activity;Lcom/dofamine/oxide/GameBuild;)V
    .registers 14

    .line 37
    invoke-static {p0}, Lcom/dofamine/oxide/UnifiedBridge;->directory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    const-string v2, "stop"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Ljava/io/File;

    const-string v3, "ready"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 39
    const/4 v3, 0x0

    const/4 v4, 0x0

    :try_start_14
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x1c0

    invoke-static {v5, v6}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V

    .line 40
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    invoke-static {v5}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    invoke-static {v5}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 41
    new-instance v5, Lcom/dofamine/oxide/KeyAccess;

    invoke-direct {v5, p0}, Lcom/dofamine/oxide/KeyAccess;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5}, Lcom/dofamine/oxide/KeyAccess;->hasAccess()Z

    move-result v5

    if-eqz v5, :cond_154

    .line 42
    if-eqz p1, :cond_40

    new-instance v5, Lcom/dofamine/oxide/VipAccess;

    invoke-direct {v5, p0}, Lcom/dofamine/oxide/VipAccess;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5}, Lcom/dofamine/oxide/VipAccess;->prepare()V

    .line 43
    :cond_40
    const-string v5, "waiting_for_game_window"

    invoke-static {p0, v5}, Lcom/dofamine/oxide/StartupTrace;->mark(Landroid/content/Context;Ljava/lang/String;)V

    .line 44
    invoke-static {p2, p0, v1}, Lcom/dofamine/oxide/NonRootRuntime;->awaitGameWindow(Landroid/app/Activity;Landroid/content/Context;Ljava/io/File;)V

    .line 45
    const-string v5, "checking_process_vm"

    invoke-static {p0, v5}, Lcom/dofamine/oxide/StartupTrace;->mark(Landroid/content/Context;Ljava/lang/String;)V

    .line 46
    invoke-static {p0}, Lcom/dofamine/oxide/NonRootRuntime;->verifyProcessVm(Landroid/content/Context;)V

    .line 47
    const-string v5, "checking_native_profile"

    invoke-static {p0, v5}, Lcom/dofamine/oxide/StartupTrace;->mark(Landroid/content/Context;Ljava/lang/String;)V

    .line 48
    nop

    .line 49
    nop

    .line 50
    move v5, v3

    move v6, v5

    :goto_59
    const/16 v7, 0x78

    if-ge v5, v7, :cond_c8

    .line 51
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_c3

    invoke-static {p0}, Lcom/dofamine/oxide/UnifiedBridge;->read(Landroid/content/Context;)Ljava/util/Properties;

    move-result-object v7

    const-string v8, "enabled"

    const-string v9, "false"

    invoke-virtual {v7, v8, v9}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_76

    goto :goto_c3

    .line 52
    :cond_76
    sget-object v7, Lcom/dofamine/oxide/GameBuild;->BETA:Lcom/dofamine/oxide/GameBuild;

    const/4 v8, 0x1

    if-ne p3, v7, :cond_7d

    move v7, v8

    goto :goto_7e

    :cond_7d
    move v7, v3

    :goto_7e
    invoke-static {v7}, Lcom/dofamine/oxide/LicenseBridge;->virtualProbe(Z)Ljava/lang/String;

    move-result-object v7

    .line 53
    const-string v9, "Oxide memory read and profile verified"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8f

    add-int/2addr v6, v8

    const/4 v8, 0x2

    if-lt v6, v8, :cond_90

    goto :goto_c8

    :cond_8f
    move v6, v3

    .line 54
    :cond_90
    const-string v8, "JNI "

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_bd

    .line 55
    const/16 v8, 0x77

    if-eq v5, v8, :cond_a4

    .line 56
    const-wide/16 v7, 0x1f4

    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V

    .line 50
    add-int/lit8 v5, v5, 0x1

    goto :goto_59

    .line 55
    :cond_a4
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u0438\u0433\u0440\u044b \u043d\u0435 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0438\u043b\u0441\u044f: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 54
    :cond_bd
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_c3
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_c3} :catch_160
    .catch Ljava/lang/LinkageError; {:try_start_14 .. :try_end_c3} :catch_15e
    .catchall {:try_start_14 .. :try_end_c3} :catchall_15c

    .line 74
    :cond_c3
    :goto_c3
    sput-boolean v3, Lcom/dofamine/oxide/NonRootRuntime;->starting:Z

    sput-boolean v3, Lcom/dofamine/oxide/NonRootRuntime;->running:Z

    .line 51
    return-void

    .line 58
    :cond_c8
    :goto_c8
    :try_start_c8
    const-string v5, "creating_menu_surface"

    invoke-static {p0, v5}, Lcom/dofamine/oxide/StartupTrace;->mark(Landroid/content/Context;Ljava/lang/String;)V

    .line 59
    new-instance v5, Lcom/dofamine/oxide/VirtualOverlay;

    invoke-direct {v5, p0, v1, p2}, Lcom/dofamine/oxide/VirtualOverlay;-><init>(Landroid/content/Context;Ljava/io/File;Landroid/app/Activity;)V
    :try_end_d2
    .catch Ljava/lang/Exception; {:try_start_c8 .. :try_end_d2} :catch_160
    .catch Ljava/lang/LinkageError; {:try_start_c8 .. :try_end_d2} :catch_15e
    .catchall {:try_start_c8 .. :try_end_d2} :catchall_15c

    .line 60
    :try_start_d2
    invoke-static {v3}, Lcom/dofamine/oxide/VirtualOverlay;->setLauncherVisible(Z)V

    .line 61
    new-instance p2, Ljava/lang/Thread;

    new-instance v4, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda2;

    invoke-direct {v4, v2, p0, v5, v1}, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda2;-><init>(Ljava/io/File;Landroid/content/Context;Lcom/dofamine/oxide/VirtualOverlay;Ljava/io/File;)V

    const-string v1, "dofamine-ready"

    invoke-direct {p2, v4, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 67
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 68
    invoke-virtual {v5}, Lcom/dofamine/oxide/VirtualOverlay;->awaitSurface()Landroid/view/Surface;

    move-result-object p2

    .line 69
    const-string v1, "entering_native_runtime"

    invoke-static {p0, v1}, Lcom/dofamine/oxide/StartupTrace;->mark(Landroid/content/Context;Ljava/lang/String;)V

    .line 70
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p3, Lcom/dofamine/oxide/GameBuild;->id:Ljava/lang/String;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    if-eqz p1, :cond_fd

    const-string p1, "-vip"

    goto :goto_ff

    :cond_fd
    const-string p1, ""

    :goto_ff
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p3

    new-instance v0, Lcom/dofamine/oxide/KeyAccess;

    invoke-direct {v0, p0}, Lcom/dofamine/oxide/KeyAccess;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/dofamine/oxide/KeyAccess;->file()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p3, v0, p2}, Lcom/dofamine/oxide/LicenseBridge;->virtualRun(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/Surface;)I

    move-result p1

    .line 71
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "runtime_returned_"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/dofamine/oxide/StartupTrace;->mark(Landroid/content/Context;Ljava/lang/String;)V

    .line 72
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u0421\u043e\u0444\u0442 \u0437\u0430\u0432\u0435\u0440\u0448\u0451\u043d, \u043a\u043e\u0434 "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/dofamine/oxide/NonRootRuntime;->status(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_148
    .catch Ljava/lang/Exception; {:try_start_d2 .. :try_end_148} :catch_151
    .catch Ljava/lang/LinkageError; {:try_start_d2 .. :try_end_148} :catch_14f
    .catchall {:try_start_d2 .. :try_end_148} :catchall_14c

    .line 74
    invoke-virtual {v5}, Lcom/dofamine/oxide/VirtualOverlay;->close()V

    goto :goto_1a5

    :catchall_14c
    move-exception p0

    move-object v4, v5

    goto :goto_1aa

    .line 73
    :catch_14f
    move-exception p1

    goto :goto_152

    :catch_151
    move-exception p1

    :goto_152
    move-object v4, v5

    goto :goto_161

    .line 41
    :cond_154
    :try_start_154
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u041a\u043b\u044e\u0447 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043d\u0435 \u0430\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u043d"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_15c
    .catch Ljava/lang/Exception; {:try_start_154 .. :try_end_15c} :catch_160
    .catch Ljava/lang/LinkageError; {:try_start_154 .. :try_end_15c} :catch_15e
    .catchall {:try_start_154 .. :try_end_15c} :catchall_15c

    .line 74
    :catchall_15c
    move-exception p0

    goto :goto_1aa

    .line 73
    :catch_15e
    move-exception p1

    goto :goto_161

    :catch_160
    move-exception p1

    :goto_161
    :try_start_161
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "startup_failed:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/dofamine/oxide/StartupTrace;->mark(Landroid/content/Context;Ljava/lang/String;)V

    const-string p2, "DofamineNonRoot"

    const-string p3, "Runtime startup failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Non Root: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/dofamine/oxide/NonRootRuntime;->status(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1a0
    .catchall {:try_start_161 .. :try_end_1a0} :catchall_15c

    .line 74
    if-eqz v4, :cond_1a5

    invoke-virtual {v4}, Lcom/dofamine/oxide/VirtualOverlay;->close()V

    :cond_1a5
    :goto_1a5
    sput-boolean v3, Lcom/dofamine/oxide/NonRootRuntime;->starting:Z

    sput-boolean v3, Lcom/dofamine/oxide/NonRootRuntime;->running:Z

    .line 75
    return-void

    .line 74
    :goto_1aa
    if-eqz v4, :cond_1af

    invoke-virtual {v4}, Lcom/dofamine/oxide/VirtualOverlay;->close()V

    :cond_1af
    sput-boolean v3, Lcom/dofamine/oxide/NonRootRuntime;->starting:Z

    sput-boolean v3, Lcom/dofamine/oxide/NonRootRuntime;->running:Z

    throw p0
.end method

.method static status(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 35
    :try_start_0
    invoke-static {p0}, Lcom/dofamine/oxide/UnifiedBridge;->read(Landroid/content/Context;)Ljava/util/Properties;

    move-result-object v0

    const-string v1, "status"

    invoke-virtual {v0, v1, p1}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/dofamine/oxide/UnifiedBridge;->save(Landroid/content/Context;Ljava/util/Properties;)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_c} :catch_d

    goto :goto_e

    :catch_d
    move-exception p0

    :goto_e
    const-string p0, "DofamineNonRoot"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static verifyProcessVm(Landroid/content/Context;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 77
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v1, "libdofamine_vmprobe.so"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_ca

    invoke-virtual {v0}, Ljava/io/File;->canExecute()Z

    move-result p0

    if-eqz p0, :cond_ca

    .line 79
    new-instance p0, Ljava/lang/ProcessBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p0

    .line 81
    :try_start_2f
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x3

    invoke-virtual {p0, v1, v2, v0}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-eqz v0, :cond_b7

    .line 83
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_49
    .catchall {:try_start_2f .. :try_end_49} :catchall_bf

    :try_start_49
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1
    :try_end_4d
    .catchall {:try_start_49 .. :try_end_4d} :catchall_ad

    :try_start_4d
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 84
    invoke-virtual {p0}, Ljava/lang/Process;->exitValue()I

    move-result v0

    if-nez v0, :cond_6b

    if-eqz v1, :cond_6b

    const-string v0, "VM_SELF_OK "

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_5e
    .catchall {:try_start_4d .. :try_end_5e} :catchall_bf

    if-nez v0, :cond_61

    goto :goto_6b

    .line 88
    :cond_61
    invoke-virtual {p0}, Ljava/lang/Process;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_6a

    invoke-virtual {p0}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    .line 89
    :cond_6a
    return-void

    .line 85
    :cond_6b
    :goto_6b
    if-nez v1, :cond_85

    :try_start_6d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u043a\u043e\u0434 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Process;->exitValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_94

    :cond_85
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x100

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 86
    :goto_94
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "process_vm_readv/writev \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_ad
    .catchall {:try_start_6d .. :try_end_ad} :catchall_bf

    .line 83
    :catchall_ad
    move-exception v1

    :try_start_ae
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_b1
    .catchall {:try_start_ae .. :try_end_b1} :catchall_b2

    goto :goto_b6

    :catchall_b2
    move-exception v0

    :try_start_b3
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b6
    throw v1

    .line 81
    :cond_b7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 process_vm \u043f\u0440\u0435\u0432\u044b\u0441\u0438\u043b\u0430 \u0432\u0440\u0435\u043c\u044f \u043e\u0436\u0438\u0434\u0430\u043d\u0438\u044f"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_bf
    .catchall {:try_start_b3 .. :try_end_bf} :catchall_bf

    .line 88
    :catchall_bf
    move-exception v0

    invoke-virtual {p0}, Ljava/lang/Process;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_c9

    invoke-virtual {p0}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    :cond_c9
    throw v0

    .line 78
    :cond_ca
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 process_vm \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0430: \u043f\u0435\u0440\u0435\u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438 APK"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

###### Class com.dofamine.oxide.NonRootRuntime$$ExternalSyntheticLambda0 (com.dofamine.oxide.NonRootRuntime$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:[Z

.field public final synthetic f$1:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>([ZLandroid/app/Activity;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda0;->f$0:[Z

    iput-object p2, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda0;->f$1:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda0;->f$0:[Z

    iget-object v1, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda0;->f$1:Landroid/app/Activity;

    invoke-static {v0, v1}, Lcom/dofamine/oxide/NonRootRuntime;->lambda$awaitGameWindow$0([ZLandroid/app/Activity;)V

    return-void
.end method

###### Class com.dofamine.oxide.NonRootRuntime$$ExternalSyntheticLambda1 (com.dofamine.oxide.NonRootRuntime$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Landroid/app/Activity;

.field public final synthetic f$3:Lcom/dofamine/oxide/GameBuild;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;ZLandroid/app/Activity;Lcom/dofamine/oxide/GameBuild;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iput-boolean p2, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda1;->f$1:Z

    iput-object p3, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda1;->f$2:Landroid/app/Activity;

    iput-object p4, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda1;->f$3:Lcom/dofamine/oxide/GameBuild;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iget-boolean v1, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda1;->f$1:Z

    iget-object v2, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda1;->f$2:Landroid/app/Activity;

    iget-object v3, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda1;->f$3:Lcom/dofamine/oxide/GameBuild;

    invoke-static {v0, v1, v2, v3}, Lcom/dofamine/oxide/NonRootRuntime;->lambda$attach$0(Landroid/content/Context;ZLandroid/app/Activity;Lcom/dofamine/oxide/GameBuild;)V

    return-void
.end method

###### Class com.dofamine.oxide.NonRootRuntime$$ExternalSyntheticLambda2 (com.dofamine.oxide.NonRootRuntime$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/io/File;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Lcom/dofamine/oxide/VirtualOverlay;

.field public final synthetic f$3:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;Landroid/content/Context;Lcom/dofamine/oxide/VirtualOverlay;Ljava/io/File;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda2;->f$0:Ljava/io/File;

    iput-object p2, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda2;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda2;->f$2:Lcom/dofamine/oxide/VirtualOverlay;

    iput-object p4, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda2;->f$3:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda2;->f$0:Ljava/io/File;

    iget-object v1, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda2;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda2;->f$2:Lcom/dofamine/oxide/VirtualOverlay;

    iget-object v3, p0, Lcom/dofamine/oxide/NonRootRuntime$$ExternalSyntheticLambda2;->f$3:Ljava/io/File;

    invoke-static {v0, v1, v2, v3}, Lcom/dofamine/oxide/NonRootRuntime;->lambda$run$0(Ljava/io/File;Landroid/content/Context;Lcom/dofamine/oxide/VirtualOverlay;Ljava/io/File;)V

    return-void
.end method
