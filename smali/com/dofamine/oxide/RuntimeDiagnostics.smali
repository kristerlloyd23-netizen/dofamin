###### Class com.dofamine.oxide.RuntimeDiagnostics (com.dofamine.oxide.RuntimeDiagnostics)
.class final Lcom/dofamine/oxide/RuntimeDiagnostics;
.super Ljava/lang/Object;
.source "RuntimeDiagnostics.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static collect()Ljava/lang/String;
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 14
    const-string v1, ": "

    const-string v2, "activity"

    const-string v3, " \u00b7 "

    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->host()Landroid/content/Context;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 15
    const/4 v6, 0x0

    :try_start_10
    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7, v6}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    const-string v7, "Dofamine "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " (code "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v0}, Lcom/dofamine/oxide/GameReadiness;->code(Landroid/content/pm/PackageInfo;)J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ")\n"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_3b} :catch_3c

    goto :goto_3d

    :catch_3c
    move-exception v0

    .line 16
    :goto_3d
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v7, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, "\nAndroid "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v7, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " / API "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 17
    const-string v7, "\n\u0412\u0438\u0440\u0442\u0443\u0430\u043b\u043a\u0430: "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/Process;->is64Bit()Z

    move-result v7

    if-eqz v7, :cond_76

    const-string v7, "64 \u0431\u0438\u0442"

    goto :goto_78

    :cond_76
    const-string v7, "32 \u0431\u0438\u0442\u0430"

    :goto_78
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, "\nABI \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430: "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v7, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    invoke-static {v7}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    const-string v0, "\n\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 \u043f\u0430\u043c\u044f\u0442\u0438: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v7, Landroid/system/OsConstants;->_SC_PAGESIZE:I

    invoke-static {v7}, Landroid/system/Os;->sysconf(I)J

    move-result-wide v7

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " \u0431\u0430\u0439\u0442"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    const-string v0, "\n\u0421\u0432\u043e\u0431\u043e\u0434\u043d\u043e: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v7

    const-wide/16 v9, 0x400

    div-long/2addr v7, v9

    div-long/2addr v7, v9

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " \u041c\u0411"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    :try_start_bb
    invoke-virtual {v4, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    new-instance v8, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v8}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    invoke-virtual {v0, v8}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 21
    const-string v0, "\nRAM \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v11, v8, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    div-long/2addr v11, v9

    div-long/2addr v11, v9

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, " \u041c\u0411 / "

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v11, v8, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    div-long/2addr v11, v9

    div-long/2addr v11, v9

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, " \u041c\u0411; lowMemory="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v8, v8, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    :try_end_f0
    .catch Ljava/lang/RuntimeException; {:try_start_bb .. :try_end_f0} :catch_f1

    goto :goto_f2

    .line 22
    :catch_f1
    move-exception v0

    :goto_f2
    nop

    .line 23
    invoke-static {v4}, Lcom/dofamine/oxide/StartupTrace;->report(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    const/4 v8, 0x0

    :try_start_fb
    const-string v0, "connectivity"

    invoke-virtual {v4, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 26
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v11

    if-nez v11, :cond_10b

    move-object v0, v8

    goto :goto_10f

    :cond_10b
    invoke-virtual {v0, v11}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v0

    .line 27
    :goto_10f
    const-string v12, "\n\u0421\u0435\u0442\u044c: "

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    if-eqz v11, :cond_11a

    const-string v11, "\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0430"

    goto :goto_11c

    :cond_11a
    const-string v11, "\u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430"

    :goto_11c
    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    if-eqz v0, :cond_13f

    const-string v11, "; \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442 \u043f\u0440\u043e\u0432\u0435\u0440\u0435\u043d: "

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const/16 v12, 0x10

    invoke-virtual {v0, v12}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "; VPN: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const/4 v12, 0x4

    invoke-virtual {v0, v12}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    :try_end_13f
    .catch Ljava/lang/Exception; {:try_start_fb .. :try_end_13f} :catch_140

    .line 29
    :cond_13f
    goto :goto_152

    :catch_140
    move-exception v0

    const-string v11, "\n\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u0441\u0435\u0442\u0438: "

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    :goto_152
    const-string v0, "top.niunaijun.blackbox.BlackBoxCore"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v11, "getBPackageManager"

    new-array v12, v6, [Ljava/lang/Class;

    invoke-virtual {v0, v11, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v11, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v8, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 31
    const-string v15, "com.google.android.gms"

    const-string v16, "com.android.vending"

    const-string v11, "com.catsbit.oxidesurvivalisland"

    const-string v12, "jp.naver.line.android"

    const-string v13, "com.discord"

    const-string v14, "com.vkontakte.android"

    filled-new-array/range {v11 .. v16}, [Ljava/lang/String;

    move-result-object v11

    move v12, v6

    :goto_177
    const-string v13, " ("

    const/4 v0, 0x6

    if-ge v12, v0, :cond_2d0

    aget-object v0, v11, v12

    .line 33
    :try_start_17e
    const-string v15, "getPackageInfo"
    :try_end_180
    .catch Ljava/lang/Exception; {:try_start_17e .. :try_end_180} :catch_2ab

    move-wide/from16 v16, v9

    :try_start_182
    const-class v9, Ljava/lang/String;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v9, v10, v14}, [Ljava/lang/Class;

    move-result-object v9

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v0, v10, v14}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v8, v15, v9, v10}, Lcom/dofamine/oxide/UnifiedBridge;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/content/pm/PackageInfo;

    .line 34
    const-string v10, "\n\n"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 35
    if-nez v9, :cond_1ba

    const-string v0, "\u043d\u0435 \u0438\u043c\u043f\u043e\u0440\u0442\u0438\u0440\u043e\u0432\u0430\u043d\u043e"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v19, v8

    move-object/from16 v23, v11

    move/from16 v24, v12

    goto/16 :goto_2c5

    .line 36
    :cond_1ba
    iget-object v10, v9, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v13, v9, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v13, ")"

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    iget-object v10, v9, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 38
    if-eqz v10, :cond_258

    .line 39
    iget-object v13, v10, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    if-eqz v13, :cond_1e7

    new-instance v13, Ljava/io/File;

    iget-object v14, v10, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v13, v14}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13}, Ljava/io/File;->isFile()Z

    move-result v13

    if-nez v13, :cond_1e5

    goto :goto_1e7

    :cond_1e5
    move v14, v6

    goto :goto_1e8

    :cond_1e7
    :goto_1e7
    const/4 v14, 0x1

    .line 40
    :goto_1e8
    iget-object v13, v10, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    if-eqz v13, :cond_251

    iget-object v13, v10, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    array-length v15, v13

    :goto_1ef
    if-ge v6, v15, :cond_251

    move/from16 v18, v6

    aget-object v6, v13, v18
    :try_end_1f5
    .catch Ljava/lang/Exception; {:try_start_182 .. :try_end_1f5} :catch_2a7

    move-object/from16 v19, v8

    :try_start_1f7
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string v6, "\n  "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-object/from16 v20, v8

    invoke-virtual/range {v20 .. v20}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual/range {v20 .. v20}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_234

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {v20 .. v20}, Ljava/io/File;->length()J

    move-result-wide v21
    :try_end_21f
    .catch Ljava/lang/Exception; {:try_start_1f7 .. :try_end_21f} :catch_24e

    move-object/from16 v23, v11

    move/from16 v24, v12

    :try_start_223
    div-long v11, v21, v16

    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, " \u041a\u0411"

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_23a

    :cond_234
    move-object/from16 v23, v11

    move/from16 v24, v12

    const-string v8, "\u043d\u0435\u0442 \u0444\u0430\u0439\u043b\u0430"

    :goto_23a
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {v20 .. v20}, Ljava/io/File;->isFile()Z

    move-result v6

    if-nez v6, :cond_245

    add-int/lit8 v14, v14, 0x1

    :cond_245
    add-int/lit8 v6, v18, 0x1

    move-object/from16 v8, v19

    move-object/from16 v11, v23

    move/from16 v12, v24

    goto :goto_1ef

    .line 50
    :catch_24e
    move-exception v0

    goto/16 :goto_2b0

    .line 40
    :cond_251
    move-object/from16 v19, v8

    move-object/from16 v23, v11

    move/from16 v24, v12

    goto :goto_25f

    .line 38
    :cond_258
    move-object/from16 v19, v8

    move-object/from16 v23, v11

    move/from16 v24, v12

    const/4 v14, 0x0

    .line 42
    :goto_25f
    if-lez v14, :cond_26a

    const-string v6, "\n\u041d\u0435\u043f\u043e\u043b\u043d\u044b\u0439 \u0438\u043c\u043f\u043e\u0440\u0442: \u043e\u0442\u0441\u0443\u0442\u0441\u0442\u0432\u0443\u0435\u0442 \u0444\u0430\u0439\u043b\u043e\u0432 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 43
    :cond_26a
    const-string v6, "com.catsbit.oxidesurvivalisland"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_270
    .catch Ljava/lang/Exception; {:try_start_223 .. :try_end_270} :catch_2a5

    if-eqz v6, :cond_2a4

    .line 44
    :try_start_272
    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    const/4 v8, 0x0

    invoke-virtual {v6, v0, v8}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 45
    iget-object v6, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v6, v6, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    if-nez v6, :cond_283

    const/4 v6, 0x0

    goto :goto_288

    :cond_283
    iget-object v6, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v6, v6, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    array-length v6, v6

    .line 46
    :goto_288
    if-eqz v10, :cond_293

    iget-object v8, v10, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    if-nez v8, :cond_28f

    goto :goto_293

    :cond_28f
    iget-object v8, v10, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    array-length v8, v8

    goto :goto_294

    :cond_293
    :goto_293
    const/4 v8, 0x0

    .line 47
    :goto_294
    iget v0, v0, Landroid/content/pm/PackageInfo;->versionCode:I

    iget v9, v9, Landroid/content/pm/PackageInfo;->versionCode:I

    if-ne v0, v9, :cond_2a3

    if-le v6, v8, :cond_2a3

    const-string v0, "\n\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0431\u043e\u043b\u044c\u0448\u0435 \u0444\u0430\u0439\u043b\u043e\u0432 Oxide. \u041d\u0430\u0436\u043c\u0438 \u00ab\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0441\u043e\u0444\u0442\u00bb \u0434\u043b\u044f \u0430\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0433\u043e \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f."

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2a1
    .catch Ljava/lang/Exception; {:try_start_272 .. :try_end_2a1} :catch_2a2

    goto :goto_2a3

    .line 48
    :catch_2a2
    move-exception v0

    :cond_2a3
    :goto_2a3
    nop

    .line 50
    :cond_2a4
    goto :goto_2c5

    :catch_2a5
    move-exception v0

    goto :goto_2b4

    :catch_2a7
    move-exception v0

    move-object/from16 v19, v8

    goto :goto_2b0

    :catch_2ab
    move-exception v0

    move-object/from16 v19, v8

    move-wide/from16 v16, v9

    :goto_2b0
    move-object/from16 v23, v11

    move/from16 v24, v12

    :goto_2b4
    const-string v6, "\n\u041e\u0448\u0438\u0431\u043a\u0430 \u0447\u0442\u0435\u043d\u0438\u044f \u043f\u0430\u043a\u0435\u0442\u0430: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    :goto_2c5
    add-int/lit8 v12, v24, 0x1

    move-wide/from16 v9, v16

    move-object/from16 v8, v19

    move-object/from16 v11, v23

    const/4 v6, 0x0

    goto/16 :goto_177

    .line 52
    :cond_2d0
    move-wide/from16 v16, v9

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const-string v6, "\n"

    if-lt v0, v1, :cond_42a

    .line 53
    const-string v0, "\n\n\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0435 \u0437\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u0438\u044f \u043f\u0440\u043e\u0446\u0435\u0441\u0441\u043e\u0432 \u0432\u0438\u0440\u0442\u0443\u0430\u043b\u043a\u0438:"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    invoke-virtual {v4, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 55
    nop

    .line 56
    :try_start_2e6
    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x8

    const/4 v8, 0x0

    invoke-virtual {v0, v1, v8, v2}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v8, 0x0

    :goto_2f6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_415

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ApplicationExitInfo;

    .line 57
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getProcessName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u00b7 PID "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getPid()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v4

    invoke-static {v4}, Lcom/dofamine/oxide/RuntimeDiagnostics;->exitReason(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ") \u00b7 status "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getStatus()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v9, "dd.MM HH:mm:ss"

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v4, v9, v10}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v9, Ljava/util/Date;

    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v10

    invoke-direct {v9, v10, v11}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v4, v9}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    const-string v2, " \u00b7 PSS "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getPss()J

    move-result-wide v9

    div-long v9, v9, v16

    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u041c\u0411 / RSS "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getRss()J

    move-result-wide v9

    div-long v9, v9, v16

    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getDescription()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3ab

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getDescription()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getDescription()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    const/16 v10, 0x190

    invoke-static {v10, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    const/4 v10, 0x0

    invoke-virtual {v4, v10, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3ac

    :cond_3ab
    const/4 v10, 0x0

    .line 60
    :goto_3ac
    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v2

    const/16 v4, 0xd

    if-ne v2, v4, :cond_3cb

    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getDescription()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3cb

    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getDescription()Ljava/lang/String;

    move-result-object v2

    const-string v4, "MemoryLimiter:AnonSwap"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3cb

    const-string v2, " \u00b7 \u043f\u0440\u0435\u0432\u044b\u0448\u0435\u043d \u043b\u0438\u043c\u0438\u0442 \u043f\u0430\u043c\u044f\u0442\u0438 Android"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    :cond_3cb
    if-nez v8, :cond_413

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1f

    if-lt v2, v4, :cond_413

    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v2
    :try_end_3d7
    .catch Ljava/lang/RuntimeException; {:try_start_2e6 .. :try_end_3d7} :catch_418
    .catch Ljava/lang/LinkageError; {:try_start_2e6 .. :try_end_3d7} :catch_416

    const/4 v4, 0x5

    if-ne v2, v4, :cond_413

    .line 62
    nop

    .line 63
    :try_start_3db
    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getTraceInputStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_3df
    .catch Ljava/io/IOException; {:try_start_3db .. :try_end_3df} :catch_3ff
    .catch Ljava/lang/RuntimeException; {:try_start_3db .. :try_end_3df} :catch_3fd
    .catch Ljava/lang/LinkageError; {:try_start_3db .. :try_end_3df} :catch_416

    :try_start_3df
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v2}, Lcom/dofamine/oxide/NativeCrashSummary;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3ea
    .catchall {:try_start_3df .. :try_end_3ea} :catchall_3f0

    if-eqz v2, :cond_411

    :try_start_3ec
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_3ef
    .catch Ljava/io/IOException; {:try_start_3ec .. :try_end_3ef} :catch_3ff
    .catch Ljava/lang/RuntimeException; {:try_start_3ec .. :try_end_3ef} :catch_3fd
    .catch Ljava/lang/LinkageError; {:try_start_3ec .. :try_end_3ef} :catch_416

    goto :goto_411

    :catchall_3f0
    move-exception v0

    move-object v4, v0

    if-eqz v2, :cond_3fc

    :try_start_3f4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_3f7
    .catchall {:try_start_3f4 .. :try_end_3f7} :catchall_3f8

    goto :goto_3fc

    :catchall_3f8
    move-exception v0

    :try_start_3f9
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3fc
    :goto_3fc
    throw v4
    :try_end_3fd
    .catch Ljava/io/IOException; {:try_start_3f9 .. :try_end_3fd} :catch_3ff
    .catch Ljava/lang/RuntimeException; {:try_start_3f9 .. :try_end_3fd} :catch_3fd
    .catch Ljava/lang/LinkageError; {:try_start_3f9 .. :try_end_3fd} :catch_416

    .line 64
    :catch_3fd
    move-exception v0

    goto :goto_400

    :catch_3ff
    move-exception v0

    :goto_400
    :try_start_400
    const-string v2, "\nNative stack \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d: "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_411
    .catch Ljava/lang/RuntimeException; {:try_start_400 .. :try_end_411} :catch_418
    .catch Ljava/lang/LinkageError; {:try_start_400 .. :try_end_411} :catch_416

    :cond_411
    :goto_411
    nop

    .line 66
    const/4 v8, 0x1

    :cond_413
    goto/16 :goto_2f6

    :cond_415
    goto :goto_42a

    :catch_416
    move-exception v0

    goto :goto_419

    :catch_418
    move-exception v0

    :goto_419
    const-string v1, "\n\u0421\u0438\u0441\u0442\u0435\u043c\u043d\u0430\u044f \u0438\u0441\u0442\u043e\u0440\u0438\u044f \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0430: "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    :cond_42a
    :goto_42a
    const-string v0, "\n\n\u0412\u0441\u0442\u0440\u043e\u0435\u043d\u043d\u044b\u0435 Google-\u0441\u0435\u0440\u0432\u0438\u0441\u044b: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/dofamine/oxide/MicroGSupport;->ready()Z

    move-result v1

    if-eqz v1, :cond_439

    const-string v1, "\u0433\u043e\u0442\u043e\u0432\u044b"

    goto :goto_43b

    :cond_439
    const-string v1, "\u0442\u0440\u0435\u0431\u0443\u044e\u0442 \u043f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0438 \u043f\u0435\u0440\u0435\u0434 \u0437\u0430\u043f\u0443\u0441\u043a\u043e\u043c"

    :goto_43b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    const-string v0, "\n\n\u041f\u0440\u0438 \u0431\u0435\u043b\u043e\u043c \u0437\u043d\u0430\u0447\u043a\u0435 \u043f\u0440\u043e\u0432\u0435\u0440\u044c \u0441\u0435\u0442\u044c \u0438 \u043f\u043e\u043b\u043d\u043e\u0442\u0443 \u0438\u043c\u043f\u043e\u0440\u0442\u0430. \u0414\u0430\u043d\u043d\u044b\u0435 \u0438 \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u044b \u043d\u0435 \u043e\u0447\u0438\u0449\u0435\u043d\u044b."

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/dofamine/oxide/WebViewBootstrap;->diagnostics()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static exitReason(I)Ljava/lang/String;
    .registers 1

    .line 74
    packed-switch p0, :pswitch_data_22

    .line 84
    :pswitch_3
    const-string p0, "\u0421\u0438\u0441\u0442\u0435\u043c\u043d\u0430\u044f \u043f\u0440\u0438\u0447\u0438\u043d\u0430"

    return-object p0

    .line 83
    :pswitch_6
    const-string p0, "\u0417\u0430\u0432\u0435\u0440\u0448\u0438\u043b\u0430\u0441\u044c \u0437\u0430\u0432\u0438\u0441\u0438\u043c\u043e\u0441\u0442\u044c \u043f\u0440\u043e\u0446\u0435\u0441\u0441\u0430"

    return-object p0

    .line 81
    :pswitch_9
    const-string p0, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e \u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u0435\u043c \u0438\u043b\u0438 \u043c\u0435\u043d\u0435\u0434\u0436\u0435\u0440\u043e\u043c \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439"

    return-object p0

    .line 82
    :pswitch_c
    const-string p0, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0438\u043d\u0438\u0446\u0438\u0430\u043b\u0438\u0437\u0430\u0446\u0438\u0438 \u043f\u0440\u043e\u0446\u0435\u0441\u0441\u0430"

    return-object p0

    .line 77
    :pswitch_f
    const-string p0, "ANR \u2014 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u043d\u0435 \u043e\u0442\u0432\u0435\u0447\u0430\u0435\u0442"

    return-object p0

    .line 76
    :pswitch_12
    const-string p0, "Native crash"

    return-object p0

    .line 75
    :pswitch_15
    const-string p0, "Java crash"

    return-object p0

    .line 78
    :pswitch_18
    const-string p0, "\u0417\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u043e \u0441\u0438\u0441\u0442\u0435\u043c\u043e\u0439: \u043d\u0435\u0445\u0432\u0430\u0442\u043a\u0430 RAM"

    return-object p0

    .line 79
    :pswitch_1b
    const-string p0, "\u0417\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u043e \u0441\u0438\u0433\u043d\u0430\u043b\u043e\u043c"

    return-object p0

    .line 80
    :pswitch_1e
    const-string p0, "\u041f\u0440\u043e\u0446\u0435\u0441\u0441 \u0437\u0430\u0432\u0435\u0440\u0448\u0438\u043b \u0441\u0435\u0431\u044f"

    return-object p0

    nop

    :pswitch_data_22
    .packed-switch 0x1
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_3
        :pswitch_3
        :pswitch_9
        :pswitch_3
        :pswitch_6
    .end packed-switch
.end method
