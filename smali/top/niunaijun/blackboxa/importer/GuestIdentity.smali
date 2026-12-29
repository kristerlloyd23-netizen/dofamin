###### Class top.niunaijun.blackboxa.importer.GuestIdentity (top.niunaijun.blackboxa.importer.GuestIdentity)
.class public final Ltop/niunaijun/blackboxa/importer/GuestIdentity;
.super Ljava/lang/Object;
.source "GuestIdentity.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static activityResult(Ljava/lang/reflect/Method;[Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    .line 79
    :try_start_0
    invoke-static {}, Ltop/niunaijun/blackboxa/importer/GuestIdentity;->guest()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    return-object p2

    .line 80
    :cond_7
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "getMyMemoryState"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    if-eqz p1, :cond_27

    array-length v1, p1

    if-lez v1, :cond_27

    const/4 v1, 0x0

    aget-object v2, p1, v1

    instance-of v2, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;

    if-eqz v2, :cond_27

    .line 81
    aget-object p0, p1, v1

    check-cast p0, Landroid/app/ActivityManager$RunningAppProcessInfo;

    invoke-static {p0, v0}, Ltop/niunaijun/blackboxa/importer/GuestIdentity;->normalize(Landroid/app/ActivityManager$RunningAppProcessInfo;Ljava/lang/String;)V

    goto :goto_63

    .line 82
    :cond_27
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "getRunningAppProcesses"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_63

    instance-of p0, p2, Ljava/util/List;

    if-eqz p0, :cond_63

    .line 83
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 84
    move-object p1, p2

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_43
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_62

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 85
    instance-of v2, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    if-eqz v2, :cond_5e

    check-cast v1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    invoke-static {v1}, Ltop/niunaijun/blackboxa/importer/GuestIdentity;->copy(Landroid/app/ActivityManager$RunningAppProcessInfo;)Landroid/app/ActivityManager$RunningAppProcessInfo;

    move-result-object v1

    invoke-static {v1, v0}, Ltop/niunaijun/blackboxa/importer/GuestIdentity;->normalize(Landroid/app/ActivityManager$RunningAppProcessInfo;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_61

    .line 86
    :cond_5e
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_61
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_61} :catch_64

    .line 87
    :goto_61
    goto :goto_43

    .line 88
    :cond_62
    return-object p0

    .line 90
    :cond_63
    :goto_63
    goto :goto_6c

    :catch_64
    move-exception p0

    const-string p1, "BBGuestIdentity"

    const-string v0, "Guest identity unavailable"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 91
    :goto_6c
    return-object p2
.end method

.method private static belongs(Landroid/app/ActivityManager$RunningAppProcessInfo;Ljava/lang/String;)Z
    .registers 7

    .line 54
    iget v0, p0, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    const/4 v2, 0x1

    if-eq v0, v1, :cond_49

    iget-object v0, p0, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_49

    iget-object v0, p0, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    if-eqz v0, :cond_31

    iget-object v0, p0, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ":"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_31

    goto :goto_49

    .line 55
    :cond_31
    iget-object v0, p0, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgList:[Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_48

    iget-object p0, p0, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgList:[Ljava/lang/String;

    array-length v0, p0

    move v3, v1

    :goto_3a
    if-ge v3, v0, :cond_48

    aget-object v4, p0, v3

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_45

    return v2

    :cond_45
    add-int/lit8 v3, v3, 0x1

    goto :goto_3a

    .line 56
    :cond_48
    return v1

    .line 54
    :cond_49
    :goto_49
    return v2
.end method

.method public static contextPackage(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 30
    :try_start_0
    invoke-static {}, Ltop/niunaijun/blackboxa/importer/GuestIdentity;->guest()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 31
    if-eqz v0, :cond_15

    if-eqz v1, :cond_15

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    return-object v0

    .line 32
    :cond_15
    const-string v0, "getHostPkg"

    invoke-static {v0}, Ltop/niunaijun/blackboxa/importer/GuestIdentity;->core(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1d} :catch_1e

    return-object v0

    .line 33
    :catch_1e
    move-exception v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static copy(Landroid/app/ActivityManager$RunningAppProcessInfo;)Landroid/app/ActivityManager$RunningAppProcessInfo;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 67
    new-instance v0, Landroid/app/ActivityManager$RunningAppProcessInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$RunningAppProcessInfo;-><init>()V

    .line 68
    const-class v1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    invoke-virtual {v1}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_d
    if-ge v3, v2, :cond_44

    aget-object v4, v1, v3

    .line 69
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v5

    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v5

    if-nez v5, :cond_41

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v5

    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isFinal(I)Z

    move-result v5

    if-eqz v5, :cond_26

    goto :goto_41

    .line 70
    :cond_26
    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 71
    instance-of v6, v5, [Ljava/lang/String;

    if-eqz v6, :cond_34

    check-cast v5, [Ljava/lang/String;

    invoke-virtual {v5}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v5

    .line 72
    :cond_34
    instance-of v6, v5, [B

    if-eqz v6, :cond_3e

    check-cast v5, [B

    invoke-virtual {v5}, [B->clone()Ljava/lang/Object;

    move-result-object v5

    .line 73
    :cond_3e
    invoke-virtual {v4, v0, v5}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 68
    :cond_41
    :goto_41
    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    .line 75
    :cond_44
    return-object v0
.end method

.method private static core(Ljava/lang/String;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    const-string v0, "top.niunaijun.blackbox.BlackBoxCore"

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

.method private static guest()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 19
    const-string v0, "getAppPackageName"

    invoke-static {v0}, Ltop/niunaijun/blackboxa/importer/GuestIdentity;->thread(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 20
    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1c

    const-string v1, "getHostPkg"

    invoke-static {v1}, Ltop/niunaijun/blackboxa/importer/GuestIdentity;->core(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    :cond_1c
    const/4 v0, 0x0

    :cond_1d
    return-object v0
.end method

.method private static normalize(Landroid/app/ActivityManager$RunningAppProcessInfo;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 59
    invoke-static {p0, p1}, Ltop/niunaijun/blackboxa/importer/GuestIdentity;->belongs(Landroid/app/ActivityManager$RunningAppProcessInfo;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 60
    :cond_7
    const-string v0, "getBUid"

    invoke-static {v0}, Ltop/niunaijun/blackboxa/importer/GuestIdentity;->thread(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Landroid/app/ActivityManager$RunningAppProcessInfo;->uid:I

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgList:[Ljava/lang/String;

    .line 61
    const-string v0, "getHostPkg"

    invoke-static {v0}, Ltop/niunaijun/blackboxa/importer/GuestIdentity;->core(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 62
    iget-object v1, p0, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    if-eqz v1, :cond_4a

    iget-object v1, p0, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4a

    iget-object v1, p0, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 63
    :cond_4a
    const-string v0, "getAppProcessName"

    invoke-static {v0}, Ltop/niunaijun/blackboxa/importer/GuestIdentity;->thread(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_55

    goto :goto_56

    :cond_55
    move-object p1, v0

    :goto_56
    iput-object p1, p0, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    .line 65
    :cond_58
    return-void
.end method

.method private static ownUid(I)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 23
    const-string v0, "getBUid"

    invoke-static {v0}, Ltop/niunaijun/blackboxa/importer/GuestIdentity;->thread(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 24
    const/16 v1, 0x2710

    if-lt p0, v1, :cond_2a

    if-lt v0, v1, :cond_2a

    if-eq p0, v0, :cond_28

    const v1, 0x186a0

    rem-int/2addr v0, v1

    if-eq p0, v0, :cond_28

    const-string v0, "getHostUid"

    invoke-static {v0}, Ltop/niunaijun/blackboxa/importer/GuestIdentity;->core(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne p0, v0, :cond_2a

    :cond_28
    const/4 p0, 0x1

    goto :goto_2b

    :cond_2a
    const/4 p0, 0x0

    :goto_2b
    return p0
.end method

.method public static packageCall(Ljava/lang/reflect/Method;[Ljava/lang/Object;)[Ljava/lang/Object;
    .registers 4

    .line 39
    :try_start_0
    invoke-static {}, Ltop/niunaijun/blackboxa/importer/GuestIdentity;->guest()Ljava/lang/String;

    move-result-object v0

    .line 40
    if-eqz v0, :cond_32

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v1, "getNameForUid"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_32

    if-eqz p1, :cond_32

    array-length p0, p1

    if-lez p0, :cond_32

    const/4 p0, 0x0

    aget-object v1, p1, p0

    instance-of v1, v1, Ljava/lang/Integer;

    if-eqz v1, :cond_32

    aget-object p0, p1, p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p0}, Ltop/niunaijun/blackboxa/importer/GuestIdentity;->ownUid(I)Z

    move-result p0

    if-eqz p0, :cond_32

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object p0
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_30} :catch_31

    return-object p0

    .line 41
    :catch_31
    move-exception p0

    :cond_32
    nop

    .line 42
    const/4 p0, 0x0

    return-object p0
.end method

.method public static packageResult(Ljava/lang/reflect/Method;[Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    .line 46
    :try_start_0
    invoke-static {}, Ltop/niunaijun/blackboxa/importer/GuestIdentity;->guest()Ljava/lang/String;

    move-result-object v0

    .line 47
    if-eqz v0, :cond_47

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v1, "getNamesForUids"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_47

    if-eqz p1, :cond_47

    array-length p0, p1

    if-eqz p0, :cond_47

    const/4 p0, 0x0

    aget-object v1, p1, p0

    instance-of v1, v1, [I

    if-eqz v1, :cond_47

    instance-of v1, p2, [Ljava/lang/String;

    if-nez v1, :cond_23

    goto :goto_47

    .line 48
    :cond_23
    aget-object p1, p1, p0

    check-cast p1, [I

    move-object v1, p2

    check-cast v1, [Ljava/lang/String;

    invoke-virtual {v1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 49
    nop

    :goto_31
    array-length v2, p1

    array-length v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge p0, v2, :cond_46

    aget v2, p1, p0

    invoke-static {v2}, Ltop/niunaijun/blackboxa/importer/GuestIdentity;->ownUid(I)Z

    move-result v2

    if-eqz v2, :cond_43

    aput-object v0, v1, p0
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_43} :catch_48

    :cond_43
    add-int/lit8 p0, p0, 0x1

    goto :goto_31

    .line 50
    :cond_46
    return-object v1

    .line 47
    :cond_47
    :goto_47
    return-object p2

    .line 51
    :catch_48
    move-exception p0

    return-object p2
.end method

.method private static thread(Ljava/lang/String;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 13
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
