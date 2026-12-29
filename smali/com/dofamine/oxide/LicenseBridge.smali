###### Class com.dofamine.oxide.LicenseBridge (com.dofamine.oxide.LicenseBridge)
.class final Lcom/dofamine/oxide/LicenseBridge;
.super Ljava/lang/Object;
.source "LicenseBridge.java"


# static fields
.field private static final LOADED:Z

.field private static volatile runtimeError:Ljava/lang/String;

.field private static volatile runtimeLoaded:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 4
    :try_start_0
    const-string v0, "dofamine_license"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_5} :catch_7
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_5} :catch_7

    const/4 v0, 0x1

    goto :goto_9

    :catch_7
    move-exception v0

    const/4 v0, 0x0

    :goto_9
    sput-boolean v0, Lcom/dofamine/oxide/LicenseBridge;->LOADED:Z

    .line 6
    const-string v0, ""

    sput-object v0, Lcom/dofamine/oxide/LicenseBridge;->runtimeError:Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static available()Z
    .registers 1

    .line 12
    sget-boolean v0, Lcom/dofamine/oxide/LicenseBridge;->LOADED:Z

    return v0
.end method

.method static native panelCheck(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Z
.end method

.method static native panelStatus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)I
.end method

.method private static native probeVirtual(Z)Ljava/lang/String;
.end method

.method private static native runVirtual(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/Surface;)I
.end method

.method private static declared-synchronized runtimeAvailable()Z
    .registers 4

    const-class v0, Lcom/dofamine/oxide/LicenseBridge;

    monitor-enter v0

    .line 8
    :try_start_3
    sget-boolean v1, Lcom/dofamine/oxide/LicenseBridge;->runtimeLoaded:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_45

    const/4 v2, 0x1

    if-eqz v1, :cond_a

    monitor-exit v0

    return v2

    .line 9
    :cond_a
    :try_start_a
    const-string v1, "dofamine_runtime"

    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    sput-boolean v2, Lcom/dofamine/oxide/LicenseBridge;->runtimeLoaded:Z
    :try_end_11
    .catch Ljava/lang/LinkageError; {:try_start_a .. :try_end_11} :catch_15
    .catch Ljava/lang/SecurityException; {:try_start_a .. :try_end_11} :catch_13
    .catchall {:try_start_a .. :try_end_11} :catchall_45

    monitor-exit v0

    return v2

    .line 10
    :catch_13
    move-exception v1

    goto :goto_16

    :catch_15
    move-exception v1

    :goto_16
    :try_start_16
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/dofamine/oxide/LicenseBridge;->runtimeError:Ljava/lang/String;

    const-string v2, "DofamineRuntime"

    const-string v3, "Native runtime could not load"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_42
    .catchall {:try_start_16 .. :try_end_42} :catchall_45

    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 7
    :catchall_45
    move-exception v1

    :try_start_46
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_45

    throw v1
.end method

.method static native toggleVirtualFreecam()V
.end method

.method static native toggleVirtualMenu()V
.end method

.method static native virtualAction(IZ)V
.end method

.method static native virtualFlight(FFFF)V
.end method

.method static native virtualFreecamState()I
.end method

.method static native virtualFullVisuals()Z
.end method

.method static native virtualHideRequested()Z
.end method

.method static native virtualInputBounds([I)V
.end method

.method static native virtualMenuOpen()Z
.end method

.method static native virtualPointer(FFZ)V
.end method

.method static virtualProbe(Z)Ljava/lang/String;
    .registers 3

    .line 14
    sget-boolean v0, Lcom/dofamine/oxide/LicenseBridge;->LOADED:Z

    if-eqz v0, :cond_29

    invoke-static {}, Lcom/dofamine/oxide/LicenseBridge;->runtimeAvailable()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_29

    .line 15
    :cond_b
    :try_start_b
    invoke-static {p0}, Lcom/dofamine/oxide/LicenseBridge;->probeVirtual(Z)Ljava/lang/String;

    move-result-object p0
    :try_end_f
    .catch Ljava/lang/LinkageError; {:try_start_b .. :try_end_f} :catch_10

    return-object p0

    :catch_10
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JNI probe unavailable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/LinkageError;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 14
    :cond_29
    :goto_29
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "JNI module unavailable"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Lcom/dofamine/oxide/LicenseBridge;->runtimeError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3f

    const-string v0, ""

    goto :goto_54

    :cond_3f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/dofamine/oxide/LicenseBridge;->runtimeError:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_54
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static virtualRun(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/Surface;)I
    .registers 6

    invoke-static {}, Lcom/dofamine/oxide/KeyAccess;->runtimeAllowed()Z

    move-result v0

    if-nez v0, :cond_9

    const/16 v0, 0x4d

    return v0

    .line 18
    :cond_9
    sget-boolean v0, Lcom/dofamine/oxide/LicenseBridge;->LOADED:Z

    const/16 v1, 0x4b

    if-eqz v0, :cond_1d

    invoke-static {}, Lcom/dofamine/oxide/LicenseBridge;->runtimeAvailable()Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_1d

    .line 19
    :cond_16
    :try_start_16
    invoke-static {p0, p1, p2, p3}, Lcom/dofamine/oxide/LicenseBridge;->runVirtual(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/Surface;)I

    move-result p0
    :try_end_1a
    .catch Ljava/lang/LinkageError; {:try_start_16 .. :try_end_1a} :catch_1b

    return p0

    :catch_1b
    move-exception p0

    return v1

    .line 18
    :cond_1d
    :goto_1d
    return v1
.end method

.method static native virtualSuspend(Z)V
.end method

.method static native virtualViewport(IIII)V
.end method
