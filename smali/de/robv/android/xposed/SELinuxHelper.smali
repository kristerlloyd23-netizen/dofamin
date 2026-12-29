###### Class de.robv.android.xposed.SELinuxHelper (de.robv.android.xposed.SELinuxHelper)
.class public final Lde/robv/android/xposed/SELinuxHelper;
.super Ljava/lang/Object;
.source "SELinuxHelper.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "SELinuxHelper"

.field private static sIsSELinuxEnabled:Z

.field private static sServiceAppDataFile:Lde/robv/android/xposed/services/BaseService;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 23
    new-instance v0, Lde/robv/android/xposed/services/DirectAccessService;

    invoke-direct {v0}, Lde/robv/android/xposed/services/DirectAccessService;-><init>()V

    sput-object v0, Lde/robv/android/xposed/SELinuxHelper;->sServiceAppDataFile:Lde/robv/android/xposed/services/BaseService;

    .line 28
    :try_start_7
    invoke-static {}, Landroid/os/SELinux;->isSELinuxEnabled()Z

    move-result v0

    sput-boolean v0, Lde/robv/android/xposed/SELinuxHelper;->sIsSELinuxEnabled:Z
    :try_end_d
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_7 .. :try_end_d} :catch_d

    :catch_d
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAppDataFileService()Lde/robv/android/xposed/services/BaseService;
    .registers 1

    .line 103
    sget-object v0, Lde/robv/android/xposed/SELinuxHelper;->sServiceAppDataFile:Lde/robv/android/xposed/services/BaseService;

    return-object v0
.end method

.method public static getContext()Ljava/lang/String;
    .registers 1

    .line 87
    sget-boolean v0, Lde/robv/android/xposed/SELinuxHelper;->sIsSELinuxEnabled:Z

    if-eqz v0, :cond_9

    invoke-static {}, Landroid/os/SELinux;->getContext()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return-object v0
.end method

.method public static isSELinuxEnforced()Z
    .registers 6

    const-string v0, "SELinuxHelper"

    .line 52
    sget-boolean v1, Lde/robv/android/xposed/SELinuxHelper;->sIsSELinuxEnabled:Z

    const/4 v2, 0x0

    if-nez v1, :cond_8

    return v2

    :cond_8
    const/4 v1, 0x0

    const/4 v3, 0x1

    .line 55
    :try_start_a
    new-instance v4, Ljava/io/FileInputStream;

    const-string v5, "/sys/fs/selinux/enforce"

    invoke-direct {v4, v5}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_11} :catch_43
    .catchall {:try_start_a .. :try_end_11} :catchall_41

    .line 56
    :try_start_11
    invoke-virtual {v4}, Ljava/io/FileInputStream;->read()I

    move-result v1

    const/16 v5, 0x30

    if-eq v1, v5, :cond_3b

    const/16 v2, 0x31

    if-eq v1, v2, :cond_37

    .line 63
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unexpected byte "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " in /sys/fs/selinux/enforce"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_36} :catch_3f
    .catchall {:try_start_11 .. :try_end_36} :catchall_69

    goto :goto_58

    .line 75
    :cond_37
    invoke-static {v4}, Ltop/canyie/dreamland/utils/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return v3

    :cond_3b
    invoke-static {v4}, Ltop/canyie/dreamland/utils/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return v2

    :catch_3f
    move-exception v1

    goto :goto_46

    :catchall_41
    move-exception v0

    goto :goto_6b

    :catch_43
    move-exception v2

    move-object v4, v1

    move-object v1, v2

    .line 67
    :goto_46
    :try_start_46
    invoke-static {v1}, Ltop/canyie/dreamland/utils/IOUtils;->getErrno(Ljava/io/IOException;)I

    move-result v2

    .line 68
    sget v5, Landroid/system/OsConstants;->EACCES:I

    if-eq v2, v5, :cond_60

    sget v5, Landroid/system/OsConstants;->EPERM:I

    if-ne v2, v5, :cond_53

    goto :goto_60

    :cond_53
    const-string v2, "Read SELinux status file failed"

    .line 73
    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_58
    .catchall {:try_start_46 .. :try_end_58} :catchall_69

    .line 75
    :goto_58
    invoke-static {v4}, Ltop/canyie/dreamland/utils/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 78
    invoke-static {}, Landroid/os/SELinux;->isSELinuxEnforced()Z

    move-result v0

    return v0

    :cond_60
    :goto_60
    :try_start_60
    const-string v1, "Read /sys/fs/selinux/enforce failed: permission denied."

    .line 70
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_65
    .catchall {:try_start_60 .. :try_end_65} :catchall_69

    .line 75
    invoke-static {v4}, Ltop/canyie/dreamland/utils/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return v3

    :catchall_69
    move-exception v0

    move-object v1, v4

    :goto_6b
    invoke-static {v1}, Ltop/canyie/dreamland/utils/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 76
    throw v0
.end method
