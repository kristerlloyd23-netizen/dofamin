###### Class top.canyie.pine.xposed.PineXposed (top.canyie.pine.xposed.PineXposed)
.class public final Ltop/canyie/pine/xposed/PineXposed;
.super Ljava/lang/Object;
.source "PineXposed.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/canyie/pine/xposed/PineXposed$ExtHandler;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "PineXposed"

.field public static disableHooks:Z

.field public static disableZygoteInitCallbacks:Z

.field private static sExtHandler:Ltop/canyie/pine/xposed/PineXposed$ExtHandler;

.field private static final sLoadedPackageCallbacks:Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet<",
            "Lde/robv/android/xposed/callbacks/XC_LoadPackage;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 35
    new-instance v0, Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;

    invoke-direct {v0}, Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;-><init>()V

    sput-object v0, Ltop/canyie/pine/xposed/PineXposed;->sLoadedPackageCallbacks:Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkModule(Ljava/lang/ClassLoader;)Z
    .registers 6

    const-string v0, "PineXposed"

    .line 127
    instance-of v1, p0, Ltop/canyie/pine/xposed/ModuleClassLoader;

    const/4 v2, 0x0

    :try_start_5
    const-string v3, "com.android.tools.fd.runtime.BootstrapApplication"

    if-eqz v1, :cond_11

    .line 130
    move-object v4, p0

    check-cast v4, Ltop/canyie/pine/xposed/ModuleClassLoader;

    invoke-virtual {v4, v3}, Ltop/canyie/pine/xposed/ModuleClassLoader;->findClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    goto :goto_15

    :cond_11
    invoke-virtual {p0, v3}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    :goto_15
    if-eqz v3, :cond_1e

    const-string v3, "  Cannot load module, please disable \"Instant Run\" in Android Studio."

    .line 132
    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1c
    .catch Ljava/lang/ClassNotFoundException; {:try_start_5 .. :try_end_1c} :catch_1d

    return v2

    :catch_1d
    nop

    :cond_1e
    const/4 v3, 0x1

    if-eqz v1, :cond_33

    .line 141
    :try_start_21
    check-cast p0, Ltop/canyie/pine/xposed/ModuleClassLoader;

    const-class v1, Lde/robv/android/xposed/XposedBridge;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ltop/canyie/pine/xposed/ModuleClassLoader;->findClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_2d
    .catch Ljava/lang/ClassNotFoundException; {:try_start_21 .. :try_end_2d} :catch_31

    if-eqz p0, :cond_31

    :goto_2f
    const/4 p0, 0x1

    goto :goto_42

    :catch_31
    :cond_31
    const/4 p0, 0x0

    goto :goto_42

    .line 147
    :cond_33
    :try_start_33
    const-class v1, Lde/robv/android/xposed/XposedBridge;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-class v1, Lde/robv/android/xposed/XposedBridge;
    :try_end_3f
    .catch Ljava/lang/ClassNotFoundException; {:try_start_33 .. :try_end_3f} :catch_5a

    if-eq p0, v1, :cond_31

    goto :goto_2f

    :goto_42
    if-eqz p0, :cond_59

    const-string p0, "  Cannot load module:"

    .line 155
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string p0, "  The Xposed API classes are compiled into the module\'s APK."

    .line 156
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string p0, "  This may cause strange issues and must be fixed by the module developer."

    .line 157
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string p0, "  For details, see: http://api.xposed.info/using.html"

    .line 158
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_59
    return v3

    :catch_5a
    move-exception p0

    const-string v1, "  Cannot load module, XposedBridge is not available on the class loader"

    .line 149
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string p0, "  Make sure you have set parent of the class loader"

    .line 150
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method

.method private static closeQuietly(Ljava/io/Closeable;)V
    .registers 1

    if-eqz p0, :cond_5

    .line 182
    :try_start_2
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_5} :catch_5

    :catch_5
    :cond_5
    return-void
.end method

.method public static getExtHandler()Ltop/canyie/pine/xposed/PineXposed$ExtHandler;
    .registers 1

    .line 28
    sget-object v0, Ltop/canyie/pine/xposed/PineXposed;->sExtHandler:Ltop/canyie/pine/xposed/PineXposed$ExtHandler;

    return-object v0
.end method

.method public static hookLoadPackage(Lde/robv/android/xposed/IXposedHookLoadPackage;)V
    .registers 3

    .line 165
    sget-object v0, Ltop/canyie/pine/xposed/PineXposed;->sLoadedPackageCallbacks:Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;

    new-instance v1, Lde/robv/android/xposed/IXposedHookLoadPackage$Wrapper;

    invoke-direct {v1, p0}, Lde/robv/android/xposed/IXposedHookLoadPackage$Wrapper;-><init>(Lde/robv/android/xposed/IXposedHookLoadPackage;)V

    invoke-virtual {v0, v1}, Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static loadModule(Ljava/io/File;)V
    .registers 2

    const/4 v0, 0x0

    .line 45
    invoke-static {p0, v0}, Ltop/canyie/pine/xposed/PineXposed;->loadModule(Ljava/io/File;Z)V

    return-void
.end method

.method public static loadModule(Ljava/io/File;Z)V
    .registers 4

    .line 49
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_22

    .line 50
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "  File "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " does not exist"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "PineXposed"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 53
    :cond_22
    const-class v0, Ltop/canyie/pine/xposed/PineXposed;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 54
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    .line 55
    new-instance v1, Ltop/canyie/pine/xposed/ModuleClassLoader;

    invoke-direct {v1, p0, v0}, Ltop/canyie/pine/xposed/ModuleClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    .line 56
    invoke-static {p0, v1, p1}, Ltop/canyie/pine/xposed/PineXposed;->loadOpenedModule(Ljava/lang/String;Ljava/lang/ClassLoader;Z)V

    return-void
.end method

.method public static loadModule(Ljava/lang/String;)V
    .registers 2

    .line 41
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ltop/canyie/pine/xposed/PineXposed;->loadModule(Ljava/io/File;)V

    return-void
.end method

.method public static loadOpenedModule(Ljava/lang/String;Ljava/lang/ClassLoader;Z)V
    .registers 11

    const-string v0, " :"

    const-string v1, "  Failed to load module "

    const-string v2, "PineXposed"

    .line 60
    invoke-static {p1}, Ltop/canyie/pine/xposed/PineXposed;->checkModule(Ljava/lang/ClassLoader;)Z

    move-result v3

    if-nez v3, :cond_d

    return-void

    .line 64
    :cond_d
    :try_start_d
    instance-of v3, p1, Ltop/canyie/pine/xposed/ModuleClassLoader;
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_f} :catch_10a

    const-string v4, "assets/xposed_init"

    if-eqz v3, :cond_23

    .line 66
    :try_start_13
    move-object v3, p1

    check-cast v3, Ltop/canyie/pine/xposed/ModuleClassLoader;

    invoke-virtual {v3, v4}, Ltop/canyie/pine/xposed/ModuleClassLoader;->findResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v3

    if-eqz v3, :cond_21

    .line 67
    invoke-virtual {v3}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v3

    goto :goto_27

    :cond_21
    const/4 v3, 0x0

    goto :goto_27

    .line 69
    :cond_23
    invoke-virtual {p1, v4}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    :goto_27
    if-nez v3, :cond_41

    .line 72
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string p1, "  assets/xposed_init not found in the module APK"

    .line 73
    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_40
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_40} :catch_10a

    return-void

    .line 82
    :cond_41
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-direct {v5, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 85
    :cond_4b
    :goto_4b
    :try_start_4b
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_e6

    .line 86
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 87
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4b

    const-string v5, "#"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5
    :try_end_61
    .catch Ljava/io/IOException; {:try_start_4b .. :try_end_61} :catch_ec
    .catchall {:try_start_4b .. :try_end_61} :catchall_ea

    if-eqz v5, :cond_64

    goto :goto_4b

    .line 91
    :cond_64
    :try_start_64
    invoke-virtual {p1, v3}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 93
    const-class v6, Lde/robv/android/xposed/IXposedMod;

    invoke-virtual {v6, v5}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-nez v6, :cond_95

    .line 94
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "    Cannot load callback class "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " in module "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v5, "    This class doesn\'t implement any sub-interface of IXposedMod, skipping it"

    .line 95
    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4b

    .line 99
    :cond_95
    invoke-virtual {v5}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lde/robv/android/xposed/IXposedMod;

    .line 101
    instance-of v6, v5, Lde/robv/android/xposed/IXposedHookZygoteInit;

    if-eqz v6, :cond_b2

    sget-boolean v6, Ltop/canyie/pine/xposed/PineXposed;->disableZygoteInitCallbacks:Z

    if-nez v6, :cond_b2

    .line 102
    new-instance v6, Lde/robv/android/xposed/IXposedHookZygoteInit$StartupParam;

    invoke-direct {v6}, Lde/robv/android/xposed/IXposedHookZygoteInit$StartupParam;-><init>()V

    .line 103
    iput-object p0, v6, Lde/robv/android/xposed/IXposedHookZygoteInit$StartupParam;->modulePath:Ljava/lang/String;

    .line 104
    iput-boolean p2, v6, Lde/robv/android/xposed/IXposedHookZygoteInit$StartupParam;->startsSystemServer:Z

    .line 105
    move-object v7, v5

    check-cast v7, Lde/robv/android/xposed/IXposedHookZygoteInit;

    invoke-interface {v7, v6}, Lde/robv/android/xposed/IXposedHookZygoteInit;->initZygote(Lde/robv/android/xposed/IXposedHookZygoteInit$StartupParam;)V

    .line 108
    :cond_b2
    instance-of v6, v5, Lde/robv/android/xposed/IXposedHookLoadPackage;

    if-eqz v6, :cond_bc

    .line 109
    move-object v6, v5

    check-cast v6, Lde/robv/android/xposed/IXposedHookLoadPackage;

    invoke-static {v6}, Ltop/canyie/pine/xposed/PineXposed;->hookLoadPackage(Lde/robv/android/xposed/IXposedHookLoadPackage;)V

    .line 111
    :cond_bc
    sget-object v6, Ltop/canyie/pine/xposed/PineXposed;->sExtHandler:Ltop/canyie/pine/xposed/PineXposed$ExtHandler;

    if-eqz v6, :cond_4b

    .line 113
    invoke-interface {v6, v5}, Ltop/canyie/pine/xposed/PineXposed$ExtHandler;->handle(Lde/robv/android/xposed/IXposedMod;)V
    :try_end_c3
    .catchall {:try_start_64 .. :try_end_c3} :catchall_c4

    goto :goto_4b

    :catchall_c4
    move-exception v5

    .line 115
    :try_start_c5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "    Failed to load class "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " from module "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_e4
    .catch Ljava/io/IOException; {:try_start_c5 .. :try_end_e4} :catch_ec
    .catchall {:try_start_c5 .. :try_end_e4} :catchall_ea

    goto/16 :goto_4b

    .line 122
    :cond_e6
    :goto_e6
    invoke-static {v4}, Ltop/canyie/pine/xposed/PineXposed;->closeQuietly(Ljava/io/Closeable;)V

    goto :goto_105

    :catchall_ea
    move-exception p0

    goto :goto_106

    :catch_ec
    move-exception p1

    .line 119
    :try_start_ed
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string p0, "  Cannot read assets/xposed_init in the module APK"

    .line 120
    invoke-static {v2, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_104
    .catchall {:try_start_ed .. :try_end_104} :catchall_ea

    goto :goto_e6

    :goto_105
    return-void

    .line 122
    :goto_106
    invoke-static {v4}, Ltop/canyie/pine/xposed/PineXposed;->closeQuietly(Ljava/io/Closeable;)V

    .line 123
    throw p0

    :catch_10a
    move-exception p1

    .line 77
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string p0, "  Cannot open assets/xposed_init in the module APK"

    .line 78
    invoke-static {v2, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static onPackageLoad(Ljava/lang/String;Ljava/lang/String;Landroid/content/pm/ApplicationInfo;ZLjava/lang/ClassLoader;)V
    .registers 7

    .line 170
    new-instance v0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;

    sget-object v1, Ltop/canyie/pine/xposed/PineXposed;->sLoadedPackageCallbacks:Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;

    invoke-direct {v0, v1}, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;-><init>(Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;)V

    .line 171
    iput-object p0, v0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    .line 172
    iput-object p1, v0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->processName:Ljava/lang/String;

    .line 173
    iput-object p2, v0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->appInfo:Landroid/content/pm/ApplicationInfo;

    .line 174
    iput-boolean p3, v0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->isFirstApplication:Z

    .line 175
    iput-object p4, v0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    .line 176
    invoke-static {v0}, Lde/robv/android/xposed/callbacks/XC_LoadPackage;->callAll(Lde/robv/android/xposed/callbacks/XCallback$Param;)V

    return-void
.end method

.method public static setExtHandler(Ltop/canyie/pine/xposed/PineXposed$ExtHandler;)V
    .registers 1

    .line 32
    sput-object p0, Ltop/canyie/pine/xposed/PineXposed;->sExtHandler:Ltop/canyie/pine/xposed/PineXposed$ExtHandler;

    return-void
.end method

###### Class top.canyie.pine.xposed.PineXposed.ExtHandler (top.canyie.pine.xposed.PineXposed$ExtHandler)
.class public interface abstract Ltop/canyie/pine/xposed/PineXposed$ExtHandler;
.super Ljava/lang/Object;
.source "PineXposed.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/canyie/pine/xposed/PineXposed;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ExtHandler"
.end annotation


# virtual methods
.method public abstract handle(Lde/robv/android/xposed/IXposedMod;)V
.end method
