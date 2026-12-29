###### Class com.dofamine.oxide.GameReadiness (com.dofamine.oxide.GameReadiness)
.class final Lcom/dofamine/oxide/GameReadiness;
.super Ljava/lang/Object;
.source "GameReadiness.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static code(Landroid/content/pm/PackageInfo;)J
    .registers 3

    .line 9
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_b

    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    goto :goto_e

    :cond_b
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v0, p0

    :goto_e
    return-wide v0
.end method

.method static missing(Landroid/content/pm/PackageInfo;)Ljava/lang/String;
    .registers 5

    .line 47
    if-eqz p0, :cond_58

    iget-object v0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-nez v0, :cond_7

    goto :goto_58

    .line 48
    :cond_7
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 49
    iget-object v0, p0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    if-eqz v0, :cond_55

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_55

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v0

    if-nez v0, :cond_28

    goto :goto_55

    .line 50
    :cond_28
    iget-object v0, p0, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    if-eqz v0, :cond_53

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_30
    if-ge v1, v0, :cond_53

    aget-object v2, p0, v1

    .line 51
    if-eqz v2, :cond_50

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_50

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->canRead()Z

    move-result v2

    if-nez v2, :cond_4d

    goto :goto_50

    .line 50
    :cond_4d
    add-int/lit8 v1, v1, 0x1

    goto :goto_30

    .line 51
    :cond_50
    :goto_50
    const-string p0, "\u041d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d split APK Oxide"

    return-object p0

    .line 52
    :cond_53
    const/4 p0, 0x0

    return-object p0

    .line 49
    :cond_55
    :goto_55
    const-string p0, "\u041d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d base APK Oxide"

    return-object p0

    .line 47
    :cond_58
    :goto_58
    const-string p0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443 Oxide"

    return-object p0
.end method

.method static declared-synchronized prepare()Landroid/content/pm/PackageInfo;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/dofamine/oxide/GameReadiness;

    monitor-enter v0

    .line 14
    const/4 v1, 0x0

    :try_start_4
    invoke-static {v1}, Lcom/dofamine/oxide/GameReadiness;->prepare(Lcom/dofamine/oxide/GameBuild;)Landroid/content/pm/PackageInfo;

    move-result-object v1
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_a

    monitor-exit v0

    return-object v1

    .line 14
    :catchall_a
    move-exception v1

    :try_start_b
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v1
.end method

.method static declared-synchronized prepare(Lcom/dofamine/oxide/GameBuild;)Landroid/content/pm/PackageInfo;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/dofamine/oxide/GameReadiness;

    monitor-enter v0

    .line 16
    :try_start_3
    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->gameInfo()Landroid/content/pm/PackageInfo;

    move-result-object v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_164

    .line 17
    nop

    .line 18
    :try_start_8
    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->host()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-string v3, "com.catsbit.oxidesurvivalisland"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2
    :try_end_17
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_8 .. :try_end_17} :catch_18
    .catchall {:try_start_8 .. :try_end_17} :catchall_164

    goto :goto_1a

    :catch_18
    move-exception v2

    const/4 v2, 0x0

    .line 20
    :goto_1a
    if-eqz v2, :cond_21

    :try_start_1c
    const-string v3, "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435"

    invoke-static {v2, v3}, Lcom/dofamine/oxide/GameReadiness;->requireSupported(Landroid/content/pm/PackageInfo;Ljava/lang/String;)V

    .line 21
    :cond_21
    if-eqz p0, :cond_53

    if-eqz v2, :cond_53

    iget-object v3, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {v2}, Lcom/dofamine/oxide/GameReadiness;->code(Landroid/content/pm/PackageInfo;)J

    move-result-wide v4

    invoke-virtual {p0, v3, v4, v5}, Lcom/dofamine/oxide/GameBuild;->matches(Ljava/lang/String;J)Z

    move-result v3

    if-eqz v3, :cond_32

    goto :goto_53

    :cond_32
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430 Oxide "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". \u0412\u044b\u0431\u0435\u0440\u0438 \u0441\u043e\u043e\u0442\u0432\u0435\u0442\u0441\u0442\u0432\u0443\u044e\u0449\u0438\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0438\u043b\u0438 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438 \u0432\u044b\u0431\u0440\u0430\u043d\u043d\u0443\u044e \u0432\u0435\u0440\u0441\u0438\u044e \u0438\u0433\u0440\u044b."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 22
    :cond_53
    :goto_53
    if-eqz v2, :cond_76

    if-eqz v1, :cond_76

    invoke-static {v2}, Lcom/dofamine/oxide/GameReadiness;->code(Landroid/content/pm/PackageInfo;)J

    move-result-wide v3

    invoke-static {v1}, Lcom/dofamine/oxide/GameReadiness;->code(Landroid/content/pm/PackageInfo;)J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-nez v3, :cond_6d

    iget-object v3, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    iget-object v4, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_76

    .line 23
    :cond_6d
    const-string v1, "com.catsbit.oxidesurvivalisland"

    invoke-static {v1}, Lcom/dofamine/oxide/InstalledApps;->importPackage(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->gameInfo()Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 25
    :cond_76
    if-eqz v1, :cond_7d

    const-string v3, "\u0412 \u0432\u0438\u0440\u0442\u0443\u0430\u043b\u043a\u0435"

    invoke-static {v1, v3}, Lcom/dofamine/oxide/GameReadiness;->requireSupported(Landroid/content/pm/PackageInfo;Ljava/lang/String;)V

    .line 26
    :cond_7d
    if-nez v1, :cond_b5

    .line 27
    if-eqz v2, :cond_92

    .line 28
    const-string v1, "DofamineStartup"

    const-string v3, "Importing installed Oxide before first launch"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    const-string v1, "com.catsbit.oxidesurvivalisland"

    invoke-static {v1}, Lcom/dofamine/oxide/InstalledApps;->importPackage(Ljava/lang/String;)Ljava/lang/String;

    .line 30
    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->gameInfo()Landroid/content/pm/PackageInfo;

    move-result-object v1

    goto :goto_b5

    .line 27
    :cond_92
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Oxide \u043d\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430 \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435. \u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438 Oxide "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/dofamine/oxide/GameBuild;->supportedVersions()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0438 \u043d\u0430\u0436\u043c\u0438 \u00ab\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0441\u043e\u0444\u0442\u00bb."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 32
    :cond_b5
    :goto_b5
    invoke-static {v1}, Lcom/dofamine/oxide/GameReadiness;->missing(Landroid/content/pm/PackageInfo;)Ljava/lang/String;

    move-result-object v3

    .line 33
    if-nez v2, :cond_c0

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v4

    goto :goto_c4

    :cond_c0
    invoke-static {v2}, Lcom/dofamine/oxide/GameReadiness;->splitNames(Landroid/content/pm/PackageInfo;)Ljava/util/Set;

    move-result-object v4

    .line 34
    :goto_c4
    if-eqz v1, :cond_d2

    invoke-static {v1}, Lcom/dofamine/oxide/GameReadiness;->splitNames(Landroid/content/pm/PackageInfo;)Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v5

    if-nez v5, :cond_d2

    const-string v3, "\u0412 \u0432\u0438\u0440\u0442\u0443\u0430\u043b\u043a\u0435 \u043e\u0442\u0441\u0443\u0442\u0441\u0442\u0432\u0443\u0435\u0442 \u0447\u0430\u0441\u0442\u044c \u0444\u0430\u0439\u043b\u043e\u0432 Oxide"

    .line 35
    :cond_d2
    if-eqz v3, :cond_f8

    if-eqz v2, :cond_f8

    .line 36
    const-string v1, "DofamineStartup"

    const-string v2, "Repairing incomplete imported APK set"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    const-string v1, "com.catsbit.oxidesurvivalisland"

    invoke-static {v1}, Lcom/dofamine/oxide/InstalledApps;->importPackage(Ljava/lang/String;)Ljava/lang/String;

    .line 38
    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->gameInfo()Landroid/content/pm/PackageInfo;

    move-result-object v1

    invoke-static {v1}, Lcom/dofamine/oxide/GameReadiness;->missing(Landroid/content/pm/PackageInfo;)Ljava/lang/String;

    move-result-object v3

    .line 39
    if-eqz v1, :cond_f8

    invoke-static {v1}, Lcom/dofamine/oxide/GameReadiness;->splitNames(Landroid/content/pm/PackageInfo;)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2, v4}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_f8

    const-string v3, "\u041f\u043e\u0441\u043b\u0435 \u0430\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0433\u043e \u0438\u043c\u043f\u043e\u0440\u0442\u0430 \u043d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u0444\u0430\u0439\u043b\u043e\u0432 Oxide"

    .line 41
    :cond_f8
    if-nez v3, :cond_13d

    .line 42
    const-string v2, "\u0412 \u0432\u0438\u0440\u0442\u0443\u0430\u043b\u043a\u0435"

    invoke-static {v1, v2}, Lcom/dofamine/oxide/GameReadiness;->requireSupported(Landroid/content/pm/PackageInfo;Ljava/lang/String;)V

    .line 43
    if-eqz p0, :cond_13b

    iget-object v2, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {v1}, Lcom/dofamine/oxide/GameReadiness;->code(Landroid/content/pm/PackageInfo;)J

    move-result-wide v3

    invoke-virtual {p0, v2, v3, v4}, Lcom/dofamine/oxide/GameBuild;->matches(Ljava/lang/String;J)Z

    move-result v2

    if-eqz v2, :cond_10e

    goto :goto_13b

    :cond_10e
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0412\u044b\u0431\u0440\u0430\u043d\u0430 Oxide "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object p0, p0, Lcom/dofamine/oxide/GameBuild;->version:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, ", \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430 "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ". \u0412\u044b\u0431\u0435\u0440\u0438 \u0441\u043e\u043e\u0442\u0432\u0435\u0442\u0441\u0442\u0432\u0443\u044e\u0449\u0443\u044e \u0432\u0435\u0440\u0441\u0438\u044e."

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_13b
    .catchall {:try_start_1c .. :try_end_13b} :catchall_164

    .line 44
    :cond_13b
    :goto_13b
    monitor-exit v0

    return-object v1

    .line 41
    :cond_13d
    :try_start_13d
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". \u041f\u0440\u043e\u0432\u0435\u0440\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u0443\u044e \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 Oxide "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/dofamine/oxide/GameBuild;->supportedVersions()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0438 \u043f\u043e\u0432\u0442\u043e\u0440\u0438 \u0437\u0430\u043f\u0443\u0441\u043a. \u0414\u0430\u043d\u043d\u044b\u0435 \u0438\u0433\u0440\u044b \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u044b."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 15
    :catchall_164
    move-exception p0

    monitor-exit v0
    :try_end_166
    .catchall {:try_start_13d .. :try_end_166} :catchall_164

    throw p0
.end method

.method static requireSupported(Landroid/content/pm/PackageInfo;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 11
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {p0}, Lcom/dofamine/oxide/GameReadiness;->code(Landroid/content/pm/PackageInfo;)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/dofamine/oxide/GameBuild;->supported(Ljava/lang/String;J)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 13
    return-void

    .line 12
    :cond_d
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041d\u0443\u0436\u043d\u0430 Oxide "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/dofamine/oxide/GameBuild;->supportedVersions()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ": "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " ("

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Lcom/dofamine/oxide/GameReadiness;->code(Landroid/content/pm/PackageInfo;)J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "). \u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0435\u043c\u0443\u044e \u0432\u0435\u0440\u0441\u0438\u044e \u0438\u0433\u0440\u044b \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0438 \u043f\u043e\u0432\u0442\u043e\u0440\u0438 \u0437\u0430\u043f\u0443\u0441\u043a."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static splitNames(Landroid/content/pm/PackageInfo;)Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/PackageInfo;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 55
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 56
    iget-object v1, p0, Landroid/content/pm/PackageInfo;->splitNames:[Ljava/lang/String;

    if-eqz v1, :cond_f

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->splitNames:[Ljava/lang/String;

    invoke-static {v0, p0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    goto :goto_2b

    .line 57
    :cond_f
    iget-object v1, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v1, :cond_2b

    .line 58
    :try_start_13
    const-class v1, Landroid/content/pm/ApplicationInfo;

    const-string v2, "splitNames"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    .line 59
    if-eqz p0, :cond_2a

    invoke-static {v0, p0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_28} :catch_29

    goto :goto_2a

    .line 60
    :catch_29
    move-exception p0

    :cond_2a
    :goto_2a
    nop

    .line 61
    :cond_2b
    :goto_2b
    return-object v0
.end method
