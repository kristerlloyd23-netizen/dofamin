###### Class top.niunaijun.blackbox.core.system.pm.installer.CopyExecutor (top.niunaijun.blackbox.core.system.pm.installer.CopyExecutor)
.class public Ltop/niunaijun/blackbox/core/system/pm/installer/CopyExecutor;
.super Ljava/lang/Object;
.source "CopyExecutor.java"

# interfaces
.implements Ltop/niunaijun/blackbox/core/system/pm/installer/Executor;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public exec(Ltop/niunaijun/blackbox/core/system/pm/BPackageSettings;Ltop/niunaijun/blackbox/entity/pm/InstallOption;I)I
    .registers 8

    move-object v3, p1

    const/4 p3, -0x1

    const/4 v0, 0x1

    .line 27
    :try_start_3
    invoke-virtual {p2, v0}, Ltop/niunaijun/blackbox/entity/pm/InstallOption;->isFlag(I)Z

    move-result v1

    if-nez v1, :cond_1d

    .line 28
    new-instance v1, Ljava/io/File;

    iget-object v2, p1, Ltop/niunaijun/blackbox/core/system/pm/BPackageSettings;->pkg:Ltop/niunaijun/blackbox/core/system/pm/BPackage;

    iget-object v2, v2, Ltop/niunaijun/blackbox/core/system/pm/BPackage;->baseCodePath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Ltop/niunaijun/blackbox/core/system/pm/BPackageSettings;->pkg:Ltop/niunaijun/blackbox/core/system/pm/BPackage;

    iget-object v2, v2, Ltop/niunaijun/blackbox/core/system/pm/BPackage;->packageName:Ljava/lang/String;

    invoke-static {v2}, Ltop/niunaijun/blackbox/core/env/BEnvironment;->getAppLibDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-static {v1, v2}, Ltop/niunaijun/blackbox/utils/NativeUtils;->copyNativeLib(Ljava/io/File;Ljava/io/File;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1d} :catch_60

    :cond_1d
    const/4 v1, 0x2

    .line 34
    invoke-virtual {p2, v1}, Ltop/niunaijun/blackbox/entity/pm/InstallOption;->isFlag(I)Z

    move-result v1

    if-eqz v1, :cond_58

    .line 36
    new-instance v0, Ljava/io/File;

    iget-object v1, p1, Ltop/niunaijun/blackbox/core/system/pm/BPackageSettings;->pkg:Ltop/niunaijun/blackbox/core/system/pm/BPackage;

    iget-object v1, v1, Ltop/niunaijun/blackbox/core/system/pm/BPackage;->baseCodePath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 37
    iget-object v1, p1, Ltop/niunaijun/blackbox/core/system/pm/BPackageSettings;->pkg:Ltop/niunaijun/blackbox/core/system/pm/BPackage;

    iget-object v1, v1, Ltop/niunaijun/blackbox/core/system/pm/BPackage;->packageName:Ljava/lang/String;

    invoke-static {v1}, Ltop/niunaijun/blackbox/core/env/BEnvironment;->getBaseApkDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const/16 v2, 0x8

    .line 39
    :try_start_37
    invoke-virtual {p2, v2}, Ltop/niunaijun/blackbox/entity/pm/InstallOption;->isFlag(I)Z

    move-result p2

    if-eqz p2, :cond_47

    .line 40
    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/FileUtils;->renameTo(Ljava/io/File;Ljava/io/File;)Z

    move-result p2

    if-nez p2, :cond_4a

    .line 42
    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/FileUtils;->copyFile(Ljava/io/File;Ljava/io/File;)V

    goto :goto_4a

    .line 45
    :cond_47
    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/FileUtils;->copyFile(Ljava/io/File;Ljava/io/File;)V

    .line 48
    :cond_4a
    :goto_4a
    iget-object p1, p1, Ltop/niunaijun/blackbox/core/system/pm/BPackageSettings;->pkg:Ltop/niunaijun/blackbox/core/system/pm/BPackage;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Ltop/niunaijun/blackbox/core/system/pm/BPackage;->baseCodePath:Ljava/lang/String;
    :try_end_52
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_52} :catch_53

    goto :goto_5b

    :catch_53
    move-exception p1

    .line 50
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    return p3

    .line 53
    :cond_58
    invoke-virtual {p2, v0}, Ltop/niunaijun/blackbox/entity/pm/InstallOption;->isFlag(I)Z

    :goto_5b
    invoke-static {v3}, Ltop/niunaijun/blackboxa/importer/SplitSupport;->copy(Ljava/lang/Object;)I

    move-result p1

    return p1

    :catch_60
    move-exception p1

    .line 31
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return p3
.end method
