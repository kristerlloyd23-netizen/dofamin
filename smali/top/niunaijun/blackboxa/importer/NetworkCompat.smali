###### Class top.niunaijun.blackboxa.importer.NetworkCompat (top.niunaijun.blackboxa.importer.NetworkCompat)
.class public final Ltop/niunaijun/blackboxa/importer/NetworkCompat;
.super Ljava/lang/Object;
.source "NetworkCompat.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static remap(Ljava/lang/reflect/Method;[Ljava/lang/Object;)V
    .registers 10

    .line 8
    if-nez p1, :cond_3

    return-void

    .line 10
    :cond_3
    :try_start_3
    const-string v0, "top.niunaijun.blackbox.BlackBoxCore"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 11
    const-string v1, "top.niunaijun.blackbox.app.BActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 12
    const-string v2, "getAppPackageName"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 13
    if-nez v2, :cond_24

    return-void

    .line 14
    :cond_24
    const-string v4, "getHostPkg"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v6, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 15
    move v6, v3

    :goto_35
    array-length v7, p1

    if-ge v6, v7, :cond_4b

    aget-object v7, p1, v6

    instance-of v7, v7, Ljava/lang/String;

    if-eqz v7, :cond_48

    aget-object v7, p1, v6

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_48

    aput-object v4, p1, v6

    :cond_48
    add-int/lit8 v6, v6, 0x1

    goto :goto_35

    .line 16
    :cond_4b
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    .line 17
    const-string v2, "getActiveNetworkForUid"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_59

    move p0, v3

    goto :goto_64

    :cond_59
    const-string v2, "getNetworkInfoForUid"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_63

    const/4 p0, 0x1

    goto :goto_64

    :cond_63
    const/4 p0, -0x1

    .line 18
    :goto_64
    if-ltz p0, :cond_9d

    array-length v2, p1

    if-le v2, p0, :cond_9d

    aget-object v2, p1, p0

    instance-of v2, v2, Ljava/lang/Integer;

    if-eqz v2, :cond_9d

    .line 19
    aget-object v2, p1, p0

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v4, "getBUid"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 20
    if-ne v2, v1, :cond_9d

    const-string v1, "getHostUid"

    new-array v2, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v5, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    aput-object v0, p1, p0
    :try_end_9d
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9d} :catch_9e

    .line 22
    :cond_9d
    goto :goto_a6

    :catch_9e
    move-exception p0

    const-string p1, "BBNetwork"

    const-string v0, "Cannot attribute network request"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 23
    :goto_a6
    return-void
.end method
