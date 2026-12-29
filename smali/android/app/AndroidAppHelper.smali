###### Class android.app.AndroidAppHelper (android.app.AndroidAppHelper)
.class public final Landroid/app/AndroidAppHelper;
.super Ljava/lang/Object;
.source "AndroidAppHelper.java"


# static fields
.field private static final CLASS_RESOURCES_KEY:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "android.content.res.ResourcesKey"

    const/4 v1, 0x0

    .line 42
    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Landroid/app/AndroidAppHelper;->CLASS_RESOURCES_KEY:Ljava/lang/Class;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addActiveResource(Ljava/lang/String;FZLandroid/content/res/Resources;)V
    .registers 4

    .line 122
    invoke-static {p0, p3}, Landroid/app/AndroidAppHelper;->addActiveResource(Ljava/lang/String;Landroid/content/res/Resources;)V

    return-void
.end method

.method public static addActiveResource(Ljava/lang/String;Landroid/content/res/Resources;)V
    .registers 8

    .line 127
    invoke-static {}, Lblack/android/app/BRActivityThread;->get()Lblack/android/app/ActivityThreadStatic;

    move-result-object v0

    invoke-interface {v0}, Lblack/android/app/ActivityThreadStatic;->currentActivityThread()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_b

    return-void

    .line 148
    :cond_b
    const-class v1, Landroid/content/res/CompatibilityInfo;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v1, v3}, Lde/robv/android/xposed/XposedHelpers;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/res/CompatibilityInfo;

    .line 149
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v3

    int-to-float v3, v3

    const-string v4, "applicationScale"

    invoke-static {v1, v4, v3}, Lde/robv/android/xposed/XposedHelpers;->setFloatField(Ljava/lang/Object;Ljava/lang/String;F)V

    .line 155
    :try_start_20
    sget-object v3, Landroid/app/AndroidAppHelper;->CLASS_RESOURCES_KEY:Ljava/lang/Class;

    const/4 v4, 0x7

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p0, v4, v2

    const/4 p0, 0x1

    const/4 v5, 0x0

    aput-object v5, v4, p0

    const/4 p0, 0x2

    aput-object v5, v4, p0

    const/4 p0, 0x3

    aput-object v5, v4, p0

    const/4 p0, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v4, p0

    const/4 p0, 0x5

    aput-object v5, v4, p0

    const/4 p0, 0x6

    aput-object v1, v4, p0

    invoke-static {v3, v4}, Lde/robv/android/xposed/XposedHelpers;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_42
    .catchall {:try_start_20 .. :try_end_42} :catchall_55

    const-string v1, "mResourcesImpl"

    .line 170
    invoke-static {p1, v1}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 171
    invoke-static {v0}, Landroid/app/AndroidAppHelper;->getResourcesMap(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :catchall_55
    move-exception p0

    .line 157
    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static currentApplication()Landroid/app/Application;
    .registers 1

    .line 224
    invoke-static {}, Lblack/android/app/BRActivityThread;->get()Lblack/android/app/ActivityThreadStatic;

    move-result-object v0

    invoke-interface {v0}, Lblack/android/app/ActivityThreadStatic;->currentApplication()Landroid/app/Application;

    move-result-object v0

    return-object v0
.end method

.method public static currentApplicationInfo()Landroid/content/pm/ApplicationInfo;
    .registers 3

    .line 193
    invoke-static {}, Lblack/android/app/BRActivityThread;->get()Lblack/android/app/ActivityThreadStatic;

    move-result-object v0

    invoke-interface {v0}, Lblack/android/app/ActivityThreadStatic;->currentActivityThread()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return-object v1

    :cond_c
    const-string v2, "mBoundApplication"

    .line 197
    invoke-static {v0, v2}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_15

    return-object v1

    :cond_15
    const-string v1, "appInfo"

    .line 201
    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ApplicationInfo;

    return-object v0
.end method

.method public static currentPackageName()Ljava/lang/String;
    .registers 1

    .line 212
    invoke-static {}, Landroid/app/AndroidAppHelper;->currentApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 213
    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    goto :goto_b

    :cond_9
    const-string v0, "android"

    :goto_b
    return-object v0
.end method

.method public static currentProcessName()Ljava/lang/String;
    .registers 1

    .line 179
    invoke-static {}, Lblack/android/app/BRActivityThread;->get()Lblack/android/app/ActivityThreadStatic;

    move-result-object v0

    invoke-interface {v0}, Lblack/android/app/ActivityThreadStatic;->currentPackageName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_c

    const-string v0, "android"

    :cond_c
    return-object v0
.end method

.method public static getDefaultSharedPreferencesForPackage(Ljava/lang/String;)Landroid/content/SharedPreferences;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 237
    new-instance v0, Lde/robv/android/xposed/XSharedPreferences;

    invoke-direct {v0, p0}, Lde/robv/android/xposed/XSharedPreferences;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static getResourcesMap(Ljava/lang/Object;)Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/ref/WeakReference;",
            ">;"
        }
    .end annotation

    const-string v0, "mResourcesManager"

    .line 61
    invoke-static {p0, v0}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "mResourceImpls"

    .line 62
    invoke-static {p0, v0}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    return-object p0
.end method

.method public static getSharedPreferencesForPackage(Ljava/lang/String;Ljava/lang/String;I)Landroid/content/SharedPreferences;
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 231
    new-instance p2, Lde/robv/android/xposed/XSharedPreferences;

    invoke-direct {p2, p0, p1}, Lde/robv/android/xposed/XSharedPreferences;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2
.end method

.method public static reloadSharedPreferencesIfNeeded(Landroid/content/SharedPreferences;)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 243
    instance-of v0, p0, Lde/robv/android/xposed/XSharedPreferences;

    if-eqz v0, :cond_9

    .line 244
    check-cast p0, Lde/robv/android/xposed/XSharedPreferences;

    invoke-virtual {p0}, Lde/robv/android/xposed/XSharedPreferences;->reload()V

    :cond_9
    return-void
.end method
