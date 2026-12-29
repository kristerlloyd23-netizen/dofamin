###### Class top.niunaijun.blackbox.app.BActivityThread (top.niunaijun.blackbox.app.BActivityThread)
.class public Ltop/niunaijun/blackbox/app/BActivityThread;
.super Ltop/niunaijun/blackbox/core/IBActivityThread$Stub;
.source "BActivityThread.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final TAG:Ljava/lang/String; = "BActivityThread"

.field private static final mConfigLock:Ljava/lang/Object;

.field private static sBActivityThread:Ltop/niunaijun/blackbox/app/BActivityThread;


# instance fields
.field private mAppConfig:Ltop/niunaijun/blackbox/entity/AppConfig;

.field private mBoundApplication:Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;

.field private final mH:Landroid/os/Handler;

.field private mInitialApplication:Landroid/app/Application;

.field private final mProviders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/pm/ProviderInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 99
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ltop/niunaijun/blackbox/app/BActivityThread;->mConfigLock:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 90
    invoke-direct {p0}, Ltop/niunaijun/blackbox/core/IBActivityThread$Stub;-><init>()V

    .line 97
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mProviders:Ljava/util/List;

    .line 98
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    invoke-virtual {v0}, Ltop/niunaijun/blackbox/BlackBoxCore;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mH:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/Object;
    .registers 1

    .line 90
    sget-object v0, Ltop/niunaijun/blackbox/app/BActivityThread;->mConfigLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$102(Ltop/niunaijun/blackbox/app/BActivityThread;Ltop/niunaijun/blackbox/entity/AppConfig;)Ltop/niunaijun/blackbox/entity/AppConfig;
    .registers 2

    .line 90
    iput-object p1, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mAppConfig:Ltop/niunaijun/blackbox/entity/AppConfig;

    return-object p1
.end method

.method public static createPackageContext(Landroid/content/pm/ApplicationInfo;)Landroid/content/Context;
    .registers 3

    .line 388
    :try_start_0
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const/4 v1, 0x3

    invoke-virtual {v0, p0, v1}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object p0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_b} :catch_c

    return-object p0

    :catch_c
    move-exception p0

    .line 391
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static currentActivityThread()Ltop/niunaijun/blackbox/app/BActivityThread;
    .registers 2

    .line 106
    sget-object v0, Ltop/niunaijun/blackbox/app/BActivityThread;->sBActivityThread:Ltop/niunaijun/blackbox/app/BActivityThread;

    if-nez v0, :cond_17

    .line 107
    const-class v0, Ltop/niunaijun/blackbox/app/BActivityThread;

    monitor-enter v0

    .line 108
    :try_start_7
    sget-object v1, Ltop/niunaijun/blackbox/app/BActivityThread;->sBActivityThread:Ltop/niunaijun/blackbox/app/BActivityThread;

    if-nez v1, :cond_12

    .line 109
    new-instance v1, Ltop/niunaijun/blackbox/app/BActivityThread;

    invoke-direct {v1}, Ltop/niunaijun/blackbox/app/BActivityThread;-><init>()V

    sput-object v1, Ltop/niunaijun/blackbox/app/BActivityThread;->sBActivityThread:Ltop/niunaijun/blackbox/app/BActivityThread;

    .line 111
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 113
    :cond_17
    :goto_17
    sget-object v0, Ltop/niunaijun/blackbox/app/BActivityThread;->sBActivityThread:Ltop/niunaijun/blackbox/app/BActivityThread;

    return-object v0
.end method

.method public static getActivityByToken(Landroid/os/IBinder;)Landroid/app/Activity;
    .registers 2

    .line 583
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->mainThread()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lblack/android/app/BRActivityThread;->get(Ljava/lang/Object;)Lblack/android/app/ActivityThreadContext;

    move-result-object v0

    invoke-interface {v0}, Lblack/android/app/ActivityThreadContext;->mActivities()Ljava/util/Map;

    move-result-object v0

    .line 584
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lblack/android/app/BRActivityThreadActivityClientRecord;->get(Ljava/lang/Object;)Lblack/android/app/ActivityThreadActivityClientRecordContext;

    move-result-object p0

    invoke-interface {p0}, Lblack/android/app/ActivityThreadActivityClientRecordContext;->activity()Landroid/app/Activity;

    move-result-object p0

    return-object p0
.end method

.method public static getAppConfig()Ltop/niunaijun/blackbox/entity/AppConfig;
    .registers 2

    .line 117
    sget-object v0, Ltop/niunaijun/blackbox/app/BActivityThread;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 118
    :try_start_3
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->currentActivityThread()Ltop/niunaijun/blackbox/app/BActivityThread;

    move-result-object v1

    iget-object v1, v1, Ltop/niunaijun/blackbox/app/BActivityThread;->mAppConfig:Ltop/niunaijun/blackbox/entity/AppConfig;

    monitor-exit v0

    return-object v1

    :catchall_b
    move-exception v1

    .line 119
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method public static getAppPackageName()Ljava/lang/String;
    .registers 1

    .line 137
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppConfig()Ltop/niunaijun/blackbox/entity/AppConfig;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 138
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppConfig()Ltop/niunaijun/blackbox/entity/AppConfig;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackbox/entity/AppConfig;->packageName:Ljava/lang/String;

    return-object v0

    .line 139
    :cond_d
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->currentActivityThread()Ltop/niunaijun/blackbox/app/BActivityThread;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackbox/app/BActivityThread;->mInitialApplication:Landroid/app/Application;

    if-eqz v0, :cond_20

    .line 140
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->currentActivityThread()Ltop/niunaijun/blackbox/app/BActivityThread;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackbox/app/BActivityThread;->mInitialApplication:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_20
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getAppPid()I
    .registers 1

    .line 151
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppConfig()Ltop/niunaijun/blackbox/entity/AppConfig;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, -0x1

    goto :goto_e

    :cond_8
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppConfig()Ltop/niunaijun/blackbox/entity/AppConfig;

    move-result-object v0

    iget v0, v0, Ltop/niunaijun/blackbox/entity/AppConfig;->bpid:I

    :goto_e
    return v0
.end method

.method public static getAppProcessName()Ljava/lang/String;
    .registers 1

    .line 127
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppConfig()Ltop/niunaijun/blackbox/entity/AppConfig;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 128
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppConfig()Ltop/niunaijun/blackbox/entity/AppConfig;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackbox/entity/AppConfig;->processName:Ljava/lang/String;

    return-object v0

    .line 129
    :cond_d
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->currentActivityThread()Ltop/niunaijun/blackbox/app/BActivityThread;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackbox/app/BActivityThread;->mBoundApplication:Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;

    if-eqz v0, :cond_1e

    .line 130
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->currentActivityThread()Ltop/niunaijun/blackbox/app/BActivityThread;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackbox/app/BActivityThread;->mBoundApplication:Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;

    iget-object v0, v0, Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;->processName:Ljava/lang/String;

    return-object v0

    :cond_1e
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getApplication()Landroid/app/Application;
    .registers 1

    .line 147
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->currentActivityThread()Ltop/niunaijun/blackbox/app/BActivityThread;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackbox/app/BActivityThread;->mInitialApplication:Landroid/app/Application;

    return-object v0
.end method

.method public static getBAppId()I
    .registers 1

    .line 159
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getBUid()I

    move-result v0

    invoke-static {v0}, Ltop/niunaijun/blackbox/core/system/user/BUserHandle;->getAppId(I)I

    move-result v0

    return v0
.end method

.method public static getBUid()I
    .registers 1

    .line 155
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppConfig()Ltop/niunaijun/blackbox/entity/AppConfig;

    move-result-object v0

    if-nez v0, :cond_9

    const/16 v0, 0x2710

    goto :goto_f

    :cond_9
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppConfig()Ltop/niunaijun/blackbox/entity/AppConfig;

    move-result-object v0

    iget v0, v0, Ltop/niunaijun/blackbox/entity/AppConfig;->buid:I

    :goto_f
    return v0
.end method

.method public static getCallingBUid()I
    .registers 1

    .line 163
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppConfig()Ltop/niunaijun/blackbox/entity/AppConfig;

    move-result-object v0

    if-nez v0, :cond_b

    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getHostUid()I

    move-result v0

    goto :goto_11

    :cond_b
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppConfig()Ltop/niunaijun/blackbox/entity/AppConfig;

    move-result-object v0

    iget v0, v0, Ltop/niunaijun/blackbox/entity/AppConfig;->callingBUid:I

    :goto_11
    return v0
.end method

.method public static getProviders()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/ProviderInfo;",
            ">;"
        }
    .end annotation

    .line 123
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->currentActivityThread()Ltop/niunaijun/blackbox/app/BActivityThread;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackbox/app/BActivityThread;->mProviders:Ljava/util/List;

    return-object v0
.end method

.method public static getUid()I
    .registers 1

    .line 167
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppConfig()Ltop/niunaijun/blackbox/entity/AppConfig;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, -0x1

    goto :goto_e

    :cond_8
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppConfig()Ltop/niunaijun/blackbox/entity/AppConfig;

    move-result-object v0

    iget v0, v0, Ltop/niunaijun/blackbox/entity/AppConfig;->uid:I

    :goto_e
    return v0
.end method

.method public static getUserId()I
    .registers 1

    .line 171
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppConfig()Ltop/niunaijun/blackbox/entity/AppConfig;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    goto :goto_e

    :cond_8
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppConfig()Ltop/niunaijun/blackbox/entity/AppConfig;

    move-result-object v0

    iget v0, v0, Ltop/niunaijun/blackbox/entity/AppConfig;->userId:I

    :goto_e
    return v0
.end method

.method public static installProvider(Ljava/lang/Object;Landroid/content/Context;Landroid/content/pm/ProviderInfo;Ljava/lang/Object;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 419
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "installProvider"

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Reflector;->findMethodByFirstName(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_33

    const/4 v1, 0x1

    .line 421
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    const/4 v2, 0x6

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    aput-object p3, v2, v1

    const/4 p1, 0x2

    aput-object p2, v2, p1

    const/4 p1, 0x3

    .line 422
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    aput-object p2, v2, p1

    const/4 p1, 0x4

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    aput-object p2, v2, p1

    const/4 p1, 0x5

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    aput-object p2, v2, p1

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_33
    return-void
.end method

.method private installProviders(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/content/pm/ProviderInfo;",
            ">;)V"
        }
    .end annotation

    .line 397
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 399
    :try_start_4
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :catchall_8
    :cond_8
    :goto_8
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_35

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ProviderInfo;
    :try_end_14
    .catchall {:try_start_4 .. :try_end_14} :catchall_3c

    .line 401
    :try_start_14
    iget-object v3, v2, Landroid/content/pm/ProviderInfo;->processName:Ljava/lang/String;

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2c

    iget-object v3, v2, Landroid/content/pm/ProviderInfo;->processName:Ljava/lang/String;

    .line 402
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2c

    iget-boolean v3, v2, Landroid/content/pm/ProviderInfo;->multiprocess:Z

    if-eqz v3, :cond_8

    .line 403
    :cond_2c
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->mainThread()Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, p1, v2, v4}, Ltop/niunaijun/blackbox/app/BActivityThread;->installProvider(Ljava/lang/Object;Landroid/content/Context;Landroid/content/pm/ProviderInfo;Ljava/lang/Object;)V
    :try_end_34
    .catchall {:try_start_14 .. :try_end_34} :catchall_8

    goto :goto_8

    .line 409
    :cond_35
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 410
    invoke-static {}, Ltop/niunaijun/blackbox/fake/delegate/ContentProviderDelegate;->init()V

    return-void

    :catchall_3c
    move-exception p1

    .line 409
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 410
    invoke-static {}, Ltop/niunaijun/blackbox/fake/delegate/ContentProviderDelegate;->init()V

    .line 411
    throw p1
.end method

.method public static isThreadInit()Z
    .registers 1

    .line 102
    sget-object v0, Ltop/niunaijun/blackbox/app/BActivityThread;->sBActivityThread:Ltop/niunaijun/blackbox/app/BActivityThread;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method static synthetic lambda$finishActivity$1(Landroid/os/IBinder;)V
    .registers 4

    .line 503
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->mainThread()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lblack/android/app/BRActivityThread;->get(Ljava/lang/Object;)Lblack/android/app/ActivityThreadContext;

    move-result-object v0

    invoke-interface {v0}, Lblack/android/app/ActivityThreadContext;->mActivities()Ljava/util/Map;

    move-result-object v0

    .line 504
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    return-void

    .line 506
    :cond_13
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1a

    return-void

    .line 509
    :cond_1a
    invoke-static {p0}, Ltop/niunaijun/blackbox/app/BActivityThread;->getActivityByToken(Landroid/os/IBinder;)Landroid/app/Activity;

    move-result-object v0

    .line 511
    :goto_1e
    invoke-virtual {v0}, Landroid/app/Activity;->getParent()Landroid/app/Activity;

    move-result-object v1

    if-eqz v1, :cond_29

    .line 512
    invoke-virtual {v0}, Landroid/app/Activity;->getParent()Landroid/app/Activity;

    move-result-object v0

    goto :goto_1e

    .line 515
    :cond_29
    invoke-static {v0}, Lblack/android/app/BRActivity;->get(Ljava/lang/Object;)Lblack/android/app/ActivityContext;

    move-result-object v1

    invoke-interface {v1}, Lblack/android/app/ActivityContext;->mResultCode()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 516
    invoke-static {v0}, Lblack/android/app/BRActivity;->get(Ljava/lang/Object;)Lblack/android/app/ActivityContext;

    move-result-object v2

    invoke-interface {v2}, Lblack/android/app/ActivityContext;->mResultData()Landroid/content/Intent;

    move-result-object v2

    .line 517
    invoke-static {p0, v1, v2}, Ltop/niunaijun/blackbox/utils/compat/ActivityManagerCompat;->finishActivity(Landroid/os/IBinder;ILandroid/content/Intent;)Z

    .line 518
    invoke-static {v0}, Lblack/android/app/BRActivity;->get(Ljava/lang/Object;)Lblack/android/app/ActivityContext;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p0, v0}, Lblack/android/app/ActivityContext;->_set_mFinished(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$handleNewIntent$2(Landroid/content/Intent;Landroid/os/IBinder;)V
    .registers 6

    .line 526
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x16

    if-lt v0, v1, :cond_12

    .line 527
    invoke-static {}, Lblack/com/android/internal/content/BRReferrerIntent;->get()Lblack/com/android/internal/content/ReferrerIntentStatic;

    move-result-object v0

    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getHostPkg()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Lblack/com/android/internal/content/ReferrerIntentStatic;->_new(Landroid/content/Intent;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    .line 531
    :cond_12
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->mainThread()Ljava/lang/Object;

    move-result-object v0

    .line 532
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->mainThread()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lblack/android/app/BRActivityThread;->get(Ljava/lang/Object;)Lblack/android/app/ActivityThreadContext;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2, v2}, Lblack/android/app/ActivityThreadContext;->_check_performNewIntents(Landroid/os/IBinder;Ljava/util/List;)Ljava/lang/reflect/Method;

    move-result-object v1

    if-eqz v1, :cond_31

    .line 533
    invoke-static {v0}, Lblack/android/app/BRActivityThread;->get(Ljava/lang/Object;)Lblack/android/app/ActivityThreadContext;

    move-result-object v0

    .line 535
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 533
    invoke-interface {v0, p1, p0}, Lblack/android/app/ActivityThreadContext;->performNewIntents(Landroid/os/IBinder;Ljava/util/List;)Ljava/lang/Void;

    goto :goto_5e

    .line 537
    :cond_31
    invoke-static {v0}, Lblack/android/app/BRActivityThreadNMR1;->get(Ljava/lang/Object;)Lblack/android/app/ActivityThreadNMR1Context;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface {v1, v2, v2, v3}, Lblack/android/app/ActivityThreadNMR1Context;->_check_performNewIntents(Landroid/os/IBinder;Ljava/util/List;Z)Ljava/lang/reflect/Method;

    move-result-object v1

    if-eqz v1, :cond_49

    .line 538
    invoke-static {v0}, Lblack/android/app/BRActivityThreadNMR1;->get(Ljava/lang/Object;)Lblack/android/app/ActivityThreadNMR1Context;

    move-result-object v0

    .line 540
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    const/4 v1, 0x1

    .line 538
    invoke-interface {v0, p1, p0, v1}, Lblack/android/app/ActivityThreadNMR1Context;->performNewIntents(Landroid/os/IBinder;Ljava/util/List;Z)Ljava/lang/Void;

    goto :goto_5e

    .line 542
    :cond_49
    invoke-static {v0}, Lblack/android/app/BRActivityThreadQ;->get(Ljava/lang/Object;)Lblack/android/app/ActivityThreadQContext;

    move-result-object v1

    invoke-interface {v1, v2, v2}, Lblack/android/app/ActivityThreadQContext;->_check_handleNewIntent(Landroid/os/IBinder;Ljava/util/List;)Ljava/lang/reflect/Method;

    move-result-object v1

    if-eqz v1, :cond_5e

    .line 543
    invoke-static {v0}, Lblack/android/app/BRActivityThreadQ;->get(Ljava/lang/Object;)Lblack/android/app/ActivityThreadQContext;

    move-result-object v0

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p1, p0}, Lblack/android/app/ActivityThreadQContext;->handleNewIntent(Landroid/os/IBinder;Ljava/util/List;)Ljava/lang/Void;

    :cond_5e
    :goto_5e
    return-void
.end method

.method private onAfterApplicationOnCreate(Ljava/lang/String;Ljava/lang/String;Landroid/app/Application;)V
    .registers 7

    .line 600
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    invoke-virtual {v0}, Ltop/niunaijun/blackbox/BlackBoxCore;->getAppLifecycleCallbacks()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ltop/niunaijun/blackbox/app/configuration/AppLifecycleCallback;

    .line 601
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getUserId()I

    move-result v2

    invoke-virtual {v1, p1, p2, p3, v2}, Ltop/niunaijun/blackbox/app/configuration/AppLifecycleCallback;->afterApplicationOnCreate(Ljava/lang/String;Ljava/lang/String;Landroid/app/Application;I)V

    goto :goto_c

    :cond_20
    return-void
.end method

.method private onBeforeApplicationOnCreate(Ljava/lang/String;Ljava/lang/String;Landroid/app/Application;)V
    .registers 7

    .line 594
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    invoke-virtual {v0}, Ltop/niunaijun/blackbox/BlackBoxCore;->getAppLifecycleCallbacks()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ltop/niunaijun/blackbox/app/configuration/AppLifecycleCallback;

    .line 595
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getUserId()I

    move-result v2

    invoke-virtual {v1, p1, p2, p3, v2}, Ltop/niunaijun/blackbox/app/configuration/AppLifecycleCallback;->beforeApplicationOnCreate(Ljava/lang/String;Ljava/lang/String;Landroid/app/Application;I)V

    goto :goto_c

    :cond_20
    return-void
.end method

.method private onBeforeCreateApplication(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V
    .registers 7

    .line 588
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    invoke-virtual {v0}, Ltop/niunaijun/blackbox/BlackBoxCore;->getAppLifecycleCallbacks()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ltop/niunaijun/blackbox/app/configuration/AppLifecycleCallback;

    .line 589
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getUserId()I

    move-result v2

    invoke-virtual {v1, p1, p2, p3, v2}, Ltop/niunaijun/blackbox/app/configuration/AppLifecycleCallback;->beforeCreateApplication(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;I)V

    goto :goto_c

    :cond_20
    return-void
.end method


# virtual methods
.method public acquireContentProviderClient(Landroid/content/pm/ProviderInfo;)Landroid/os/IBinder;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 480
    invoke-virtual {p0}, Ltop/niunaijun/blackbox/app/BActivityThread;->isInit()Z

    move-result v0

    if-nez v0, :cond_15

    .line 481
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppConfig()Ltop/niunaijun/blackbox/entity/AppConfig;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackbox/entity/AppConfig;->packageName:Ljava/lang/String;

    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppConfig()Ltop/niunaijun/blackbox/entity/AppConfig;

    move-result-object v1

    iget-object v1, v1, Ltop/niunaijun/blackbox/entity/AppConfig;->processName:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Ltop/niunaijun/blackbox/app/BActivityThread;->bindApplication(Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    :cond_15
    iget-object p1, p1, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    const-string v0, ";"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 484
    array-length v0, p1

    const/4 v1, 0x0

    :goto_1f
    if-ge v1, v0, :cond_41

    aget-object v2, p1, v1

    .line 485
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 486
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/ContentResolver;->acquireContentProviderClient(Ljava/lang/String;)Landroid/content/ContentProviderClient;

    move-result-object v2

    .line 487
    invoke-static {v2}, Lblack/android/content/BRContentProviderClient;->get(Ljava/lang/Object;)Lblack/android/content/ContentProviderClientContext;

    move-result-object v2

    invoke-interface {v2}, Lblack/android/content/ContentProviderClientContext;->mContentProvider()Landroid/os/IInterface;

    move-result-object v2

    if-nez v2, :cond_3c

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    .line 490
    :cond_3c
    invoke-interface {v2}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    return-object p1

    :cond_41
    const/4 p1, 0x0

    return-object p1
.end method

.method public bindApplication()V
    .registers 3

    .line 463
    invoke-virtual {p0}, Ltop/niunaijun/blackbox/app/BActivityThread;->isInit()Z

    move-result v0

    if-nez v0, :cond_11

    .line 464
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppProcessName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Ltop/niunaijun/blackbox/app/BActivityThread;->bindApplication(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    return-void
.end method

.method public bindApplication(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 285
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_23

    .line 286
    new-instance v0, Landroid/os/ConditionVariable;

    invoke-direct {v0}, Landroid/os/ConditionVariable;-><init>()V

    .line 287
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v1

    invoke-virtual {v1}, Ltop/niunaijun/blackbox/BlackBoxCore;->getHandler()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$pBUJvxPfdekrFcDP3EZEUZdrgko;

    invoke-direct {v2, p0, p1, p2, v0}, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$pBUJvxPfdekrFcDP3EZEUZdrgko;-><init>(Ltop/niunaijun/blackbox/app/BActivityThread;Ljava/lang/String;Ljava/lang/String;Landroid/os/ConditionVariable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 291
    invoke-virtual {v0}, Landroid/os/ConditionVariable;->block()V

    goto :goto_26

    .line 293
    :cond_23
    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackbox/app/BActivityThread;->handleBindApplication(Ljava/lang/String;Ljava/lang/String;)V

    :goto_26
    return-void
.end method

.method public createJobService(Landroid/content/pm/ServiceInfo;)Landroid/app/job/JobService;
    .registers 16

    const-string v0, ": "

    const-string v1, "Unable to create JobService "

    .line 245
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->currentActivityThread()Ltop/niunaijun/blackbox/app/BActivityThread;

    move-result-object v2

    invoke-virtual {v2}, Ltop/niunaijun/blackbox/app/BActivityThread;->isInit()Z

    move-result v2

    if-nez v2, :cond_19

    .line 246
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->currentActivityThread()Ltop/niunaijun/blackbox/app/BActivityThread;

    move-result-object v2

    iget-object v3, p1, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v4, p1, Landroid/content/pm/ServiceInfo;->processName:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Ltop/niunaijun/blackbox/app/BActivityThread;->bindApplication(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    :cond_19
    iget-object v2, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mBoundApplication:Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;

    iget-object v2, v2, Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;->info:Ljava/lang/Object;

    invoke-static {v2}, Lblack/android/app/BRLoadedApk;->get(Ljava/lang/Object;)Lblack/android/app/LoadedApkContext;

    move-result-object v2

    invoke-interface {v2}, Lblack/android/app/LoadedApkContext;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    const/4 v3, 0x0

    .line 251
    :try_start_26
    iget-object v4, p1, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/job/JobService;
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_32} :catch_90

    .line 260
    :try_start_32
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p1, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    const/4 v6, 0x3

    invoke-virtual {v4, v5, v6}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v4

    .line 264
    invoke-static {v4}, Lblack/android/app/BRContextImpl;->get(Ljava/lang/Object;)Lblack/android/app/ContextImplContext;

    move-result-object v5

    invoke-interface {v5, v2}, Lblack/android/app/ContextImplContext;->setOuterContext(Landroid/content/Context;)Ljava/lang/Void;

    .line 265
    invoke-static {v2}, Lblack/android/app/BRService;->get(Ljava/lang/Object;)Lblack/android/app/ServiceContext;

    move-result-object v7

    .line 267
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->mainThread()Ljava/lang/Object;

    move-result-object v9

    iget-object v10, p1, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    .line 269
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->currentActivityThread()Ltop/niunaijun/blackbox/app/BActivityThread;

    move-result-object v5

    invoke-virtual {v5}, Ltop/niunaijun/blackbox/app/BActivityThread;->getActivityThread()Landroid/os/IBinder;

    move-result-object v11

    iget-object v12, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mInitialApplication:Landroid/app/Application;

    .line 271
    invoke-static {}, Lblack/android/app/BRActivityManagerNative;->get()Lblack/android/app/ActivityManagerNativeStatic;

    move-result-object v5

    invoke-interface {v5}, Lblack/android/app/ActivityManagerNativeStatic;->getDefault()Landroid/os/IInterface;

    move-result-object v13

    move-object v8, v4

    .line 265
    invoke-interface/range {v7 .. v13}, Lblack/android/app/ServiceContext;->attach(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;Landroid/os/IBinder;Landroid/app/Application;Ljava/lang/Object;)Ljava/lang/Void;

    .line 273
    invoke-static {v4}, Ltop/niunaijun/blackbox/utils/compat/ContextCompat;->fix(Landroid/content/Context;)V

    .line 274
    invoke-virtual {v2}, Landroid/app/job/JobService;->onCreate()V

    .line 275
    invoke-virtual {v2, v3}, Landroid/app/job/JobService;->onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    :try_end_6d
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_6d} :catch_6e

    return-object v2

    :catch_6e
    move-exception v2

    .line 278
    new-instance v3, Ljava/lang/RuntimeException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 280
    invoke-virtual {v2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    :catch_90
    move-exception v2

    .line 253
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 254
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    invoke-virtual {v2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BActivityThread"

    .line 254
    invoke-static {v0, p1}, Ltop/niunaijun/blackbox/utils/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3
.end method

.method public createService(Landroid/content/pm/ServiceInfo;Landroid/os/IBinder;)Landroid/app/Service;
    .registers 15

    const-string v0, ": "

    .line 206
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->currentActivityThread()Ltop/niunaijun/blackbox/app/BActivityThread;

    move-result-object v1

    invoke-virtual {v1}, Ltop/niunaijun/blackbox/app/BActivityThread;->isInit()Z

    move-result v1

    if-nez v1, :cond_17

    .line 207
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->currentActivityThread()Ltop/niunaijun/blackbox/app/BActivityThread;

    move-result-object v1

    iget-object v2, p1, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v3, p1, Landroid/content/pm/ServiceInfo;->processName:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Ltop/niunaijun/blackbox/app/BActivityThread;->bindApplication(Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    :cond_17
    iget-object v1, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mBoundApplication:Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;

    iget-object v1, v1, Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;->info:Ljava/lang/Object;

    invoke-static {v1}, Lblack/android/app/BRLoadedApk;->get(Ljava/lang/Object;)Lblack/android/app/LoadedApkContext;

    move-result-object v1

    invoke-interface {v1}, Lblack/android/app/LoadedApkContext;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    .line 212
    :try_start_23
    iget-object v2, p1, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Service;
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_2f} :catch_85

    .line 221
    :try_start_2f
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p1, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    const/4 v4, 0x3

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v2

    .line 225
    invoke-static {v2}, Lblack/android/app/BRContextImpl;->get(Ljava/lang/Object;)Lblack/android/app/ContextImplContext;

    move-result-object v3

    invoke-interface {v3, v1}, Lblack/android/app/ContextImplContext;->setOuterContext(Landroid/content/Context;)Ljava/lang/Void;

    .line 226
    invoke-static {v1}, Lblack/android/app/BRService;->get(Ljava/lang/Object;)Lblack/android/app/ServiceContext;

    move-result-object v5

    .line 228
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->mainThread()Ljava/lang/Object;

    move-result-object v7

    iget-object v8, p1, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    iget-object v10, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mInitialApplication:Landroid/app/Application;

    .line 232
    invoke-static {}, Lblack/android/app/BRActivityManagerNative;->get()Lblack/android/app/ActivityManagerNativeStatic;

    move-result-object v3

    invoke-interface {v3}, Lblack/android/app/ActivityManagerNativeStatic;->getDefault()Landroid/os/IInterface;

    move-result-object v11

    move-object v6, v2

    move-object v9, p2

    .line 226
    invoke-interface/range {v5 .. v11}, Lblack/android/app/ServiceContext;->attach(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;Landroid/os/IBinder;Landroid/app/Application;Ljava/lang/Object;)Ljava/lang/Void;

    .line 234
    invoke-static {v2}, Ltop/niunaijun/blackbox/utils/compat/ContextCompat;->fix(Landroid/content/Context;)V

    .line 235
    invoke-virtual {v1}, Landroid/app/Service;->onCreate()V
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_60} :catch_61

    return-object v1

    :catch_61
    move-exception p2

    .line 238
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unable to create service "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 240
    invoke-virtual {p2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_85
    move-exception p2

    .line 214
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    .line 215
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to instantiate service "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    invoke-virtual {p2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "BActivityThread"

    .line 215
    invoke-static {p2, p1}, Ltop/niunaijun/blackbox/utils/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1
.end method

.method public finishActivity(Landroid/os/IBinder;)V
    .registers 4

    .line 502
    iget-object v0, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mH:Landroid/os/Handler;

    new-instance v1, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$mBrFCcBuce8w8mRhuRNI9wJwLts;

    invoke-direct {v1, p1}, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$mBrFCcBuce8w8mRhuRNI9wJwLts;-><init>(Landroid/os/IBinder;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public getActivityThread()Landroid/os/IBinder;
    .registers 2

    .line 458
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->mainThread()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lblack/android/app/BRActivityThread;->get(Ljava/lang/Object;)Lblack/android/app/ActivityThreadContext;

    move-result-object v0

    invoke-interface {v0}, Lblack/android/app/ActivityThreadContext;->getApplicationThread()Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method

.method public getPackageInfo()Ljava/lang/Object;
    .registers 2

    .line 415
    iget-object v0, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mBoundApplication:Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;

    iget-object v0, v0, Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;->info:Ljava/lang/Object;

    return-object v0
.end method

.method public declared-synchronized handleBindApplication(Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    monitor-enter p0

    .line 298
    :try_start_1
    invoke-virtual {p0}, Ltop/niunaijun/blackbox/app/BActivityThread;->isInit()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_182

    if-eqz v0, :cond_9

    .line 299
    monitor-exit p0

    return-void

    .line 301
    :cond_9
    :try_start_9
    invoke-static {}, Ltop/niunaijun/blackbox/core/CrashHandler;->create()V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_c

    .line 305
    :catchall_c
    :try_start_c
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getBPackageManager()Ltop/niunaijun/blackbox/fake/frameworks/BPackageManager;

    move-result-object v0

    const/16 v1, 0x8

    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getUserId()I

    move-result v2

    invoke-virtual {v0, p1, v1, v2}, Ltop/niunaijun/blackbox/fake/frameworks/BPackageManager;->getPackageInfo(Ljava/lang/String;II)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 306
    iget-object v1, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 307
    iget-object v2, v0, Landroid/content/pm/PackageInfo;->providers:[Landroid/content/pm/ProviderInfo;

    const/4 v3, 0x0

    if-nez v2, :cond_25

    new-array v2, v3, [Landroid/content/pm/ProviderInfo;

    .line 308
    iput-object v2, v0, Landroid/content/pm/PackageInfo;->providers:[Landroid/content/pm/ProviderInfo;

    .line 310
    :cond_25
    iget-object v2, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mProviders:Ljava/util/List;

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->providers:[Landroid/content/pm/ProviderInfo;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 312
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->mainThread()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lblack/android/app/BRActivityThread;->get(Ljava/lang/Object;)Lblack/android/app/ActivityThreadContext;

    move-result-object v0

    invoke-interface {v0}, Lblack/android/app/ActivityThreadContext;->mBoundApplication()Ljava/lang/Object;

    move-result-object v0

    .line 314
    invoke-static {v1}, Ltop/niunaijun/blackbox/app/BActivityThread;->createPackageContext(Landroid/content/pm/ApplicationInfo;)Landroid/content/Context;

    move-result-object v2

    .line 315
    invoke-static {v2}, Lblack/android/app/BRContextImpl;->get(Ljava/lang/Object;)Lblack/android/app/ContextImplContext;

    move-result-object v4

    invoke-interface {v4}, Lblack/android/app/ContextImplContext;->mPackageInfo()Ljava/lang/Object;

    move-result-object v4

    .line 316
    invoke-static {v4}, Lblack/android/app/BRLoadedApk;->get(Ljava/lang/Object;)Lblack/android/app/LoadedApkContext;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-interface {v5, v6}, Lblack/android/app/LoadedApkContext;->_set_mSecurityViolation(Ljava/lang/Object;)V

    .line 318
    invoke-static {v4}, Lblack/android/app/BRLoadedApk;->get(Ljava/lang/Object;)Lblack/android/app/LoadedApkContext;

    move-result-object v5

    invoke-interface {v5, v1}, Lblack/android/app/LoadedApkContext;->_set_mApplicationInfo(Ljava/lang/Object;)V

    .line 320
    iget v5, v1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 v6, 0x9

    if-ge v5, v6, :cond_74

    .line 322
    new-instance v6, Landroid/os/StrictMode$ThreadPolicy$Builder;

    invoke-static {}, Landroid/os/StrictMode;->getThreadPolicy()Landroid/os/StrictMode$ThreadPolicy;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/os/StrictMode$ThreadPolicy$Builder;-><init>(Landroid/os/StrictMode$ThreadPolicy;)V

    invoke-virtual {v6}, Landroid/os/StrictMode$ThreadPolicy$Builder;->permitNetwork()Landroid/os/StrictMode$ThreadPolicy$Builder;

    move-result-object v6

    invoke-virtual {v6}, Landroid/os/StrictMode$ThreadPolicy$Builder;->build()Landroid/os/StrictMode$ThreadPolicy;

    move-result-object v6

    .line 323
    invoke-static {v6}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 325
    :cond_74
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x18

    if-lt v6, v7, :cond_7f

    if-ge v5, v7, :cond_7f

    .line 327
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/StrictModeCompat;->disableDeathOnFileUriExposure()Z

    .line 330
    :cond_7f
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1c

    if-lt v5, v6, :cond_a8

    .line 331
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getUserId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/dofamine/oxide/WebViewBootstrap;->guest(Ljava/lang/String;)V

    .line 334
    :cond_a8
    invoke-static {p2, v1}, Ltop/niunaijun/blackbox/core/env/VirtualRuntime;->setupRuntime(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;)V

    .line 336
    invoke-static {}, Lblack/dalvik/system/BRVMRuntime;->get()Lblack/dalvik/system/VMRuntimeStatic;

    move-result-object v5

    invoke-interface {v5}, Lblack/dalvik/system/VMRuntimeStatic;->getRuntime()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lblack/dalvik/system/BRVMRuntime;->get(Ljava/lang/Object;)Lblack/dalvik/system/VMRuntimeContext;

    move-result-object v5

    iget v6, v1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    invoke-interface {v5, v6}, Lblack/dalvik/system/VMRuntimeContext;->setTargetSdkVersion(I)Ljava/lang/Void;

    .line 337
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isS()Z

    move-result v5

    if-eqz v5, :cond_cb

    .line 338
    invoke-static {}, Lblack/android/graphics/BRCompatibility;->get()Lblack/android/graphics/CompatibilityStatic;

    move-result-object v5

    iget v6, v1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    invoke-interface {v5, v6}, Lblack/android/graphics/CompatibilityStatic;->setTargetSdkVersion(I)Ljava/lang/Void;

    .line 341
    :cond_cb
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v5}, Ltop/niunaijun/blackbox/core/NativeCore;->init(I)V

    .line 343
    invoke-static {}, Ltop/niunaijun/blackbox/core/IOCore;->get()Ltop/niunaijun/blackbox/core/IOCore;

    move-result-object v5

    invoke-virtual {v5, v2}, Ltop/niunaijun/blackbox/core/IOCore;->enableRedirect(Landroid/content/Context;)V

    .line 345
    new-instance v5, Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;

    invoke-direct {v5}, Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;-><init>()V

    .line 346
    iput-object v1, v5, Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;->appInfo:Landroid/content/pm/ApplicationInfo;

    .line 347
    iput-object p2, v5, Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;->processName:Ljava/lang/String;

    .line 348
    iput-object v4, v5, Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;->info:Ljava/lang/Object;

    .line 349
    iget-object v1, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mProviders:Ljava/util/List;

    iput-object v1, v5, Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;->providers:Ljava/util/List;

    .line 351
    invoke-static {v0}, Lblack/android/app/BRActivityThreadAppBindData;->get(Ljava/lang/Object;)Lblack/android/app/ActivityThreadAppBindDataContext;

    move-result-object v0

    .line 352
    new-instance v1, Landroid/content/ComponentName;

    iget-object v6, v5, Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v6, v6, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const-class v7, Landroid/app/Instrumentation;

    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v1, v6, v7}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lblack/android/app/ActivityThreadAppBindDataContext;->_set_instrumentationName(Ljava/lang/Object;)V

    .line 353
    iget-object v1, v5, Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;->appInfo:Landroid/content/pm/ApplicationInfo;

    invoke-interface {v0, v1}, Lblack/android/app/ActivityThreadAppBindDataContext;->_set_appInfo(Ljava/lang/Object;)V

    .line 354
    iget-object v1, v5, Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;->info:Ljava/lang/Object;

    invoke-interface {v0, v1}, Lblack/android/app/ActivityThreadAppBindDataContext;->_set_info(Ljava/lang/Object;)V

    .line 355
    iget-object v1, v5, Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;->processName:Ljava/lang/String;

    invoke-interface {v0, v1}, Lblack/android/app/ActivityThreadAppBindDataContext;->_set_processName(Ljava/lang/Object;)V

    .line 356
    iget-object v1, v5, Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;->providers:Ljava/util/List;

    invoke-interface {v0, v1}, Lblack/android/app/ActivityThreadAppBindDataContext;->_set_providers(Ljava/lang/Object;)V

    .line 358
    iput-object v5, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mBoundApplication:Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;

    .line 361
    invoke-static {}, Lblack/android/security/net/config/BRNetworkSecurityConfigProvider;->getRealClass()Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_124

    const-string v0, "AndroidNSSP"

    .line 362
    invoke-static {v0}, Ljava/security/Security;->removeProvider(Ljava/lang/String;)V

    .line 363
    invoke-static {}, Lblack/android/security/net/config/BRNetworkSecurityConfigProvider;->get()Lblack/android/security/net/config/NetworkSecurityConfigProviderStatic;

    move-result-object v0

    invoke-interface {v0, v2}, Lblack/android/security/net/config/NetworkSecurityConfigProviderStatic;->install(Landroid/content/Context;)Ljava/lang/Void;
    :try_end_124
    .catchall {:try_start_c .. :try_end_124} :catchall_182

    .line 367
    :cond_124
    :try_start_124
    invoke-direct {p0, p1, p2, v2}, Ltop/niunaijun/blackbox/app/BActivityThread;->onBeforeCreateApplication(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V

    .line 368
    invoke-static {v4}, Lblack/android/app/BRLoadedApk;->getWithException(Ljava/lang/Object;)Lblack/android/app/LoadedApkContext;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v3, v1}, Lblack/android/app/LoadedApkContext;->makeApplication(ZLandroid/app/Instrumentation;)Landroid/app/Application;

    move-result-object v0

    .line 369
    iput-object v0, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mInitialApplication:Landroid/app/Application;

    .line 370
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->mainThread()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lblack/android/app/BRActivityThread;->get(Ljava/lang/Object;)Lblack/android/app/ActivityThreadContext;

    move-result-object v1

    iget-object v2, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mInitialApplication:Landroid/app/Application;

    invoke-interface {v1, v2}, Lblack/android/app/ActivityThreadContext;->_set_mInitialApplication(Ljava/lang/Object;)V

    .line 371
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->mainThread()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lblack/android/app/BRActivityThread;->get(Ljava/lang/Object;)Lblack/android/app/ActivityThreadContext;

    move-result-object v1

    invoke-interface {v1}, Lblack/android/app/ActivityThreadContext;->getSystemContext()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-static {v1}, Ltop/niunaijun/blackbox/utils/compat/ContextCompat;->fix(Landroid/content/Context;)V

    .line 372
    iget-object v1, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mInitialApplication:Landroid/app/Application;

    invoke-static {v1}, Ltop/niunaijun/blackbox/utils/compat/ContextCompat;->fix(Landroid/content/Context;)V

    .line 373
    iget-object v1, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mInitialApplication:Landroid/app/Application;

    iget-object v2, v5, Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;->processName:Ljava/lang/String;

    iget-object v3, v5, Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;->providers:Ljava/util/List;

    invoke-direct {p0, v1, v2, v3}, Ltop/niunaijun/blackbox/app/BActivityThread;->installProviders(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    .line 375
    invoke-direct {p0, p1, p2, v0}, Ltop/niunaijun/blackbox/app/BActivityThread;->onBeforeApplicationOnCreate(Ljava/lang/String;Ljava/lang/String;Landroid/app/Application;)V

    .line 376
    invoke-static {}, Ltop/niunaijun/blackbox/fake/delegate/AppInstrumentation;->get()Ltop/niunaijun/blackbox/fake/delegate/AppInstrumentation;

    move-result-object v1

    invoke-virtual {v1, v0}, Ltop/niunaijun/blackbox/fake/delegate/AppInstrumentation;->callApplicationOnCreate(Landroid/app/Application;)V

    .line 377
    invoke-direct {p0, p1, p2, v0}, Ltop/niunaijun/blackbox/app/BActivityThread;->onAfterApplicationOnCreate(Ljava/lang/String;Ljava/lang/String;Landroid/app/Application;)V

    .line 379
    invoke-static {}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->get()Ltop/niunaijun/blackbox/fake/hook/HookManager;

    move-result-object p1

    const-class p2, Ltop/niunaijun/blackbox/fake/service/HCallbackProxy;

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->checkEnv(Ljava/lang/Class;)V
    :try_end_174
    .catch Ljava/lang/Exception; {:try_start_124 .. :try_end_174} :catch_176
    .catchall {:try_start_124 .. :try_end_174} :catchall_182

    .line 384
    monitor-exit p0

    return-void

    :catch_176
    move-exception p1

    .line 381
    :try_start_177
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 382
    new-instance p2, Ljava/lang/RuntimeException;

    const-string v0, "Unable to makeApplication"

    invoke-direct {p2, v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
    :try_end_182
    .catchall {:try_start_177 .. :try_end_182} :catchall_182

    :catchall_182
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public handleNewIntent(Landroid/os/IBinder;Landroid/content/Intent;)V
    .registers 3

    invoke-static {p1, p2}, Ltop/niunaijun/blackboxa/importer/ActivityIntentCompat;->schedule(Landroid/os/IBinder;Landroid/content/Intent;)V

    return-void
.end method

.method public initProcess(Ltop/niunaijun/blackbox/entity/AppConfig;)V
    .registers 6

    .line 175
    sget-object v0, Ltop/niunaijun/blackbox/app/BActivityThread;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 176
    :try_start_3
    iget-object v1, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mAppConfig:Ltop/niunaijun/blackbox/entity/AppConfig;

    if-eqz v1, :cond_39

    iget-object v1, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mAppConfig:Ltop/niunaijun/blackbox/entity/AppConfig;

    iget-object v1, v1, Ltop/niunaijun/blackbox/entity/AppConfig;->packageName:Ljava/lang/String;

    iget-object v2, p1, Ltop/niunaijun/blackbox/entity/AppConfig;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    goto :goto_39

    .line 178
    :cond_14
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "reject init process: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Ltop/niunaijun/blackbox/entity/AppConfig;->processName:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", this process is : "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mAppConfig:Ltop/niunaijun/blackbox/entity/AppConfig;

    iget-object p1, p1, Ltop/niunaijun/blackbox/entity/AppConfig;->processName:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 180
    :cond_39
    :goto_39
    iput-object p1, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mAppConfig:Ltop/niunaijun/blackbox/entity/AppConfig;

    invoke-static {}, Ltop/niunaijun/blackboxa/importer/CallerIdentity;->register()V

    invoke-static {}, Ltop/niunaijun/blackboxa/importer/LocaleServiceCompat;->install()V

    invoke-static {}, Ltop/niunaijun/blackboxa/importer/VirtualDeviceId;->prepare()V

    .line 181
    invoke-virtual {p0}, Ltop/niunaijun/blackbox/app/BActivityThread;->asBinder()Landroid/os/IBinder;

    move-result-object p1
    :try_end_48
    .catchall {:try_start_3 .. :try_end_48} :catchall_58

    .line 183
    :try_start_48
    new-instance v1, Ltop/niunaijun/blackbox/app/BActivityThread$1;

    invoke-direct {v1, p0, p1}, Ltop/niunaijun/blackbox/app/BActivityThread$1;-><init>(Ltop/niunaijun/blackbox/app/BActivityThread;Landroid/os/IBinder;)V

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_51
    .catch Landroid/os/RemoteException; {:try_start_48 .. :try_end_51} :catch_52
    .catchall {:try_start_48 .. :try_end_51} :catchall_58

    goto :goto_56

    :catch_52
    move-exception p1

    .line 196
    :try_start_53
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 198
    :goto_56
    monitor-exit v0

    return-void

    :catchall_58
    move-exception p1

    monitor-exit v0
    :try_end_5a
    .catchall {:try_start_53 .. :try_end_5a} :catchall_58

    throw p1
.end method

.method public isInit()Z
    .registers 2

    .line 202
    iget-object v0, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mBoundApplication:Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public synthetic lambda$bindApplication$0$BActivityThread(Ljava/lang/String;Ljava/lang/String;Landroid/os/ConditionVariable;)V
    .registers 4

    .line 288
    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackbox/app/BActivityThread;->handleBindApplication(Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    invoke-virtual {p3}, Landroid/os/ConditionVariable;->open()V

    return-void
.end method

.method public synthetic lambda$scheduleReceiver$3$BActivityThread(Ltop/niunaijun/blackbox/entity/am/ReceiverData;)V
    .registers 8

    .line 555
    iget-object v0, p1, Ltop/niunaijun/blackbox/entity/am/ReceiverData;->intent:Landroid/content/Intent;

    .line 556
    iget-object v1, p1, Ltop/niunaijun/blackbox/entity/am/ReceiverData;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 557
    iget-object v2, p1, Ltop/niunaijun/blackbox/entity/am/ReceiverData;->data:Ltop/niunaijun/blackbox/entity/am/PendingResultData;

    invoke-virtual {v2}, Ltop/niunaijun/blackbox/entity/am/PendingResultData;->build()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object v2

    const/4 v3, 0x0

    .line 560
    :try_start_b
    iget-object v4, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mInitialApplication:Landroid/app/Application;

    invoke-virtual {v4}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object v4

    .line 561
    invoke-virtual {v4}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    .line 562
    invoke-virtual {v0, v5}, Landroid/content/Intent;->setExtrasClassLoader(Ljava/lang/ClassLoader;)V

    .line 564
    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v5, v1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/BroadcastReceiver;
    :try_end_24
    .catchall {:try_start_b .. :try_end_24} :catchall_48

    .line 565
    :try_start_24
    invoke-static {v1}, Lblack/android/content/BRBroadcastReceiver;->get(Ljava/lang/Object;)Lblack/android/content/BroadcastReceiverContext;

    move-result-object v3

    invoke-interface {v3, v2}, Lblack/android/content/BroadcastReceiverContext;->setPendingResult(Ljava/lang/Object;)Ljava/lang/Void;

    .line 566
    invoke-virtual {v1, v4, v0}, Landroid/content/BroadcastReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    .line 567
    invoke-static {v1}, Lblack/android/content/BRBroadcastReceiver;->get(Ljava/lang/Object;)Lblack/android/content/BroadcastReceiverContext;

    move-result-object v2

    invoke-interface {v2}, Lblack/android/content/BroadcastReceiverContext;->getPendingResult()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object v2

    if-eqz v2, :cond_3b

    .line 569
    invoke-virtual {v2}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 571
    :cond_3b
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getBActivityManager()Ltop/niunaijun/blackbox/fake/frameworks/BActivityManager;

    move-result-object v2

    iget-object p1, p1, Ltop/niunaijun/blackbox/entity/am/ReceiverData;->data:Ltop/niunaijun/blackbox/entity/am/PendingResultData;

    invoke-virtual {v2, p1}, Ltop/niunaijun/blackbox/fake/frameworks/BActivityManager;->finishBroadcast(Ltop/niunaijun/blackbox/entity/am/PendingResultData;)V
    :try_end_44
    .catchall {:try_start_24 .. :try_end_44} :catchall_45

    goto :goto_6a

    :catchall_45
    move-exception p1

    move-object v3, v1

    goto :goto_49

    :catchall_48
    move-exception p1

    .line 573
    :goto_49
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 574
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error receiving broadcast "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " in "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BActivityThread"

    invoke-static {v0, p1}, Ltop/niunaijun/blackbox/utils/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_6a
    return-void
.end method

.method public loadXposed(Landroid/content/Context;)V
    .registers 8

    .line 427
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppPackageName()Ljava/lang/String;

    move-result-object v0

    .line 428
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppProcessName()Ljava/lang/String;

    move-result-object v1

    .line 429
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_60

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_60

    invoke-static {}, Ltop/niunaijun/blackbox/fake/frameworks/BXposedManager;->get()Ltop/niunaijun/blackbox/fake/frameworks/BXposedManager;

    move-result-object v2

    invoke-virtual {v2}, Ltop/niunaijun/blackbox/fake/frameworks/BXposedManager;->isXPEnable()Z

    move-result v2

    if-eqz v2, :cond_60

    .line 433
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 435
    invoke-static {}, Ltop/niunaijun/blackbox/fake/frameworks/BXposedManager;->get()Ltop/niunaijun/blackbox/fake/frameworks/BXposedManager;

    move-result-object v3

    invoke-virtual {v3}, Ltop/niunaijun/blackbox/fake/frameworks/BXposedManager;->getInstalledModules()Ljava/util/List;

    move-result-object v3

    .line 436
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_53

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ltop/niunaijun/blackbox/entity/pm/InstalledModule;

    .line 437
    iget-boolean v5, v4, Ltop/niunaijun/blackbox/entity/pm/InstalledModule;->enable:Z

    if-nez v5, :cond_3f

    goto :goto_2e

    .line 441
    :cond_3f
    :try_start_3f
    new-instance v5, Ljava/io/File;

    invoke-virtual {v4}, Ltop/niunaijun/blackbox/entity/pm/InstalledModule;->getApplication()Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    iget-object v4, v4, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Ltop/canyie/pine/xposed/PineXposed;->loadModule(Ljava/io/File;)V
    :try_end_4d
    .catchall {:try_start_3f .. :try_end_4d} :catchall_4e

    goto :goto_2e

    :catchall_4e
    move-exception v4

    .line 443
    invoke-virtual {v4}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_2e

    .line 447
    :cond_53
    :try_start_53
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    invoke-virtual {p1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    invoke-static {v0, v1, v3, v2, p1}, Ltop/canyie/pine/xposed/PineXposed;->onPackageLoad(Ljava/lang/String;Ljava/lang/String;Landroid/content/pm/ApplicationInfo;ZLjava/lang/ClassLoader;)V
    :try_end_5e
    .catchall {:try_start_53 .. :try_end_5e} :catchall_5f

    goto :goto_60

    :catchall_5f
    nop

    .line 451
    :cond_60
    :goto_60
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object p1

    invoke-virtual {p1}, Ltop/niunaijun/blackbox/BlackBoxCore;->isHideXposed()Z

    move-result p1

    if-eqz p1, :cond_6d

    .line 452
    invoke-static {}, Ltop/niunaijun/blackbox/core/NativeCore;->hideXposed()V

    :cond_6d
    return-void
.end method

.method public peekService(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3

    .line 497
    invoke-static {}, Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;->get()Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;

    move-result-object v0

    invoke-virtual {v0, p1}, Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;->peekService(Landroid/content/Intent;)Landroid/os/IBinder;

    move-result-object p1

    return-object p1
.end method

.method public restartJobService(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    return-void
.end method

.method public scheduleReceiver(Ltop/niunaijun/blackbox/entity/am/ReceiverData;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 550
    invoke-virtual {p0}, Ltop/niunaijun/blackbox/app/BActivityThread;->isInit()Z

    move-result v0

    if-nez v0, :cond_9

    .line 551
    invoke-virtual {p0}, Ltop/niunaijun/blackbox/app/BActivityThread;->bindApplication()V

    .line 553
    :cond_9
    iget-object v0, p0, Ltop/niunaijun/blackbox/app/BActivityThread;->mH:Landroid/os/Handler;

    new-instance v1, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$MyRhPh4tGuumVz_Cwv75BCIFEnE;

    invoke-direct {v1, p0, p1}, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$MyRhPh4tGuumVz_Cwv75BCIFEnE;-><init>(Ltop/niunaijun/blackbox/app/BActivityThread;Ltop/niunaijun/blackbox/entity/am/ReceiverData;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public stopService(Landroid/content/Intent;)V
    .registers 3

    .line 470
    invoke-static {}, Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;->get()Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;

    move-result-object v0

    invoke-virtual {v0, p1}, Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;->stopService(Landroid/content/Intent;)V

    return-void
.end method

###### Class top.niunaijun.blackbox.app.BActivityThread.AnonymousClass1 (top.niunaijun.blackbox.app.BActivityThread$1)
.class Ltop/niunaijun/blackbox/app/BActivityThread$1;
.super Ljava/lang/Object;
.source "BActivityThread.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackbox/app/BActivityThread;->initProcess(Ltop/niunaijun/blackbox/entity/AppConfig;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackbox/app/BActivityThread;

.field final synthetic val$iBinder:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackbox/app/BActivityThread;Landroid/os/IBinder;)V
    .registers 3

    .line 183
    iput-object p1, p0, Ltop/niunaijun/blackbox/app/BActivityThread$1;->this$0:Ltop/niunaijun/blackbox/app/BActivityThread;

    iput-object p2, p0, Ltop/niunaijun/blackbox/app/BActivityThread$1;->val$iBinder:Landroid/os/IBinder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 4

    .line 186
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->access$000()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 188
    :try_start_5
    iget-object v1, p0, Ltop/niunaijun/blackbox/app/BActivityThread$1;->val$iBinder:Landroid/os/IBinder;

    const/4 v2, 0x0

    invoke-interface {v1, p0, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_b} :catch_e
    .catchall {:try_start_5 .. :try_end_b} :catchall_c

    goto :goto_e

    :catchall_c
    move-exception v1

    goto :goto_16

    .line 191
    :catch_e
    :goto_e
    :try_start_e
    iget-object v1, p0, Ltop/niunaijun/blackbox/app/BActivityThread$1;->this$0:Ltop/niunaijun/blackbox/app/BActivityThread;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ltop/niunaijun/blackbox/app/BActivityThread;->access$102(Ltop/niunaijun/blackbox/app/BActivityThread;Ltop/niunaijun/blackbox/entity/AppConfig;)Ltop/niunaijun/blackbox/entity/AppConfig;

    .line 192
    monitor-exit v0

    return-void

    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_e .. :try_end_17} :catchall_c

    throw v1
.end method

###### Class top.niunaijun.blackbox.app.BActivityThread.AppBindData (top.niunaijun.blackbox.app.BActivityThread$AppBindData)
.class public Ltop/niunaijun/blackbox/app/BActivityThread$AppBindData;
.super Ljava/lang/Object;
.source "BActivityThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/app/BActivityThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AppBindData"
.end annotation


# instance fields
.field appInfo:Landroid/content/pm/ApplicationInfo;

.field info:Ljava/lang/Object;

.field processName:Ljava/lang/String;

.field providers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/pm/ProviderInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 605
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.app.$$Lambda$BActivityThread$MyRhPh4tGuumVz_Cwv75BCIFEnE (top.niunaijun.blackbox.app.-$$Lambda$BActivityThread$MyRhPh4tGuumVz_Cwv75BCIFEnE)
.class public final synthetic Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$MyRhPh4tGuumVz_Cwv75BCIFEnE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ltop/niunaijun/blackbox/app/BActivityThread;

.field public final synthetic f$1:Ltop/niunaijun/blackbox/entity/am/ReceiverData;


# direct methods
.method public synthetic constructor <init>(Ltop/niunaijun/blackbox/app/BActivityThread;Ltop/niunaijun/blackbox/entity/am/ReceiverData;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$MyRhPh4tGuumVz_Cwv75BCIFEnE;->f$0:Ltop/niunaijun/blackbox/app/BActivityThread;

    iput-object p2, p0, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$MyRhPh4tGuumVz_Cwv75BCIFEnE;->f$1:Ltop/niunaijun/blackbox/entity/am/ReceiverData;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$MyRhPh4tGuumVz_Cwv75BCIFEnE;->f$0:Ltop/niunaijun/blackbox/app/BActivityThread;

    iget-object v1, p0, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$MyRhPh4tGuumVz_Cwv75BCIFEnE;->f$1:Ltop/niunaijun/blackbox/entity/am/ReceiverData;

    invoke-virtual {v0, v1}, Ltop/niunaijun/blackbox/app/BActivityThread;->lambda$scheduleReceiver$3$BActivityThread(Ltop/niunaijun/blackbox/entity/am/ReceiverData;)V

    return-void
.end method

###### Class top.niunaijun.blackbox.app.$$Lambda$BActivityThread$mBrFCcBuce8w8mRhuRNI9wJwLts (top.niunaijun.blackbox.app.-$$Lambda$BActivityThread$mBrFCcBuce8w8mRhuRNI9wJwLts)
.class public final synthetic Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$mBrFCcBuce8w8mRhuRNI9wJwLts;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/os/IBinder;


# direct methods
.method public synthetic constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$mBrFCcBuce8w8mRhuRNI9wJwLts;->f$0:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$mBrFCcBuce8w8mRhuRNI9wJwLts;->f$0:Landroid/os/IBinder;

    invoke-static {v0}, Ltop/niunaijun/blackbox/app/BActivityThread;->lambda$finishActivity$1(Landroid/os/IBinder;)V

    return-void
.end method

###### Class top.niunaijun.blackbox.app.$$Lambda$BActivityThread$pBUJvxPfdekrFcDP3EZEUZdrgko (top.niunaijun.blackbox.app.-$$Lambda$BActivityThread$pBUJvxPfdekrFcDP3EZEUZdrgko)
.class public final synthetic Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$pBUJvxPfdekrFcDP3EZEUZdrgko;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ltop/niunaijun/blackbox/app/BActivityThread;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/os/ConditionVariable;


# direct methods
.method public synthetic constructor <init>(Ltop/niunaijun/blackbox/app/BActivityThread;Ljava/lang/String;Ljava/lang/String;Landroid/os/ConditionVariable;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$pBUJvxPfdekrFcDP3EZEUZdrgko;->f$0:Ltop/niunaijun/blackbox/app/BActivityThread;

    iput-object p2, p0, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$pBUJvxPfdekrFcDP3EZEUZdrgko;->f$1:Ljava/lang/String;

    iput-object p3, p0, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$pBUJvxPfdekrFcDP3EZEUZdrgko;->f$2:Ljava/lang/String;

    iput-object p4, p0, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$pBUJvxPfdekrFcDP3EZEUZdrgko;->f$3:Landroid/os/ConditionVariable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$pBUJvxPfdekrFcDP3EZEUZdrgko;->f$0:Ltop/niunaijun/blackbox/app/BActivityThread;

    iget-object v1, p0, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$pBUJvxPfdekrFcDP3EZEUZdrgko;->f$1:Ljava/lang/String;

    iget-object v2, p0, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$pBUJvxPfdekrFcDP3EZEUZdrgko;->f$2:Ljava/lang/String;

    iget-object v3, p0, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$pBUJvxPfdekrFcDP3EZEUZdrgko;->f$3:Landroid/os/ConditionVariable;

    invoke-virtual {v0, v1, v2, v3}, Ltop/niunaijun/blackbox/app/BActivityThread;->lambda$bindApplication$0$BActivityThread(Ljava/lang/String;Ljava/lang/String;Landroid/os/ConditionVariable;)V

    return-void
.end method
