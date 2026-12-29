###### Class top.niunaijun.blackbox.core.system.ProcessRecord (top.niunaijun.blackbox.core.system.ProcessRecord)
.class public Ltop/niunaijun/blackbox/core/system/ProcessRecord;
.super Landroid/os/Binder;
.source "ProcessRecord.java"


# instance fields
.field public appThread:Landroid/os/IInterface;

.field public bActivityThread:Ltop/niunaijun/blackbox/core/IBActivityThread;

.field public bpid:I

.field public buid:I

.field public callingBUid:I

.field public final info:Landroid/content/pm/ApplicationInfo;

.field public initLock:Landroid/os/ConditionVariable;

.field public pid:I

.field public final processName:Ljava/lang/String;

.field public uid:I

.field public userId:I


# direct methods
.method public constructor <init>(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)V
    .registers 4

    .line 29
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 27
    new-instance v0, Landroid/os/ConditionVariable;

    invoke-direct {v0}, Landroid/os/ConditionVariable;-><init>()V

    iput-object v0, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->initLock:Landroid/os/ConditionVariable;

    .line 30
    iput-object p1, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    .line 31
    iput-object p2, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->processName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCallingBUid()I
    .registers 2

    .line 35
    iget v0, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->callingBUid:I

    return v0
.end method

.method public getClientConfig()Ltop/niunaijun/blackbox/entity/AppConfig;
    .registers 3

    .line 48
    new-instance v0, Ltop/niunaijun/blackbox/entity/AppConfig;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/entity/AppConfig;-><init>()V

    .line 49
    iget-object v1, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iput-object v1, v0, Ltop/niunaijun/blackbox/entity/AppConfig;->packageName:Ljava/lang/String;

    .line 50
    iget-object v1, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->processName:Ljava/lang/String;

    iput-object v1, v0, Ltop/niunaijun/blackbox/entity/AppConfig;->processName:Ljava/lang/String;

    .line 51
    iget v1, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->bpid:I

    iput v1, v0, Ltop/niunaijun/blackbox/entity/AppConfig;->bpid:I

    .line 52
    iget v1, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->buid:I

    iput v1, v0, Ltop/niunaijun/blackbox/entity/AppConfig;->buid:I

    .line 53
    iget v1, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->uid:I

    iput v1, v0, Ltop/niunaijun/blackbox/entity/AppConfig;->uid:I

    .line 54
    iget v1, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->callingBUid:I

    iput v1, v0, Ltop/niunaijun/blackbox/entity/AppConfig;->callingBUid:I

    .line 55
    iget v1, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->userId:I

    iput v1, v0, Ltop/niunaijun/blackbox/entity/AppConfig;->userId:I

    .line 56
    iput-object p0, v0, Ltop/niunaijun/blackbox/entity/AppConfig;->token:Landroid/os/IBinder;

    return-object v0
.end method

.method public getPackageName()Ljava/lang/String;
    .registers 2

    .line 71
    iget-object v0, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public getProviderAuthority()Ljava/lang/String;
    .registers 2

    .line 44
    iget v0, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->bpid:I

    invoke-static {v0}, Ltop/niunaijun/blackbox/proxy/ProxyManifest;->getProxyAuthorities(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/Object;

    .line 40
    iget-object v1, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->processName:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget v1, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->pid:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget v1, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->buid:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget v1, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->bpid:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    iget v1, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->uid:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iget v1, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->pid:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    iget v1, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->userId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public kill()V
    .registers 2

    .line 61
    iget v0, p0, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->pid:I

    if-lez v0, :cond_c

    .line 63
    :try_start_4
    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_8

    goto :goto_c

    :catchall_8
    move-exception v0

    .line 65
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_c
    :goto_c
    return-void
.end method
