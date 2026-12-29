###### Class top.canyie.pine.Pine (top.canyie.pine.Pine)
.class public final Ltop/canyie/pine/Pine;
.super Ljava/lang/Object;
.source "Pine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/canyie/pine/Pine$CallFrame;,
        Ltop/canyie/pine/Pine$HookRecord;,
        Ltop/canyie/pine/Pine$HookHandler;,
        Ltop/canyie/pine/Pine$HookMode;,
        Ltop/canyie/pine/Pine$LibLoader;,
        Ltop/canyie/pine/Pine$HookListener;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final ARCH_ARM:I = 0x1

.field private static final ARCH_ARM64:I = 0x2

.field private static final ARCH_X86:I = 0x3

.field public static final EMPTY_OBJECT_ARRAY:[Ljava/lang/Object;

.field private static final TAG:Ljava/lang/String; = "Pine"

.field private static arch:I

.field private static volatile hookMode:I

.field private static volatile initialized:Z

.field private static final sBridgeMethods:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation
.end field

.field private static sHookHandler:Ltop/canyie/pine/Pine$HookHandler;

.field private static sHookListener:Ltop/canyie/pine/Pine$HookListener;

.field private static final sHookLock:Ljava/lang/Object;

.field private static final sHookRecords:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ltop/canyie/pine/Pine$HookRecord;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    .line 29
    sput-object v1, Ltop/canyie/pine/Pine;->EMPTY_OBJECT_ARRAY:[Ljava/lang/Object;

    .line 34
    new-instance v1, Ljava/util/HashMap;

    const/16 v2, 0x8

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {v1, v2, v3}, Ljava/util/HashMap;-><init>(IF)V

    sput-object v1, Ltop/canyie/pine/Pine;->sBridgeMethods:Ljava/util/Map;

    .line 35
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v1, Ltop/canyie/pine/Pine;->sHookRecords:Ljava/util/Map;

    .line 36
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Ltop/canyie/pine/Pine;->sHookLock:Ljava/lang/Object;

    .line 38
    sput v0, Ltop/canyie/pine/Pine;->hookMode:I

    .line 39
    new-instance v0, Ltop/canyie/pine/Pine$1;

    invoke-direct {v0}, Ltop/canyie/pine/Pine$1;-><init>()V

    sput-object v0, Ltop/canyie/pine/Pine;->sHookHandler:Ltop/canyie/pine/Pine$HookHandler;

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Use static methods"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static callBackupMethod(Ljava/lang/reflect/Member;Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 427
    sget v0, Ltop/canyie/pine/PineConfig;->sdkLevel:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_15

    .line 430
    invoke-interface {p0}, Ljava/lang/reflect/Member;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v0

    .line 431
    invoke-static {p0, p1}, Ltop/canyie/pine/Pine;->updateDeclaringClass(Ljava/lang/reflect/Member;Ljava/lang/reflect/Method;)V

    .line 433
    invoke-virtual {p1, p2, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 437
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0

    .line 440
    :cond_15
    invoke-virtual {p1, p2, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static native cloneExtras(J)J
.end method

.method public static compile(Ljava/lang/reflect/Member;)Z
    .registers 4

    .line 511
    invoke-interface {p0}, Ljava/lang/reflect/Member;->getModifiers()I

    move-result v0

    .line 512
    invoke-interface {p0}, Ljava/lang/reflect/Member;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v1

    .line 514
    instance-of v2, p0, Ljava/lang/reflect/Method;

    if-nez v2, :cond_28

    instance-of v2, p0, Ljava/lang/reflect/Constructor;

    if-eqz v2, :cond_11

    goto :goto_28

    .line 515
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Only methods and constructors can be compiled: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 517
    :cond_28
    :goto_28
    invoke-static {v0}, Ljava/lang/reflect/Modifier;->isAbstract(I)Z

    move-result v2

    if-nez v2, :cond_49

    .line 520
    invoke-static {v0}, Ljava/lang/reflect/Modifier;->isNative(I)Z

    move-result v0

    if-nez v0, :cond_47

    invoke-static {v1}, Ljava/lang/reflect/Proxy;->isProxyClass(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_3b

    goto :goto_47

    .line 525
    :cond_3b
    invoke-static {}, Ltop/canyie/pine/Pine;->ensureInitialized()V

    .line 526
    invoke-static {}, Ltop/canyie/pine/Pine;->currentArtThread0()J

    move-result-wide v0

    invoke-static {v0, v1, p0}, Ltop/canyie/pine/Pine;->compile0(JLjava/lang/reflect/Member;)Z

    move-result p0

    return p0

    :cond_47
    :goto_47
    const/4 p0, 0x0

    return p0

    .line 518
    :cond_49
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot compile abstract methods: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static native compile0(JLjava/lang/reflect/Member;)Z
.end method

.method public static native currentArtThread0()J
.end method

.method public static decompile(Ljava/lang/reflect/Member;Z)Z
    .registers 5

    .line 538
    invoke-interface {p0}, Ljava/lang/reflect/Member;->getModifiers()I

    move-result v0

    .line 539
    invoke-interface {p0}, Ljava/lang/reflect/Member;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v1

    .line 541
    instance-of v2, p0, Ljava/lang/reflect/Method;

    if-nez v2, :cond_28

    instance-of v2, p0, Ljava/lang/reflect/Constructor;

    if-eqz v2, :cond_11

    goto :goto_28

    .line 542
    :cond_11
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Only methods and constructors can be decompiled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 544
    :cond_28
    :goto_28
    invoke-static {v0}, Ljava/lang/reflect/Modifier;->isAbstract(I)Z

    move-result v0

    if-nez v0, :cond_3e

    .line 547
    invoke-static {v1}, Ljava/lang/reflect/Proxy;->isProxyClass(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_36

    const/4 p0, 0x0

    return p0

    .line 551
    :cond_36
    invoke-static {}, Ltop/canyie/pine/Pine;->ensureInitialized()V

    .line 552
    invoke-static {p0, p1}, Ltop/canyie/pine/Pine;->decompile0(Ljava/lang/reflect/Member;Z)Z

    move-result p0

    return p0

    .line 545
    :cond_3e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot decompile abstract methods: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static native decompile0(Ljava/lang/reflect/Member;Z)Z
.end method

.method public static disableHiddenApiPolicy(ZZ)V
    .registers 3

    .line 621
    sget-boolean v0, Ltop/canyie/pine/Pine;->initialized:Z

    if-eqz v0, :cond_8

    .line 622
    invoke-static {p0, p1}, Ltop/canyie/pine/Pine;->disableHiddenApiPolicy0(ZZ)V

    goto :goto_f

    .line 624
    :cond_8
    sput-boolean p0, Ltop/canyie/pine/PineConfig;->disableHiddenApiPolicy:Z

    .line 625
    sput-boolean p1, Ltop/canyie/pine/PineConfig;->disableHiddenApiPolicyForPlatformDomain:Z

    .line 626
    invoke-static {}, Ltop/canyie/pine/Pine;->ensureInitialized()V

    :goto_f
    return-void
.end method

.method private static native disableHiddenApiPolicy0(ZZ)V
.end method

.method public static disableJitInline()Z
    .registers 2

    .line 560
    sget v0, Ltop/canyie/pine/PineConfig;->sdkLevel:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_8

    const/4 v0, 0x0

    return v0

    .line 564
    :cond_8
    invoke-static {}, Ltop/canyie/pine/Pine;->ensureInitialized()V

    .line 565
    invoke-static {}, Ltop/canyie/pine/Pine;->disableJitInline0()Z

    move-result v0

    return v0
.end method

.method private static native disableJitInline0()Z
.end method

.method public static disableProfileSaver()Z
    .registers 2

    .line 587
    sget v0, Ltop/canyie/pine/PineConfig;->sdkLevel:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_8

    const/4 v0, 0x0

    return v0

    .line 588
    :cond_8
    invoke-static {}, Ltop/canyie/pine/Pine;->ensureInitialized()V

    .line 589
    invoke-static {}, Ltop/canyie/pine/Pine;->disableProfileSaver0()Z

    move-result v0

    return v0
.end method

.method private static native disableProfileSaver0()Z
.end method

.method private static native enableFastNative()V
.end method

.method public static ensureInitialized()V
    .registers 2

    .line 70
    sget-boolean v0, Ltop/canyie/pine/Pine;->initialized:Z

    if-eqz v0, :cond_5

    return-void

    .line 71
    :cond_5
    const-class v0, Ltop/canyie/pine/Pine;

    monitor-enter v0

    .line 72
    :try_start_8
    sget-boolean v1, Ltop/canyie/pine/Pine;->initialized:Z

    if-eqz v1, :cond_e

    monitor-exit v0

    return-void

    .line 73
    :cond_e
    invoke-static {}, Ltop/canyie/pine/Pine;->initialize()V

    const/4 v1, 0x1

    .line 74
    sput-boolean v1, Ltop/canyie/pine/Pine;->initialized:Z

    .line 75
    monitor-exit v0

    return-void

    :catchall_16
    move-exception v1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_8 .. :try_end_18} :catchall_16

    throw v1
.end method

.method public static getAddress(JLjava/lang/Object;)J
    .registers 3

    if-nez p2, :cond_5

    const-wide/16 p0, 0x0

    return-wide p0

    .line 423
    :cond_5
    invoke-static {p0, p1, p2}, Ltop/canyie/pine/Pine;->getAddress0(JLjava/lang/Object;)J

    move-result-wide p0

    return-wide p0
.end method

.method private static native getAddress0(JLjava/lang/Object;)J
.end method

.method public static native getArgsArm32(II[I[I[F)V
.end method

.method public static native getArgsArm64(JJ[Z[J[J[D)V
.end method

.method public static native getArgsX86(I[II)V
.end method

.method private static native getArtMethod(Ljava/lang/reflect/Member;)J
.end method

.method public static getHookHandler()Ltop/canyie/pine/Pine$HookHandler;
    .registers 1

    .line 202
    sget-object v0, Ltop/canyie/pine/Pine;->sHookHandler:Ltop/canyie/pine/Pine$HookHandler;

    return-object v0
.end method

.method public static getHookListener()Ltop/canyie/pine/Pine$HookListener;
    .registers 1

    .line 220
    sget-object v0, Ltop/canyie/pine/Pine;->sHookListener:Ltop/canyie/pine/Pine$HookListener;

    return-object v0
.end method

.method public static getHookRecord(J)Ltop/canyie/pine/Pine$HookRecord;
    .registers 5

    .line 409
    sget-object v0, Ltop/canyie/pine/Pine;->sHookRecords:Ljava/util/Map;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltop/canyie/pine/Pine$HookRecord;

    if-eqz v0, :cond_f

    return-object v0

    .line 411
    :cond_f
    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No HookRecord found for ArtMethod pointer 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0, p1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public static getObject(JJ)Ljava/lang/Object;
    .registers 7

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-nez v2, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 418
    :cond_8
    invoke-static {p0, p1, p2, p3}, Ltop/canyie/pine/Pine;->getObject0(JJ)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static native getObject0(JJ)Ljava/lang/Object;
.end method

.method public static handleCall(Ltop/canyie/pine/Pine$HookRecord;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const-string v0, "Unexpected exception occurred when calling "

    .line 634
    sget-boolean v1, Ltop/canyie/pine/PineConfig;->debug:Z

    const-string v2, "Pine"

    if-eqz v1, :cond_1e

    .line 637
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleCall for method "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ltop/canyie/pine/Pine$HookRecord;->target:Ljava/lang/reflect/Member;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 639
    :cond_1e
    sget-boolean v1, Ltop/canyie/pine/PineConfig;->disableHooks:Z

    if-nez v1, :cond_c9

    invoke-virtual {p0}, Ltop/canyie/pine/Pine$HookRecord;->emptyCallbacks()Z

    move-result v1

    if-eqz v1, :cond_2a

    goto/16 :goto_c9

    .line 647
    :cond_2a
    new-instance v1, Ltop/canyie/pine/Pine$CallFrame;

    invoke-direct {v1, p0, p1, p2}, Ltop/canyie/pine/Pine$CallFrame;-><init>(Ltop/canyie/pine/Pine$HookRecord;Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 648
    invoke-virtual {p0}, Ltop/canyie/pine/Pine$HookRecord;->getCallbacks()[Ltop/canyie/pine/callback/MethodHook;

    move-result-object v3

    const/4 p0, 0x0

    .line 653
    :cond_34
    aget-object p1, v3, p0

    .line 655
    :try_start_36
    invoke-virtual {p1, v1}, Ltop/canyie/pine/callback/MethodHook;->beforeCall(Ltop/canyie/pine/Pine$CallFrame;)V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_40

    .line 662
    iget-boolean p1, v1, Ltop/canyie/pine/Pine$CallFrame;->returnEarly:Z

    if-eqz p1, :cond_63

    add-int/lit8 p0, p0, 0x1

    goto :goto_68

    :catchall_40
    move-exception p2

    .line 657
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".beforeCall()"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 659
    invoke-virtual {v1}, Ltop/canyie/pine/Pine$CallFrame;->resetResult()V

    :cond_63
    add-int/lit8 p0, p0, 0x1

    .line 667
    array-length p1, v3

    if-lt p0, p1, :cond_34

    .line 670
    :goto_68
    iget-boolean p1, v1, Ltop/canyie/pine/Pine$CallFrame;->returnEarly:Z

    if-nez p1, :cond_7c

    .line 672
    :try_start_6c
    invoke-virtual {v1}, Ltop/canyie/pine/Pine$CallFrame;->invokeOriginalMethod()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p1}, Ltop/canyie/pine/Pine$CallFrame;->setResult(Ljava/lang/Object;)V
    :try_end_73
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_6c .. :try_end_73} :catch_74

    goto :goto_7c

    :catch_74
    move-exception p1

    .line 674
    invoke-virtual {p1}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object p1

    invoke-virtual {v1, p1}, Ltop/canyie/pine/Pine$CallFrame;->setThrowable(Ljava/lang/Throwable;)V

    :cond_7c
    :goto_7c
    add-int/lit8 p0, p0, -0x1

    .line 681
    :cond_7e
    aget-object p1, v3, p0

    .line 682
    invoke-virtual {v1}, Ltop/canyie/pine/Pine$CallFrame;->getResult()Ljava/lang/Object;

    move-result-object p2

    .line 683
    invoke-virtual {v1}, Ltop/canyie/pine/Pine$CallFrame;->getThrowable()Ljava/lang/Throwable;

    move-result-object v4

    .line 685
    :try_start_88
    invoke-virtual {p1, v1}, Ltop/canyie/pine/callback/MethodHook;->afterCall(Ltop/canyie/pine/Pine$CallFrame;)V
    :try_end_8b
    .catchall {:try_start_88 .. :try_end_8b} :catchall_8c

    goto :goto_b5

    :catchall_8c
    move-exception v5

    .line 687
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".afterCall()"

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    if-nez v4, :cond_b2

    .line 691
    invoke-virtual {v1, p2}, Ltop/canyie/pine/Pine$CallFrame;->setResult(Ljava/lang/Object;)V

    goto :goto_b5

    .line 693
    :cond_b2
    invoke-virtual {v1, v4}, Ltop/canyie/pine/Pine$CallFrame;->setThrowable(Ljava/lang/Throwable;)V

    :goto_b5
    add-int/lit8 p0, p0, -0x1

    if-gez p0, :cond_7e

    .line 698
    invoke-virtual {v1}, Ltop/canyie/pine/Pine$CallFrame;->hasThrowable()Z

    move-result p0

    if-nez p0, :cond_c4

    .line 701
    invoke-virtual {v1}, Ltop/canyie/pine/Pine$CallFrame;->getResult()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 699
    :cond_c4
    invoke-virtual {v1}, Ltop/canyie/pine/Pine$CallFrame;->getThrowable()Ljava/lang/Throwable;

    move-result-object p0

    throw p0

    .line 641
    :cond_c9
    :goto_c9
    :try_start_c9
    iget-object v0, p0, Ltop/canyie/pine/Pine$HookRecord;->target:Ljava/lang/reflect/Member;

    iget-object p0, p0, Ltop/canyie/pine/Pine$HookRecord;->backup:Ljava/lang/reflect/Method;

    invoke-static {v0, p0, p1, p2}, Ltop/canyie/pine/Pine;->callBackupMethod(Ljava/lang/reflect/Member;Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_d1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_c9 .. :try_end_d1} :catch_d2

    return-object p0

    :catch_d2
    move-exception p0

    .line 643
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object p0

    throw p0
.end method

.method public static hook(Ljava/lang/reflect/Member;Ltop/canyie/pine/callback/MethodHook;)Ltop/canyie/pine/callback/MethodHook$Unhook;
    .registers 3

    const/4 v0, 0x1

    .line 243
    invoke-static {p0, p1, v0}, Ltop/canyie/pine/Pine;->hook(Ljava/lang/reflect/Member;Ltop/canyie/pine/callback/MethodHook;Z)Ltop/canyie/pine/callback/MethodHook$Unhook;

    move-result-object p0

    return-object p0
.end method

.method public static hook(Ljava/lang/reflect/Member;Ltop/canyie/pine/callback/MethodHook;Z)Ltop/canyie/pine/callback/MethodHook$Unhook;
    .registers 12

    .line 257
    sget-boolean v0, Ltop/canyie/pine/PineConfig;->debug:Z

    if-eqz v0, :cond_22

    const-string v0, "Pine"

    .line 258
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Hooking method "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " with callback "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_22
    if-eqz p0, :cond_de

    if-eqz p1, :cond_d6

    .line 263
    invoke-interface {p0}, Ljava/lang/reflect/Member;->getModifiers()I

    move-result v5

    .line 264
    instance-of v0, p0, Ljava/lang/reflect/Method;

    const/4 v1, 0x1

    if-eqz v0, :cond_53

    .line 265
    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isAbstract(I)Z

    move-result v0

    if-nez v0, :cond_3c

    .line 267
    move-object v0, p0

    check-cast v0, Ljava/lang/reflect/Method;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    goto :goto_63

    .line 266
    :cond_3c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Cannot hook abstract methods: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 268
    :cond_53
    instance-of v0, p0, Ljava/lang/reflect/Constructor;

    if-eqz v0, :cond_bf

    .line 269
    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v0

    if-nez v0, :cond_a8

    .line 271
    move-object v0, p0

    check-cast v0, Ljava/lang/reflect/Constructor;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 276
    :goto_63
    invoke-static {}, Ltop/canyie/pine/Pine;->ensureInitialized()V

    .line 278
    sget-object v0, Ltop/canyie/pine/Pine;->sHookListener:Ltop/canyie/pine/Pine$HookListener;

    if-eqz v0, :cond_6d

    .line 281
    invoke-interface {v0, p0, p1}, Ltop/canyie/pine/Pine$HookListener;->beforeHook(Ljava/lang/reflect/Member;Ltop/canyie/pine/callback/MethodHook;)V

    .line 283
    :cond_6d
    invoke-static {p0}, Ltop/canyie/pine/Pine;->getArtMethod(Ljava/lang/reflect/Member;)J

    move-result-wide v2

    const/4 v4, 0x0

    .line 287
    sget-object v6, Ltop/canyie/pine/Pine;->sHookLock:Ljava/lang/Object;

    monitor-enter v6

    .line 288
    :try_start_75
    sget-object v7, Ltop/canyie/pine/Pine;->sHookRecords:Ljava/util/Map;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ltop/canyie/pine/Pine$HookRecord;

    if-nez v7, :cond_93

    .line 291
    new-instance v4, Ltop/canyie/pine/Pine$HookRecord;

    invoke-direct {v4, p0, v2, v3}, Ltop/canyie/pine/Pine$HookRecord;-><init>(Ljava/lang/reflect/Member;J)V

    .line 292
    sget-object v7, Ltop/canyie/pine/Pine;->sHookRecords:Ljava/util/Map;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v7, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v3, v4

    goto :goto_95

    :cond_93
    move-object v3, v7

    const/4 v1, 0x0

    .line 294
    :goto_95
    monitor-exit v6
    :try_end_96
    .catchall {:try_start_75 .. :try_end_96} :catchall_a5

    .line 296
    sget-object v2, Ltop/canyie/pine/Pine;->sHookHandler:Ltop/canyie/pine/Pine$HookHandler;

    move-object v4, p1

    move v6, v1

    move v7, p2

    invoke-interface/range {v2 .. v7}, Ltop/canyie/pine/Pine$HookHandler;->handleHook(Ltop/canyie/pine/Pine$HookRecord;Ltop/canyie/pine/callback/MethodHook;IZZ)Ltop/canyie/pine/callback/MethodHook$Unhook;

    move-result-object p1

    if-eqz v0, :cond_a4

    .line 300
    invoke-interface {v0, p0, p1}, Ltop/canyie/pine/Pine$HookListener;->afterHook(Ljava/lang/reflect/Member;Ltop/canyie/pine/callback/MethodHook$Unhook;)V

    :cond_a4
    return-object p1

    :catchall_a5
    move-exception p0

    .line 294
    :try_start_a6
    monitor-exit v6
    :try_end_a7
    .catchall {:try_start_a6 .. :try_end_a7} :catchall_a5

    throw p0

    .line 270
    :cond_a8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Cannot hook class initializer: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 273
    :cond_bf
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Only methods and constructors can be hooked: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 261
    :cond_d6
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "callback == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 260
    :cond_de
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "method == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static native hook0(JLjava/lang/Class;Ljava/lang/reflect/Member;Ljava/lang/reflect/Method;ZZZ)Ljava/lang/reflect/Method;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/reflect/Member;",
            "Ljava/lang/reflect/Method;",
            "ZZZ)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation
.end method

.method static hookNewMethod(Ltop/canyie/pine/Pine$HookRecord;IZ)V
    .registers 13

    .line 306
    iget-object v8, p0, Ltop/canyie/pine/Pine$HookRecord;->target:Ljava/lang/reflect/Member;

    .line 308
    sget v0, Ltop/canyie/pine/Pine;->hookMode:I

    const/4 v1, 0x0

    const/4 v9, 0x1

    if-nez v0, :cond_12

    .line 314
    sget v0, Ltop/canyie/pine/PineConfig;->sdkLevel:I

    const/16 v2, 0x1a

    if-ge v0, v2, :cond_10

    :goto_e
    const/4 v0, 0x1

    goto :goto_17

    :cond_10
    const/4 v0, 0x0

    goto :goto_17

    .line 316
    :cond_12
    sget v0, Ltop/canyie/pine/Pine;->hookMode:I

    if-ne v0, v9, :cond_10

    goto :goto_e

    .line 319
    :goto_17
    invoke-static {}, Ltop/canyie/pine/Pine;->currentArtThread0()J

    move-result-wide v2

    .line 320
    invoke-static {p1}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v4

    iput-boolean v4, p0, Ltop/canyie/pine/Pine$HookRecord;->isStatic:Z

    if-eqz v4, :cond_34

    if-eqz p2, :cond_34

    .line 321
    move-object p2, v8

    check-cast p2, Ljava/lang/reflect/Method;

    invoke-static {p2}, Ltop/canyie/pine/Pine;->resolve(Ljava/lang/reflect/Method;)V

    .line 322
    sget p2, Ltop/canyie/pine/PineConfig;->sdkLevel:I

    const/16 v4, 0x1d

    if-lt p2, v4, :cond_34

    .line 329
    invoke-static {v2, v3}, Ltop/canyie/pine/Pine;->makeClassesVisiblyInitialized(J)V

    .line 333
    :cond_34
    invoke-interface {v8}, Ljava/lang/reflect/Member;->getDeclaringClass()Ljava/lang/Class;

    move-result-object p2

    .line 335
    invoke-static {p1}, Ljava/lang/reflect/Modifier;->isNative(I)Z

    move-result v6

    .line 336
    invoke-static {p2}, Ljava/lang/reflect/Proxy;->isProxyClass(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v0, :cond_59

    if-nez v6, :cond_57

    if-nez v7, :cond_57

    .line 342
    invoke-static {v2, v3, v8}, Ltop/canyie/pine/Pine;->compile0(JLjava/lang/reflect/Member;)Z

    move-result p1

    if-nez p1, :cond_54

    const-string p1, "Pine"

    const-string v0, "Cannot compile the target method, force replacement mode."

    .line 344
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_55

    :cond_54
    move v1, v0

    :goto_55
    move v5, v1

    goto :goto_5a

    :cond_57
    const/4 v5, 0x0

    goto :goto_5a

    :cond_59
    move v5, v0

    .line 353
    :goto_5a
    instance-of p1, v8, Ljava/lang/reflect/Method;

    if-eqz p1, :cond_8a

    .line 354
    move-object p1, v8

    check-cast p1, Ljava/lang/reflect/Method;

    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Ltop/canyie/pine/Pine$HookRecord;->paramTypes:[Ljava/lang/Class;

    .line 355
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object p1

    .line 356
    invoke-virtual {p1}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_87

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "Bridge"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_95

    :cond_87
    const-string p1, "objectBridge"

    goto :goto_95

    .line 358
    :cond_8a
    move-object p1, v8

    check-cast p1, Ljava/lang/reflect/Constructor;

    invoke-virtual {p1}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object p1

    iput-object p1, p0, Ltop/canyie/pine/Pine$HookRecord;->paramTypes:[Ljava/lang/Class;

    const-string p1, "voidBridge"

    .line 363
    :goto_95
    iget-object v0, p0, Ltop/canyie/pine/Pine$HookRecord;->paramTypes:[Ljava/lang/Class;

    array-length v0, v0

    iput v0, p0, Ltop/canyie/pine/Pine$HookRecord;->paramNumber:I

    .line 365
    sget-object v0, Ltop/canyie/pine/Pine;->sBridgeMethods:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Ljava/lang/reflect/Method;

    if-eqz v4, :cond_cb

    move-wide v0, v2

    move-object v2, p2

    move-object v3, v8

    .line 369
    invoke-static/range {v0 .. v7}, Ltop/canyie/pine/Pine;->hook0(JLjava/lang/Class;Ljava/lang/reflect/Member;Ljava/lang/reflect/Method;ZZZ)Ljava/lang/reflect/Method;

    move-result-object p1

    if-eqz p1, :cond_b4

    .line 374
    invoke-virtual {p1, v9}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 375
    iput-object p1, p0, Ltop/canyie/pine/Pine$HookRecord;->backup:Ljava/lang/reflect/Method;

    return-void

    .line 372
    :cond_b4
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Failed to hook method "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 367
    :cond_cb
    new-instance p0, Ljava/lang/AssertionError;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Cannot find bridge method for "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method private static native init0(IZZZZZ)V
.end method

.method private static initBridgeMethods()V
    .registers 16

    .line 137
    :try_start_0
    sget v0, Ltop/canyie/pine/Pine;->arch:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v0, v3, :cond_2d

    const-string v0, "top.canyie.pine.entry.Arm64Entry"

    const/4 v5, 0x7

    new-array v5, v5, [Ljava/lang/Class;

    .line 139
    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v2

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v4

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v3

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v3, v5, v1

    const/4 v1, 0x4

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v3, v5, v1

    const/4 v1, 0x5

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v3, v5, v1

    const/4 v1, 0x6

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v3, v5, v1

    goto :goto_56

    .line 141
    :cond_2d
    sget v0, Ltop/canyie/pine/Pine;->arch:I

    if-ne v0, v4, :cond_42

    const-string v0, "top.canyie.pine.entry.Arm32Entry"

    new-array v5, v1, [Ljava/lang/Class;

    .line 143
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v5, v2

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v5, v4

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v5, v3

    goto :goto_56

    .line 144
    :cond_42
    sget v0, Ltop/canyie/pine/Pine;->arch:I

    if-ne v0, v1, :cond_8e

    const-string v0, "top.canyie.pine.entry.X86Entry"

    new-array v5, v1, [Ljava/lang/Class;

    .line 146
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v5, v2

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v5, v4

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v5, v3

    .line 150
    :goto_56
    const-class v1, Ltop/canyie/pine/Pine;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-static {v0, v4, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const/16 v1, 0xa

    const-string v6, "voidBridge"

    const-string v7, "intBridge"

    const-string v8, "longBridge"

    const-string v9, "doubleBridge"

    const-string v10, "floatBridge"

    const-string v11, "booleanBridge"

    const-string v12, "byteBridge"

    const-string v13, "charBridge"

    const-string v14, "shortBridge"

    const-string v15, "objectBridge"

    .line 152
    filled-new-array/range {v6 .. v15}, [Ljava/lang/String;

    move-result-object v3

    :goto_7a
    if-ge v2, v1, :cond_8d

    .line 155
    aget-object v6, v3, v2

    .line 156
    invoke-virtual {v0, v6, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 157
    invoke-virtual {v7, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 158
    sget-object v8, Ltop/canyie/pine/Pine;->sBridgeMethods:Ljava/util/Map;

    invoke-interface {v8, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_7a

    :cond_8d
    return-void

    .line 147
    :cond_8e
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected arch "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Ltop/canyie/pine/Pine;->arch:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a7} :catch_a7

    :catch_a7
    move-exception v0

    .line 161
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Failed to init bridge methods"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static initialize()V
    .registers 9

    .line 99
    sget v0, Ltop/canyie/pine/PineConfig;->sdkLevel:I

    const/16 v1, 0x13

    if-lt v0, v1, :cond_73

    const/16 v1, 0x1e

    const/16 v2, 0x20

    if-le v0, v1, :cond_2e

    const-string v1, "Pine"

    const-string v3, "Android version too high, not tested now..."

    .line 103
    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    if-lt v0, v2, :cond_20

    const-string v1, "Tiramisu"

    .line 104
    invoke-static {v1}, Ltop/canyie/pine/Pine;->isAtLeastPreReleaseCodename(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_20

    const/16 v0, 0x21

    goto :goto_2e

    :cond_20
    const/16 v1, 0x1f

    if-ne v0, v1, :cond_2e

    const-string v1, "Sv2"

    .line 107
    invoke-static {v1}, Ltop/canyie/pine/Pine;->isAtLeastPreReleaseCodename(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2e

    const/16 v0, 0x20

    :cond_2e
    :goto_2e
    const-string v1, "java.vm.version"

    .line 113
    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6b

    const-string v2, "2"

    .line 114
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6b

    .line 118
    :try_start_3e
    sget-object v1, Ltop/canyie/pine/PineConfig;->libLoader:Ltop/canyie/pine/Pine$LibLoader;

    if-eqz v1, :cond_45

    .line 119
    invoke-interface {v1}, Ltop/canyie/pine/Pine$LibLoader;->loadLib()V

    .line 121
    :cond_45
    sget-boolean v4, Ltop/canyie/pine/PineConfig;->debug:Z

    sget-boolean v5, Ltop/canyie/pine/PineConfig;->debuggable:Z

    sget-boolean v6, Ltop/canyie/pine/PineConfig;->antiChecks:Z

    sget-boolean v7, Ltop/canyie/pine/PineConfig;->disableHiddenApiPolicy:Z

    sget-boolean v8, Ltop/canyie/pine/PineConfig;->disableHiddenApiPolicyForPlatformDomain:Z

    move v3, v0

    invoke-static/range {v3 .. v8}, Ltop/canyie/pine/Pine;->init0(IZZZZZ)V

    .line 123
    invoke-static {}, Ltop/canyie/pine/Pine;->initBridgeMethods()V

    .line 125
    sget-boolean v1, Ltop/canyie/pine/PineConfig;->useFastNative:Z

    if-eqz v1, :cond_61

    const/16 v1, 0x15

    if-lt v0, v1, :cond_61

    .line 126
    invoke-static {}, Ltop/canyie/pine/Pine;->enableFastNative()V
    :try_end_61
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_61} :catch_62

    :cond_61
    return-void

    :catch_62
    move-exception v0

    .line 128
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Pine init error"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 115
    :cond_6b
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Only supports ART runtime"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 101
    :cond_73
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unsupported android sdk level "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static varargs invokeOriginalMethod(Ljava/lang/reflect/Member;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    if-eqz p0, :cond_69

    .line 461
    instance-of v0, p0, Ljava/lang/reflect/Method;

    const/4 v1, 0x1

    if-eqz v0, :cond_e

    .line 462
    move-object v0, p0

    check-cast v0, Ljava/lang/reflect/Method;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    goto :goto_18

    .line 463
    :cond_e
    instance-of v0, p0, Ljava/lang/reflect/Constructor;

    if-eqz v0, :cond_61

    .line 464
    move-object v0, p0

    check-cast v0, Ljava/lang/reflect/Constructor;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 469
    :goto_18
    sget-object v0, Ltop/canyie/pine/Pine;->sHookRecords:Ljava/util/Map;

    invoke-static {p0}, Ltop/canyie/pine/Pine;->getArtMethod(Ljava/lang/reflect/Member;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltop/canyie/pine/Pine$HookRecord;

    if-nez v0, :cond_4f

    .line 472
    instance-of v0, p0, Ljava/lang/reflect/Constructor;

    if-eqz v0, :cond_48

    if-nez p1, :cond_40

    .line 477
    :try_start_30
    check-cast p0, Ljava/lang/reflect/Constructor;

    invoke-virtual {p0, p2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_35
    .catch Ljava/lang/InstantiationException; {:try_start_30 .. :try_end_35} :catch_37

    const/4 p0, 0x0

    return-object p0

    :catch_37
    move-exception p0

    .line 480
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "invalid Constructor"

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 474
    :cond_40
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Cannot invoke a not hooked Constructor with a non-null receiver"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 483
    :cond_48
    check-cast p0, Ljava/lang/reflect/Method;

    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 487
    :cond_4f
    iget-object v1, v0, Ltop/canyie/pine/Pine$HookRecord;->backup:Ljava/lang/reflect/Method;

    if-nez v1, :cond_58

    .line 492
    check-cast p0, Ljava/lang/reflect/Method;

    invoke-static {p0}, Ltop/canyie/pine/Pine;->resolve(Ljava/lang/reflect/Method;)V

    .line 498
    :cond_58
    iget-object p0, v0, Ltop/canyie/pine/Pine$HookRecord;->target:Ljava/lang/reflect/Member;

    iget-object v0, v0, Ltop/canyie/pine/Pine$HookRecord;->backup:Ljava/lang/reflect/Method;

    invoke-static {p0, v0, p1, p2}, Ltop/canyie/pine/Pine;->callBackupMethod(Ljava/lang/reflect/Member;Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 466
    :cond_61
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "method must be of type Method or Constructor"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 460
    :cond_69
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "method == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static is64Bit()Z
    .registers 2

    .line 229
    invoke-static {}, Ltop/canyie/pine/Pine;->ensureInitialized()V

    .line 230
    sget v0, Ltop/canyie/pine/Pine;->arch:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private static isAtLeastPreReleaseCodename(Ljava/lang/String;)Z
    .registers 4

    .line 88
    sget-object v0, Landroid/os/Build$VERSION;->CODENAME:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "REL"

    .line 91
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_12

    return v2

    .line 95
    :cond_12
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_1f

    const/4 v2, 0x1

    :cond_1f
    return v2
.end method

.method public static isHooked(Ljava/lang/reflect/Member;)Z
    .registers 4

    .line 403
    instance-of v0, p0, Ljava/lang/reflect/Method;

    if-nez v0, :cond_20

    instance-of v0, p0, Ljava/lang/reflect/Constructor;

    if-eqz v0, :cond_9

    goto :goto_20

    .line 404
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Only methods and constructors can be hooked: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 405
    :cond_20
    :goto_20
    sget-object v0, Ltop/canyie/pine/Pine;->sHookRecords:Ljava/util/Map;

    invoke-static {p0}, Ltop/canyie/pine/Pine;->getArtMethod(Ljava/lang/reflect/Member;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isInitialized()Z
    .registers 1

    .line 83
    sget-boolean v0, Ltop/canyie/pine/Pine;->initialized:Z

    return v0
.end method

.method public static log(Ljava/lang/String;)V
    .registers 2

    .line 709
    sget-boolean v0, Ltop/canyie/pine/PineConfig;->debug:Z

    if-eqz v0, :cond_9

    const-string v0, "Pine"

    .line 710
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method public static varargs log(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    .line 721
    sget-boolean v0, Ltop/canyie/pine/PineConfig;->debug:Z

    if-eqz v0, :cond_d

    .line 722
    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "Pine"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    return-void
.end method

.method private static native makeClassesVisiblyInitialized(J)V
.end method

.method private static resolve(Ljava/lang/reflect/Method;)V
    .registers 3

    .line 380
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    array-length v0, v0

    const/4 v1, 0x0

    if-lez v0, :cond_a

    move-object v0, v1

    goto :goto_d

    :cond_a
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 386
    :goto_d
    :try_start_d
    invoke-virtual {p0, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_10
    .catch Ljava/lang/IllegalArgumentException; {:try_start_d .. :try_end_10} :catch_21
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_10} :catch_18

    .line 393
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "No IllegalArgumentException thrown when resolve static method."

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_18
    move-exception p0

    .line 391
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Unknown exception thrown when resolve static method."

    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_21
    return-void
.end method

.method public static setDebuggable(Z)V
    .registers 3

    .line 599
    sget-boolean v0, Ltop/canyie/pine/Pine;->initialized:Z

    if-nez v0, :cond_1a

    .line 600
    const-class v0, Ltop/canyie/pine/Pine;

    monitor-enter v0

    .line 601
    :try_start_7
    sget-boolean v1, Ltop/canyie/pine/Pine;->initialized:Z

    if-nez v1, :cond_15

    .line 602
    sput-boolean p0, Ltop/canyie/pine/PineConfig;->debuggable:Z

    .line 603
    invoke-static {}, Ltop/canyie/pine/Pine;->initialize()V

    const/4 p0, 0x1

    .line 604
    sput-boolean p0, Ltop/canyie/pine/Pine;->initialized:Z

    .line 605
    monitor-exit v0

    return-void

    .line 607
    :cond_15
    monitor-exit v0

    goto :goto_1a

    :catchall_17
    move-exception p0

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_7 .. :try_end_19} :catchall_17

    throw p0

    .line 609
    :cond_1a
    :goto_1a
    sput-boolean p0, Ltop/canyie/pine/PineConfig;->debuggable:Z

    .line 610
    invoke-static {p0}, Ltop/canyie/pine/Pine;->setDebuggable0(Z)V

    return-void
.end method

.method private static native setDebuggable0(Z)V
.end method

.method public static setHookHandler(Ltop/canyie/pine/Pine$HookHandler;)V
    .registers 2

    if-eqz p0, :cond_5

    .line 191
    sput-object p0, Ltop/canyie/pine/Pine;->sHookHandler:Ltop/canyie/pine/Pine$HookHandler;

    return-void

    .line 190
    :cond_5
    new-instance p0, Ljava/lang/NullPointerException;

    const-string v0, "h == null"

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static setHookListener(Ltop/canyie/pine/Pine$HookListener;)V
    .registers 1

    .line 211
    sput-object p0, Ltop/canyie/pine/Pine;->sHookListener:Ltop/canyie/pine/Pine$HookListener;

    return-void
.end method

.method public static setHookMode(I)V
    .registers 4

    if-ltz p0, :cond_8

    const/4 v0, 0x2

    if-gt p0, v0, :cond_8

    .line 177
    sput p0, Ltop/canyie/pine/Pine;->hookMode:I

    return-void

    .line 176
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegal hookMode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static setJitCompilationAllowed(Z)V
    .registers 3

    .line 573
    sget v0, Ltop/canyie/pine/PineConfig;->sdkLevel:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_7

    return-void

    .line 577
    :cond_7
    invoke-static {}, Ltop/canyie/pine/Pine;->ensureInitialized()V

    .line 578
    invoke-static {p0}, Ltop/canyie/pine/Pine;->setJitCompilationAllowed0(Z)V

    return-void
.end method

.method private static native setJitCompilationAllowed0(Z)V
.end method

.method private static native updateDeclaringClass(Ljava/lang/reflect/Member;Ljava/lang/reflect/Method;)V
.end method

###### Class top.canyie.pine.Pine.AnonymousClass1 (top.canyie.pine.Pine$1)
.class final Ltop/canyie/pine/Pine$1;
.super Ljava/lang/Object;
.source "Pine.java"

# interfaces
.implements Ltop/canyie/pine/Pine$HookHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/canyie/pine/Pine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleHook(Ltop/canyie/pine/Pine$HookRecord;Ltop/canyie/pine/callback/MethodHook;IZZ)Ltop/canyie/pine/callback/MethodHook$Unhook;
    .registers 6

    if-eqz p4, :cond_5

    .line 44
    invoke-static {p1, p3, p5}, Ltop/canyie/pine/Pine;->hookNewMethod(Ltop/canyie/pine/Pine$HookRecord;IZ)V

    :cond_5
    if-nez p2, :cond_9

    const/4 p1, 0x0

    return-object p1

    .line 51
    :cond_9
    invoke-virtual {p1, p2}, Ltop/canyie/pine/Pine$HookRecord;->addCallback(Ltop/canyie/pine/callback/MethodHook;)V

    .line 52
    new-instance p3, Ltop/canyie/pine/callback/MethodHook$Unhook;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p3, p2, p1}, Ltop/canyie/pine/callback/MethodHook$Unhook;-><init>(Ltop/canyie/pine/callback/MethodHook;Ltop/canyie/pine/Pine$HookRecord;)V

    return-object p3
.end method

.method public handleUnhook(Ltop/canyie/pine/Pine$HookRecord;Ltop/canyie/pine/callback/MethodHook;)V
    .registers 3

    .line 56
    invoke-virtual {p1, p2}, Ltop/canyie/pine/Pine$HookRecord;->removeCallback(Ltop/canyie/pine/callback/MethodHook;)V

    return-void
.end method

###### Class top.canyie.pine.Pine.CallFrame (top.canyie.pine.Pine$CallFrame)
.class public Ltop/canyie/pine/Pine$CallFrame;
.super Ljava/lang/Object;
.source "Pine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/canyie/pine/Pine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CallFrame"
.end annotation


# instance fields
.field public args:[Ljava/lang/Object;

.field private hookRecord:Ltop/canyie/pine/Pine$HookRecord;

.field public final method:Ljava/lang/reflect/Member;

.field private result:Ljava/lang/Object;

.field returnEarly:Z

.field public thisObject:Ljava/lang/Object;

.field private throwable:Ljava/lang/Throwable;


# direct methods
.method public constructor <init>(Ltop/canyie/pine/Pine$HookRecord;Ljava/lang/Object;[Ljava/lang/Object;)V
    .registers 4

    .line 893
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 894
    iput-object p1, p0, Ltop/canyie/pine/Pine$CallFrame;->hookRecord:Ltop/canyie/pine/Pine$HookRecord;

    .line 895
    iget-object p1, p1, Ltop/canyie/pine/Pine$HookRecord;->target:Ljava/lang/reflect/Member;

    iput-object p1, p0, Ltop/canyie/pine/Pine$CallFrame;->method:Ljava/lang/reflect/Member;

    .line 896
    iput-object p2, p0, Ltop/canyie/pine/Pine$CallFrame;->thisObject:Ljava/lang/Object;

    .line 897
    iput-object p3, p0, Ltop/canyie/pine/Pine$CallFrame;->args:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getResult()Ljava/lang/Object;
    .registers 2

    .line 905
    iget-object v0, p0, Ltop/canyie/pine/Pine$CallFrame;->result:Ljava/lang/Object;

    return-object v0
.end method

.method public getResultOrThrowable()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 965
    iget-object v0, p0, Ltop/canyie/pine/Pine$CallFrame;->throwable:Ljava/lang/Throwable;

    if-nez v0, :cond_7

    .line 967
    iget-object v0, p0, Ltop/canyie/pine/Pine$CallFrame;->result:Ljava/lang/Object;

    return-object v0

    .line 966
    :cond_7
    throw v0
.end method

.method public getThrowable()Ljava/lang/Throwable;
    .registers 2

    .line 936
    iget-object v0, p0, Ltop/canyie/pine/Pine$CallFrame;->throwable:Ljava/lang/Throwable;

    return-object v0
.end method

.method public hasThrowable()Z
    .registers 2

    .line 944
    iget-object v0, p0, Ltop/canyie/pine/Pine$CallFrame;->throwable:Ljava/lang/Throwable;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public invokeOriginalMethod()Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 988
    iget-object v0, p0, Ltop/canyie/pine/Pine$CallFrame;->hookRecord:Ltop/canyie/pine/Pine$HookRecord;

    iget-object v0, v0, Ltop/canyie/pine/Pine$HookRecord;->target:Ljava/lang/reflect/Member;

    iget-object v1, p0, Ltop/canyie/pine/Pine$CallFrame;->hookRecord:Ltop/canyie/pine/Pine$HookRecord;

    iget-object v1, v1, Ltop/canyie/pine/Pine$HookRecord;->backup:Ljava/lang/reflect/Method;

    iget-object v2, p0, Ltop/canyie/pine/Pine$CallFrame;->thisObject:Ljava/lang/Object;

    iget-object v3, p0, Ltop/canyie/pine/Pine$CallFrame;->args:[Ljava/lang/Object;

    invoke-static {v0, v1, v2, v3}, Ltop/canyie/pine/Pine;->callBackupMethod(Ljava/lang/reflect/Member;Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public varargs invokeOriginalMethod(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 1002
    iget-object v0, p0, Ltop/canyie/pine/Pine$CallFrame;->hookRecord:Ltop/canyie/pine/Pine$HookRecord;

    iget-object v0, v0, Ltop/canyie/pine/Pine$HookRecord;->target:Ljava/lang/reflect/Member;

    iget-object v1, p0, Ltop/canyie/pine/Pine$CallFrame;->hookRecord:Ltop/canyie/pine/Pine$HookRecord;

    iget-object v1, v1, Ltop/canyie/pine/Pine$HookRecord;->backup:Ljava/lang/reflect/Method;

    invoke-static {v0, v1, p1, p2}, Ltop/canyie/pine/Pine;->callBackupMethod(Ljava/lang/reflect/Member;Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public resetResult()V
    .registers 2

    const/4 v0, 0x0

    .line 974
    iput-object v0, p0, Ltop/canyie/pine/Pine$CallFrame;->result:Ljava/lang/Object;

    .line 975
    iput-object v0, p0, Ltop/canyie/pine/Pine$CallFrame;->throwable:Ljava/lang/Throwable;

    const/4 v0, 0x0

    .line 976
    iput-boolean v0, p0, Ltop/canyie/pine/Pine$CallFrame;->returnEarly:Z

    return-void
.end method

.method public setResult(Ljava/lang/Object;)V
    .registers 2

    .line 915
    iput-object p1, p0, Ltop/canyie/pine/Pine$CallFrame;->result:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 916
    iput-object p1, p0, Ltop/canyie/pine/Pine$CallFrame;->throwable:Ljava/lang/Throwable;

    const/4 p1, 0x1

    .line 917
    iput-boolean p1, p0, Ltop/canyie/pine/Pine$CallFrame;->returnEarly:Z

    return-void
.end method

.method public setResultIfNoException(Ljava/lang/Object;)V
    .registers 3

    .line 925
    iget-object v0, p0, Ltop/canyie/pine/Pine$CallFrame;->throwable:Ljava/lang/Throwable;

    if-nez v0, :cond_9

    .line 926
    iput-object p1, p0, Ltop/canyie/pine/Pine$CallFrame;->result:Ljava/lang/Object;

    const/4 p1, 0x1

    .line 927
    iput-boolean p1, p0, Ltop/canyie/pine/Pine$CallFrame;->returnEarly:Z

    :cond_9
    return-void
.end method

.method public setThrowable(Ljava/lang/Throwable;)V
    .registers 2

    .line 954
    iput-object p1, p0, Ltop/canyie/pine/Pine$CallFrame;->throwable:Ljava/lang/Throwable;

    const/4 p1, 0x0

    .line 955
    iput-object p1, p0, Ltop/canyie/pine/Pine$CallFrame;->result:Ljava/lang/Object;

    const/4 p1, 0x1

    .line 956
    iput-boolean p1, p0, Ltop/canyie/pine/Pine$CallFrame;->returnEarly:Z

    return-void
.end method

###### Class top.canyie.pine.Pine.HookHandler (top.canyie.pine.Pine$HookHandler)
.class public interface abstract Ltop/canyie/pine/Pine$HookHandler;
.super Ljava/lang/Object;
.source "Pine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/canyie/pine/Pine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "HookHandler"
.end annotation


# virtual methods
.method public abstract handleHook(Ltop/canyie/pine/Pine$HookRecord;Ltop/canyie/pine/callback/MethodHook;IZZ)Ltop/canyie/pine/callback/MethodHook$Unhook;
.end method

.method public abstract handleUnhook(Ltop/canyie/pine/Pine$HookRecord;Ltop/canyie/pine/callback/MethodHook;)V
.end method

###### Class top.canyie.pine.Pine.HookListener (top.canyie.pine.Pine$HookListener)
.class public interface abstract Ltop/canyie/pine/Pine$HookListener;
.super Ljava/lang/Object;
.source "Pine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/canyie/pine/Pine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "HookListener"
.end annotation


# virtual methods
.method public abstract afterHook(Ljava/lang/reflect/Member;Ltop/canyie/pine/callback/MethodHook$Unhook;)V
.end method

.method public abstract beforeHook(Ljava/lang/reflect/Member;Ltop/canyie/pine/callback/MethodHook;)V
.end method

###### Class top.canyie.pine.Pine.HookMode (top.canyie.pine.Pine$HookMode)
.class public interface abstract Ltop/canyie/pine/Pine$HookMode;
.super Ljava/lang/Object;
.source "Pine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/canyie/pine/Pine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "HookMode"
.end annotation


# static fields
.field public static final AUTO:I = 0x0

.field public static final INLINE:I = 0x1

.field public static final REPLACEMENT:I = 0x2

###### Class top.canyie.pine.Pine.HookRecord (top.canyie.pine.Pine$HookRecord)
.class public final Ltop/canyie/pine/Pine$HookRecord;
.super Ljava/lang/Object;
.source "Pine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/canyie/pine/Pine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "HookRecord"
.end annotation


# instance fields
.field public final artMethod:J

.field public backup:Ljava/lang/reflect/Method;

.field private callbacks:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ltop/canyie/pine/callback/MethodHook;",
            ">;"
        }
    .end annotation
.end field

.field public isStatic:Z

.field public paramNumber:I

.field public paramTypes:[Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field public final target:Ljava/lang/reflect/Member;


# direct methods
.method public constructor <init>(Ljava/lang/reflect/Member;J)V
    .registers 5

    .line 842
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 840
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ltop/canyie/pine/Pine$HookRecord;->callbacks:Ljava/util/Set;

    .line 843
    iput-object p1, p0, Ltop/canyie/pine/Pine$HookRecord;->target:Ljava/lang/reflect/Member;

    .line 844
    iput-wide p2, p0, Ltop/canyie/pine/Pine$HookRecord;->artMethod:J

    return-void
.end method


# virtual methods
.method public declared-synchronized addCallback(Ltop/canyie/pine/callback/MethodHook;)V
    .registers 3

    monitor-enter p0

    .line 848
    :try_start_1
    iget-object v0, p0, Ltop/canyie/pine/Pine$HookRecord;->callbacks:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 849
    monitor-exit p0

    return-void

    :catchall_8
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized emptyCallbacks()Z
    .registers 2

    monitor-enter p0

    .line 856
    :try_start_1
    iget-object v0, p0, Ltop/canyie/pine/Pine$HookRecord;->callbacks:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return v0

    :catchall_9
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getCallbacks()[Ltop/canyie/pine/callback/MethodHook;
    .registers 3

    monitor-enter p0

    .line 860
    :try_start_1
    iget-object v0, p0, Ltop/canyie/pine/Pine$HookRecord;->callbacks:Ljava/util/Set;

    iget-object v1, p0, Ltop/canyie/pine/Pine$HookRecord;->callbacks:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    new-array v1, v1, [Ltop/canyie/pine/callback/MethodHook;

    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ltop/canyie/pine/callback/MethodHook;
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_13

    monitor-exit p0

    return-object v0

    :catchall_13
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public isPending()Z
    .registers 2

    .line 864
    iget-object v0, p0, Ltop/canyie/pine/Pine$HookRecord;->backup:Ljava/lang/reflect/Method;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public declared-synchronized removeCallback(Ltop/canyie/pine/callback/MethodHook;)V
    .registers 3

    monitor-enter p0

    .line 852
    :try_start_1
    iget-object v0, p0, Ltop/canyie/pine/Pine$HookRecord;->callbacks:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 853
    monitor-exit p0

    return-void

    :catchall_8
    move-exception p1

    monitor-exit p0

    throw p1
.end method

###### Class top.canyie.pine.Pine.LibLoader (top.canyie.pine.Pine$LibLoader)
.class public interface abstract Ltop/canyie/pine/Pine$LibLoader;
.super Ljava/lang/Object;
.source "Pine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/canyie/pine/Pine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "LibLoader"
.end annotation


# virtual methods
.method public abstract loadLib()V
.end method
