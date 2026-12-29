###### Class top.canyie.pine.xposed.ModuleClassLoader (top.canyie.pine.xposed.ModuleClassLoader)
.class public Ltop/canyie/pine/xposed/ModuleClassLoader;
.super Ldalvik/system/PathClassLoader;
.source "ModuleClassLoader.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V
    .registers 3

    .line 29
    invoke-direct {p0, p1, p2}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)V
    .registers 4

    .line 33
    invoke-direct {p0, p1, p2, p3}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)V

    return-void
.end method


# virtual methods
.method public findClass(Ljava/lang/String;)Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 78
    invoke-super {p0, p1}, Ldalvik/system/PathClassLoader;->findClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    return-object p1
.end method

.method public findResource(Ljava/lang/String;)Ljava/net/URL;
    .registers 2

    .line 106
    invoke-super {p0, p1}, Ldalvik/system/PathClassLoader;->findResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object p1

    return-object p1
.end method

.method public getResource(Ljava/lang/String;)Ljava/net/URL;
    .registers 3

    .line 85
    const-class v0, Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/ClassLoader;->getResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v0

    if-eqz v0, :cond_d

    return-object v0

    .line 90
    :cond_d
    invoke-virtual {p0, p1}, Ltop/canyie/pine/xposed/ModuleClassLoader;->findResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v0

    if-eqz v0, :cond_14

    return-object v0

    .line 95
    :cond_14
    invoke-virtual {p0}, Ltop/canyie/pine/xposed/ModuleClassLoader;->getParent()Ljava/lang/ClassLoader;

    move-result-object v0

    if-nez v0, :cond_1c

    const/4 p1, 0x0

    goto :goto_20

    .line 96
    :cond_1c
    invoke-virtual {v0, p1}, Ljava/lang/ClassLoader;->getResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object p1

    :goto_20
    return-object p1
.end method

.method public getResourceNoDelegate(Ljava/lang/String;)Ljava/net/URL;
    .registers 2

    .line 101
    invoke-super {p0, p1}, Ldalvik/system/PathClassLoader;->getResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object p1

    return-object p1
.end method

.method public getResources(Ljava/lang/String;)Ljava/util/Enumeration;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Enumeration<",
            "Ljava/net/URL;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/util/Enumeration;

    .line 112
    const-class v1, Ljava/lang/Object;

    .line 113
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/ClassLoader;->getResources(Ljava/lang/String;)Ljava/util/Enumeration;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 114
    invoke-virtual {p0, p1}, Ltop/canyie/pine/xposed/ModuleClassLoader;->findResources(Ljava/lang/String;)Ljava/util/Enumeration;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 115
    invoke-virtual {p0}, Ltop/canyie/pine/xposed/ModuleClassLoader;->getParent()Ljava/lang/ClassLoader;

    move-result-object v1

    if-nez v1, :cond_1f

    const/4 p1, 0x0

    goto :goto_27

    .line 116
    :cond_1f
    invoke-virtual {p0}, Ltop/canyie/pine/xposed/ModuleClassLoader;->getParent()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/ClassLoader;->getResources(Ljava/lang/String;)Ljava/util/Enumeration;

    move-result-object p1

    :goto_27
    const/4 v1, 0x2

    aput-object p1, v0, v1

    check-cast v0, [Ljava/util/Enumeration;

    .line 118
    new-instance p1, Ltop/canyie/pine/xposed/CompoundEnumeration;

    invoke-direct {p1, v0}, Ltop/canyie/pine/xposed/CompoundEnumeration;-><init>([Ljava/util/Enumeration;)V

    return-object p1
.end method

.method public getResourcesNoDelegate(Ljava/lang/String;)Ljava/util/Enumeration;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Enumeration<",
            "Ljava/net/URL;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 123
    invoke-super {p0, p1}, Ldalvik/system/PathClassLoader;->getResources(Ljava/lang/String;)Ljava/util/Enumeration;

    move-result-object p1

    return-object p1
.end method

.method public loadClass(Ljava/lang/String;Z)Ljava/lang/Class;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 39
    invoke-virtual {p0, p1}, Ltop/canyie/pine/xposed/ModuleClassLoader;->findLoadedClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    if-eqz p2, :cond_7

    return-object p2

    .line 46
    :cond_7
    :try_start_7
    const-class p2, Ljava/lang/Object;

    invoke-virtual {p2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1
    :try_end_11
    .catch Ljava/lang/ClassNotFoundException; {:try_start_7 .. :try_end_11} :catch_12

    return-object p1

    .line 54
    :catch_12
    :try_start_12
    invoke-virtual {p0, p1}, Ltop/canyie/pine/xposed/ModuleClassLoader;->findClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1
    :try_end_16
    .catch Ljava/lang/ClassNotFoundException; {:try_start_12 .. :try_end_16} :catch_17

    return-object p1

    :catch_17
    move-exception p2

    .line 61
    :try_start_18
    invoke-virtual {p0}, Ltop/canyie/pine/xposed/ModuleClassLoader;->getParent()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1
    :try_end_20
    .catch Ljava/lang/ClassNotFoundException; {:try_start_18 .. :try_end_20} :catch_21

    return-object p1

    .line 67
    :catch_21
    throw p2
.end method

.method public loadClassNoDelegate(Ljava/lang/String;Z)Ljava/lang/Class;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 73
    invoke-super {p0, p1, p2}, Ldalvik/system/PathClassLoader;->loadClass(Ljava/lang/String;Z)Ljava/lang/Class;

    move-result-object p1

    return-object p1
.end method
