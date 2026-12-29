###### Class top.niunaijun.blackboxa.importer.ServiceConnectionCompat (top.niunaijun.blackboxa.importer.ServiceConnectionCompat)
.class public final Ltop/niunaijun/blackboxa/importer/ServiceConnectionCompat;
.super Ljava/lang/Object;
.source "ServiceConnectionCompat.java"


# static fields
.field private static volatile callback:Ljava/lang/reflect/Method;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static connected(Ljava/lang/Object;Landroid/content/ComponentName;Landroid/os/IBinder;Ljava/lang/Object;Z)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 38
    sget-object v0, Ltop/niunaijun/blackboxa/importer/ServiceConnectionCompat;->callback:Ljava/lang/reflect/Method;

    .line 39
    if-nez v0, :cond_1b

    .line 40
    :try_start_4
    const-string v0, "android.app.IServiceConnection"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ltop/niunaijun/blackboxa/importer/ServiceConnectionCompat;->find(Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Ltop/niunaijun/blackboxa/importer/ServiceConnectionCompat;->callback:Ljava/lang/reflect/Method;
    :try_end_10
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_4 .. :try_end_10} :catch_11

    .line 41
    goto :goto_1b

    :catch_11
    move-exception v0

    move-object p0, v0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Cannot resolve service callback for this Android"

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 43
    :cond_1b
    :goto_1b
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-static/range {v0 .. v5}, Ltop/niunaijun/blackboxa/importer/ServiceConnectionCompat;->deliver(Ljava/lang/reflect/Method;Ljava/lang/Object;Landroid/content/ComponentName;Landroid/os/IBinder;Ljava/lang/Object;Z)V

    .line 44
    return-void
.end method

.method static deliver(Ljava/lang/reflect/Method;Ljava/lang/Object;Landroid/content/ComponentName;Landroid/os/IBinder;Ljava/lang/Object;Z)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 26
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    array-length v0, v0

    .line 27
    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x3

    const/4 v5, 0x4

    if-ne v0, v5, :cond_1b

    new-array v0, v5, [Ljava/lang/Object;

    aput-object p2, v0, v3

    aput-object p3, v0, v2

    aput-object p4, v0, v1

    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    aput-object p2, v0, v4

    goto :goto_30

    :cond_1b
    if-ne v0, v4, :cond_2a

    new-array v0, v4, [Ljava/lang/Object;

    aput-object p2, v0, v3

    aput-object p3, v0, v2

    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    aput-object p2, v0, v1

    goto :goto_30

    :cond_2a
    new-array v0, v1, [Ljava/lang/Object;

    aput-object p2, v0, v3

    aput-object p3, v0, v2

    .line 28
    :goto_30
    :try_start_30
    invoke-virtual {p0, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_33
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_30 .. :try_end_33} :catch_3e
    .catch Ljava/lang/IllegalAccessException; {:try_start_30 .. :try_end_33} :catch_35

    .line 35
    nop

    .line 36
    return-void

    .line 35
    :catch_35
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Service callback inaccessible"

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 29
    :catch_3e
    move-exception p0

    .line 30
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    .line 31
    instance-of p1, p0, Landroid/os/RemoteException;

    if-nez p1, :cond_5d

    .line 32
    instance-of p1, p0, Ljava/lang/RuntimeException;

    if-nez p1, :cond_5a

    .line 33
    instance-of p1, p0, Ljava/lang/Error;

    if-eqz p1, :cond_52

    check-cast p0, Ljava/lang/Error;

    throw p0

    .line 34
    :cond_52
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Service callback failed"

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 32
    :cond_5a
    check-cast p0, Ljava/lang/RuntimeException;

    throw p0

    .line 31
    :cond_5d
    check-cast p0, Landroid/os/RemoteException;

    throw p0
.end method

.method static find(Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;
        }
    .end annotation

    .line 13
    nop

    .line 14
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v3, v2

    :goto_9
    const/4 v4, 0x1

    if-ge v3, v0, :cond_71

    aget-object v5, p0, v3

    .line 15
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "connected"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6e

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v6

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-eq v6, v7, :cond_23

    goto :goto_6e

    .line 16
    :cond_23
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    .line 17
    array-length v7, v6

    const/4 v8, 0x2

    if-lt v7, v8, :cond_6e

    aget-object v7, v6, v2

    const-class v9, Landroid/content/ComponentName;

    if-ne v7, v9, :cond_6e

    aget-object v7, v6, v4

    const-class v9, Landroid/os/IBinder;

    if-eq v7, v9, :cond_38

    goto :goto_6e

    .line 18
    :cond_38
    array-length v7, v6

    if-eq v7, v8, :cond_60

    array-length v7, v6

    const/4 v9, 0x3

    if-ne v7, v9, :cond_45

    aget-object v7, v6, v8

    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-eq v7, v10, :cond_60

    :cond_45
    array-length v7, v6

    const/4 v10, 0x4

    if-ne v7, v10, :cond_5e

    aget-object v7, v6, v8

    .line 19
    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "android.app.IBinderSession"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5e

    aget-object v7, v6, v9

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_5e

    goto :goto_60

    :cond_5e
    move v4, v2

    goto :goto_61

    :cond_60
    :goto_60
    nop

    .line 20
    :goto_61
    if-eqz v4, :cond_6e

    if-eqz v1, :cond_6d

    array-length v4, v6

    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    if-le v4, v6, :cond_6e

    :cond_6d
    move-object v1, v5

    .line 14
    :cond_6e
    :goto_6e
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 22
    :cond_71
    if-eqz v1, :cond_77

    .line 23
    invoke-virtual {v1, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    return-object v1

    .line 22
    :cond_77
    new-instance p0, Ljava/lang/NoSuchMethodException;

    const-string v0, "Unsupported IServiceConnection.connected signature"

    invoke-direct {p0, v0}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
