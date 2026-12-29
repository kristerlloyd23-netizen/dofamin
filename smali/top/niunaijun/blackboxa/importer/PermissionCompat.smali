###### Class top.niunaijun.blackboxa.importer.PermissionCompat (top.niunaijun.blackboxa.importer.PermissionCompat)
.class public final Ltop/niunaijun/blackboxa/importer/PermissionCompat;
.super Ljava/lang/Object;
.source "PermissionCompat.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static accountServicePermission([Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 8

    .line 9
    const/4 v0, 0x0

    if-eqz p0, :cond_64

    array-length v1, p0

    const/4 v2, 0x3

    if-lt v1, v2, :cond_64

    const-string v1, "android.permission.ACCOUNT_MANAGER"

    const/4 v2, 0x0

    aget-object v3, p0, v2

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    goto :goto_64

    .line 11
    :cond_13
    :try_start_13
    const-string v1, "top.niunaijun.blackbox.BlackBoxCore"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 12
    const-string v3, "top.niunaijun.blackbox.app.BActivityThread"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 13
    const-string v4, "getHostUid"

    new-array v5, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 14
    const-string v4, "com.google.android.gms"

    const-string v5, "getAppPackageName"

    new-array v6, v2, [Ljava/lang/Class;

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v5, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_62

    .line 15
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    aget-object p0, p0, v4

    invoke-virtual {v3, p0}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_62

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    if-ne p0, v1, :cond_62

    .line 16
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_60} :catch_61

    return-object p0

    .line 17
    :catch_61
    move-exception p0

    :cond_62
    nop

    .line 18
    return-object v0

    .line 9
    :cond_64
    :goto_64
    return-object v0
.end method

.method public static remap(Ljava/lang/reflect/Method;[Ljava/lang/Object;)V
    .registers 10

    .line 21
    if-eqz p1, :cond_d3

    array-length v0, p1

    const/4 v1, 0x2

    if-ge v0, v1, :cond_8

    goto/16 :goto_d3

    .line 22
    :cond_8
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    .line 23
    const-string v0, "checkPermission"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "checkUidPermission"

    if-nez v2, :cond_25

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_25

    const-string v2, "checkPermissionForDevice"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_25

    return-void

    .line 25
    :cond_25
    :try_start_25
    const-string v2, "top.niunaijun.blackbox.BlackBoxCore"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 26
    const-string v4, "top.niunaijun.blackbox.app.BActivityThread"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 27
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v0, :cond_71

    aget-object v0, p1, v5

    instance-of v0, v0, Ljava/lang/String;

    if-eqz v0, :cond_71

    .line 28
    const-string p0, "getAppPackageName"

    new-array v0, v7, [Ljava/lang/Class;

    invoke-virtual {v4, p0, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array v0, v7, [Ljava/lang/Object;

    invoke-virtual {p0, v6, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 29
    move v0, v7

    :goto_4f
    if-ge v0, v1, :cond_70

    aget-object v3, p1, v0

    if-eqz v3, :cond_6d

    aget-object v3, p1, v0

    invoke-virtual {v3, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6d

    const-string v3, "getHostPkg"

    new-array v4, v7, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v7, [Ljava/lang/Object;

    invoke-virtual {v3, v6, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, p1, v0

    :cond_6d
    add-int/lit8 v0, v0, 0x1

    goto :goto_4f

    .line 30
    :cond_70
    goto :goto_c8

    .line 31
    :cond_71
    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_78

    move v1, v5

    .line 32
    :cond_78
    array-length p0, p1

    if-ge v1, p0, :cond_c9

    aget-object p0, p1, v1

    instance-of p0, p0, Ljava/lang/Integer;

    if-nez p0, :cond_82

    goto :goto_c9

    .line 33
    :cond_82
    aget-object p0, p1, v1

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 34
    const-string v0, "getBAppId"

    new-array v3, v7, [Ljava/lang/Class;

    invoke-virtual {v4, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v7, [Ljava/lang/Object;

    invoke-virtual {v0, v6, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 35
    const-string v3, "getBUid"

    new-array v5, v7, [Ljava/lang/Class;

    invoke-virtual {v4, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v7, [Ljava/lang/Object;

    invoke-virtual {v3, v6, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 36
    if-lez p0, :cond_c8

    if-eq p0, v0, :cond_b8

    if-ne p0, v3, :cond_c8

    :cond_b8
    const-string p0, "getHostUid"

    new-array v0, v7, [Ljava/lang/Class;

    invoke-virtual {v2, p0, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array v0, v7, [Ljava/lang/Object;

    invoke-virtual {p0, v6, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    aput-object p0, p1, v1
    :try_end_c8
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_c8} :catch_ca

    .line 38
    :cond_c8
    :goto_c8
    goto :goto_d2

    .line 32
    :cond_c9
    :goto_c9
    return-void

    .line 38
    :catch_ca
    move-exception p0

    const-string p1, "BlackBoxPermission"

    const-string v0, "Cannot map virtual permission identity"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 39
    :goto_d2
    return-void

    .line 21
    :cond_d3
    :goto_d3
    return-void
.end method
