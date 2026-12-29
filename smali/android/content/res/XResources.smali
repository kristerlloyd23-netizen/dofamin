###### Class android.content.res.XResources (android.content.res.XResources)
.class public Landroid/content/res/XResources;
.super Lxposed/dummy/XResourcesSuperClass;
.source "XResources.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/content/res/XResources$XMLInstanceDetails;,
        Landroid/content/res/XResources$DimensionReplacement;,
        Landroid/content/res/XResources$DrawableLoader;,
        Landroid/content/res/XResources$ResourceNames;
    }
.end annotation


# static fields
.field private static final EXTRA_XML_INSTANCE_DETAILS:Ljava/lang/String; = "xmlInstanceDetails"

.field private static final sColorStateListCache:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/content/res/ColorStateList;",
            ">;"
        }
    .end annotation
.end field

.field private static final sIncludedLayouts:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/util/LinkedList<",
            "Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;",
            ">;>;"
        }
    .end annotation
.end field

.field private static sLatestResKey:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final sLayoutCallbacks:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet<",
            "Lde/robv/android/xposed/callbacks/XC_LayoutInflated;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private static final sReplacements:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final sReplacementsCacheMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "[B>;"
        }
    .end annotation
.end field

.field private static final sResDirLastModified:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final sResDirPackageNames:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sResourceNames:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/content/res/XResources$ResourceNames;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final sSystemReplacementsCache:[B

.field private static final sXmlInstanceDetails:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/content/res/XmlResourceParser;",
            "Landroid/content/res/XResources$XMLInstanceDetails;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mIsObjectInited:Z

.field private mPackageName:Ljava/lang/String;

.field private mReplacementsCache:[B

.field private mResDir:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 53
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/content/res/XResources;->sReplacements:Landroid/util/SparseArray;

    .line 54
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/content/res/XResources;->sResourceNames:Landroid/util/SparseArray;

    const/16 v0, 0x100

    new-array v0, v0, [B

    .line 56
    sput-object v0, Landroid/content/res/XResources;->sSystemReplacementsCache:[B

    .line 58
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Landroid/content/res/XResources;->sReplacementsCacheMap:Ljava/util/HashMap;

    .line 59
    new-instance v0, Landroid/util/SparseArray;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    sput-object v0, Landroid/content/res/XResources;->sColorStateListCache:Landroid/util/SparseArray;

    .line 61
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/content/res/XResources;->sLayoutCallbacks:Landroid/util/SparseArray;

    .line 62
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Landroid/content/res/XResources;->sXmlInstanceDetails:Ljava/util/WeakHashMap;

    .line 65
    new-instance v0, Landroid/content/res/XResources$1;

    invoke-direct {v0}, Landroid/content/res/XResources$1;-><init>()V

    sput-object v0, Landroid/content/res/XResources;->sIncludedLayouts:Ljava/lang/ThreadLocal;

    .line 72
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Landroid/content/res/XResources;->sResDirLastModified:Ljava/util/HashMap;

    .line 73
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Landroid/content/res/XResources;->sResDirPackageNames:Ljava/util/HashMap;

    const/4 v0, 0x0

    .line 74
    sput-object v0, Landroid/content/res/XResources;->sLatestResKey:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>(Ljava/lang/ClassLoader;)V
    .registers 2

    .line 81
    invoke-direct {p0}, Lxposed/dummy/XResourcesSuperClass;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/WeakHashMap;
    .registers 1

    .line 52
    sget-object v0, Landroid/content/res/XResources;->sXmlInstanceDetails:Ljava/util/WeakHashMap;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/ThreadLocal;
    .registers 1

    .line 52
    sget-object v0, Landroid/content/res/XResources;->sIncludedLayouts:Ljava/lang/ThreadLocal;

    return-object v0
.end method

.method public static getFakeResId(Landroid/content/res/Resources;I)I
    .registers 2

    .line 1227
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/content/res/XResources;->getFakeResId(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getFakeResId(Ljava/lang/String;)I
    .registers 2

    .line 1212
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    const v0, 0xffffff

    and-int/2addr p0, v0

    const/high16 v0, 0x7e000000

    or-int/2addr p0, v0

    return p0
.end method

.method private static getPackageName(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    if-nez p0, :cond_5

    const-string p0, "android"

    return-object p0

    .line 149
    :cond_5
    sget-object v0, Landroid/content/res/XResources;->sResDirPackageNames:Ljava/util/HashMap;

    monitor-enter v0

    .line 150
    :try_start_8
    sget-object v1, Landroid/content/res/XResources;->sResDirPackageNames:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 151
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_8 .. :try_end_11} :catchall_74

    if-eqz v1, :cond_14

    return-object v1

    .line 170
    :cond_14
    :try_start_14
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/content/pm/PackageParser;->parsePackageLite(Ljava/io/File;I)Landroid/content/pm/PackageParser$PackageLite;

    move-result-object v0
    :try_end_1e
    .catch Landroid/content/pm/PackageParser$PackageParserException; {:try_start_14 .. :try_end_1e} :catch_5c

    if-eqz v0, :cond_45

    .line 175
    iget-object v1, v0, Landroid/content/pm/PackageParser$PackageLite;->packageName:Ljava/lang/String;

    if-eqz v1, :cond_45

    const-string v1, "PineXposed"

    .line 176
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Package name for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " had to be retrieved via parser"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    iget-object v0, v0, Landroid/content/pm/PackageParser$PackageLite;->packageName:Ljava/lang/String;

    .line 178
    invoke-static {v0, p0}, Landroid/content/res/XResources;->setPackageNameForResDir(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 182
    :cond_45
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not determine package name for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_5c
    move-exception v0

    .line 172
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Could not determine package name for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catchall_74
    move-exception p0

    .line 151
    :try_start_75
    monitor-exit v0
    :try_end_76
    .catchall {:try_start_75 .. :try_end_76} :catchall_74

    throw p0
.end method

.method public static getPackageNameDuringConstruction()Ljava/lang/String;
    .registers 2

    .line 198
    sget-object v0, Landroid/content/res/XResources;->sLatestResKey:Ljava/lang/ThreadLocal;

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_17

    const-string v1, "mResDir"

    .line 201
    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 202
    invoke-static {v0}, Landroid/content/res/XResources;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 199
    :cond_17
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This method can only be called during getTopLevelResources()"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getResourceNames(I)Landroid/content/res/XResources$ResourceNames;
    .registers 9

    .line 309
    new-instance v6, Landroid/content/res/XResources$ResourceNames;

    .line 311
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getResourcePackageName(I)Ljava/lang/String;

    move-result-object v2

    .line 312
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getResourceTypeName(I)Ljava/lang/String;

    move-result-object v3

    .line 313
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    move-object v0, v6

    move v1, p1

    invoke-direct/range {v0 .. v5}, Landroid/content/res/XResources$ResourceNames;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/XResources$1;)V

    return-object v6
.end method

.method private static getSystemResourceNames(I)Landroid/content/res/XResources$ResourceNames;
    .registers 9

    .line 317
    invoke-static {}, Landroid/content/res/XResources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    .line 318
    new-instance v7, Landroid/content/res/XResources$ResourceNames;

    .line 320
    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getResourcePackageName(I)Ljava/lang/String;

    move-result-object v3

    .line 321
    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getResourceTypeName(I)Ljava/lang/String;

    move-result-object v4

    .line 322
    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    move-object v1, v7

    move v2, p0

    invoke-direct/range {v1 .. v6}, Landroid/content/res/XResources$ResourceNames;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/XResources$1;)V

    return-object v7
.end method

.method private static hookLayoutInternal(Ljava/lang/String;ILandroid/content/res/XResources$ResourceNames;Lde/robv/android/xposed/callbacks/XC_LayoutInflated;)Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;
    .registers 7

    if-eqz p1, :cond_41

    .line 1486
    sget-object v0, Landroid/content/res/XResources;->sLayoutCallbacks:Landroid/util/SparseArray;

    monitor-enter v0

    .line 1487
    :try_start_5
    sget-object v1, Landroid/content/res/XResources;->sLayoutCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/HashMap;

    if-nez v1, :cond_19

    .line 1489
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 1490
    sget-object v2, Landroid/content/res/XResources;->sLayoutCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v2, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1492
    :cond_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_5 .. :try_end_1a} :catchall_3e

    .line 1495
    monitor-enter v1

    .line 1496
    :try_start_1b
    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;

    if-nez v0, :cond_2b

    .line 1498
    new-instance v0, Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;

    invoke-direct {v0}, Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;-><init>()V

    .line 1499
    invoke-virtual {v1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1501
    :cond_2b
    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_1b .. :try_end_2c} :catchall_3b

    .line 1503
    invoke-virtual {v0, p3}, Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;->add(Ljava/lang/Object;)Z

    .line 1505
    invoke-static {p0, p2}, Landroid/content/res/XResources;->putResourceNames(Ljava/lang/String;Landroid/content/res/XResources$ResourceNames;)V

    .line 1507
    new-instance p2, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p2, p3, p0, p1}, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;-><init>(Lde/robv/android/xposed/callbacks/XC_LayoutInflated;Ljava/lang/String;I)V

    return-object p2

    :catchall_3b
    move-exception p0

    .line 1501
    :try_start_3c
    monitor-exit v1
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_3b

    throw p0

    :catchall_3e
    move-exception p0

    .line 1492
    :try_start_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_3e

    throw p0

    .line 1483
    :cond_41
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "id 0 is not an allowed resource identifier"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static hookSystemWideLayout(ILde/robv/android/xposed/callbacks/XC_LayoutInflated;)Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;
    .registers 4

    const/high16 v0, 0x7f000000

    if-ge p0, v0, :cond_e

    const/4 v0, 0x0

    .line 1433
    invoke-static {p0}, Landroid/content/res/XResources;->getSystemResourceNames(I)Landroid/content/res/XResources$ResourceNames;

    move-result-object v1

    invoke-static {v0, p0, v1, p1}, Landroid/content/res/XResources;->hookLayoutInternal(Ljava/lang/String;ILandroid/content/res/XResources$ResourceNames;Lde/robv/android/xposed/callbacks/XC_LayoutInflated;)Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;

    move-result-object p0

    return-object p0

    .line 1432
    :cond_e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ids >= 0x7f000000 are app specific and cannot be set for the framework"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static hookSystemWideLayout(Ljava/lang/String;Lde/robv/android/xposed/callbacks/XC_LayoutInflated;)Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1449
    invoke-static {}, Landroid/content/res/XResources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_10

    .line 1452
    invoke-static {v0, p1}, Landroid/content/res/XResources;->hookSystemWideLayout(ILde/robv/android/xposed/callbacks/XC_LayoutInflated;)Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;

    move-result-object p0

    return-object p0

    .line 1451
    :cond_10
    new-instance p1, Landroid/content/res/Resources$NotFoundException;

    invoke-direct {p1, p0}, Landroid/content/res/Resources$NotFoundException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static hookSystemWideLayout(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lde/robv/android/xposed/callbacks/XC_LayoutInflated;)Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;
    .registers 5

    .line 1475
    invoke-static {}, Landroid/content/res/XResources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2, p1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_f

    .line 1478
    invoke-static {v0, p3}, Landroid/content/res/XResources;->hookSystemWideLayout(ILde/robv/android/xposed/callbacks/XC_LayoutInflated;)Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;

    move-result-object p0

    return-object p0

    .line 1477
    :cond_f
    new-instance p3, Landroid/content/res/Resources$NotFoundException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ":"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p3, p0}, Landroid/content/res/Resources$NotFoundException;-><init>(Ljava/lang/String;)V

    throw p3
.end method

.method public static init(Ljava/lang/ThreadLocal;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 207
    sput-object p0, Landroid/content/res/XResources;->sLatestResKey:Ljava/lang/ThreadLocal;

    .line 209
    const-class p0, Landroid/view/LayoutInflater;

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    const-class v2, Lorg/xmlpull/v1/XmlPullParser;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-class v2, Landroid/view/ViewGroup;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x2

    aput-object v2, v1, v5

    new-instance v2, Landroid/content/res/XResources$2;

    invoke-direct {v2}, Landroid/content/res/XResources$2;-><init>()V

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "inflate"

    invoke-static {p0, v2, v1}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 230
    new-instance p0, Landroid/content/res/XResources$3;

    invoke-direct {p0}, Landroid/content/res/XResources$3;-><init>()V

    .line 270
    const-class v1, Landroid/view/LayoutInflater;

    const/4 v2, 0x5

    new-array v2, v2, [Ljava/lang/Object;

    const-class v7, Lorg/xmlpull/v1/XmlPullParser;

    aput-object v7, v2, v3

    const-class v3, Landroid/content/Context;

    aput-object v3, v2, v4

    const-class v3, Landroid/view/View;

    aput-object v3, v2, v5

    const-class v3, Landroid/util/AttributeSet;

    aput-object v3, v2, v6

    aput-object p0, v2, v0

    const-string p0, "parseInclude"

    invoke-static {v1, p0, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    return-void
.end method

.method private static isXmlCached(Landroid/content/res/Resources;I)Z
    .registers 6

    const-string v0, "mResourcesImpl"

    .line 1139
    invoke-static {p0, v0}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "mCachedXmlBlockCookies"

    invoke-static {p0, v0}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    check-cast p0, [I

    .line 1141
    monitor-enter p0

    .line 1142
    :try_start_11
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_14
    if-ge v2, v0, :cond_20

    aget v3, p0, v2

    if-ne v3, p1, :cond_1d

    .line 1144
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :cond_1d
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 1146
    :cond_20
    monitor-exit p0

    return v1

    :catchall_22
    move-exception p1

    monitor-exit p0
    :try_end_24
    .catchall {:try_start_11 .. :try_end_24} :catchall_22

    throw p1
.end method

.method private static putResourceNames(Ljava/lang/String;Landroid/content/res/XResources$ResourceNames;)V
    .registers 6

    .line 326
    iget v0, p1, Landroid/content/res/XResources$ResourceNames;->id:I

    .line 327
    sget-object v1, Landroid/content/res/XResources;->sResourceNames:Landroid/util/SparseArray;

    monitor-enter v1

    .line 328
    :try_start_5
    sget-object v2, Landroid/content/res/XResources;->sResourceNames:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/HashMap;

    if-nez v2, :cond_19

    .line 330
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 331
    sget-object v3, Landroid/content/res/XResources;->sResourceNames:Landroid/util/SparseArray;

    invoke-virtual {v3, v0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 333
    :cond_19
    monitor-enter v2
    :try_end_1a
    .catchall {:try_start_5 .. :try_end_1a} :catchall_23

    .line 334
    :try_start_1a
    invoke-virtual {v2, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 335
    monitor-exit v2
    :try_end_1e
    .catchall {:try_start_1a .. :try_end_1e} :catchall_20

    .line 336
    :try_start_1e
    monitor-exit v1
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_23

    return-void

    :catchall_20
    move-exception p0

    .line 335
    :try_start_21
    monitor-exit v2
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_20

    :try_start_22
    throw p0

    :catchall_23
    move-exception p0

    .line 336
    monitor-exit v1
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_23

    throw p0
.end method

.method private static native rewriteXmlReferencesNative(JLandroid/content/res/XResources;Landroid/content/res/Resources;)V
.end method

.method public static setPackageNameForResDir(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 132
    sget-object v0, Landroid/content/res/XResources;->sResDirPackageNames:Ljava/util/HashMap;

    monitor-enter v0

    .line 133
    :try_start_3
    sget-object v1, Landroid/content/res/XResources;->sResDirPackageNames:Ljava/util/HashMap;

    invoke-virtual {v1, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method

.method private static setReplacement(ILjava/lang/Object;Landroid/content/res/XResources;)V
    .registers 9

    if-eqz p2, :cond_5

    .line 571
    iget-object v0, p2, Landroid/content/res/XResources;->mResDir:Ljava/lang/String;

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    if-eqz p0, :cond_7e

    const/high16 v1, 0x7f000000

    if-nez v0, :cond_17

    if-ge p0, v1, :cond_f

    goto :goto_17

    .line 575
    :cond_f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ids >= 0x7f000000 are app specific and cannot be set for the framework"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 577
    :cond_17
    :goto_17
    instance-of v2, p1, Landroid/graphics/drawable/Drawable;

    if-nez v2, :cond_76

    const/4 v2, 0x1

    const/high16 v3, 0x70000

    if-ge p0, v1, :cond_3c

    and-int p2, p0, v3

    shr-int/lit8 p2, p2, 0xb

    and-int/lit16 v1, p0, 0xf8

    shr-int/lit8 v1, v1, 0x3

    or-int/2addr p2, v1

    .line 583
    sget-object v1, Landroid/content/res/XResources;->sSystemReplacementsCache:[B

    monitor-enter v1

    .line 584
    :try_start_2c
    sget-object v3, Landroid/content/res/XResources;->sSystemReplacementsCache:[B

    aget-byte v4, v3, p2

    and-int/lit8 v5, p0, 0x7

    shl-int/2addr v2, v5

    or-int/2addr v2, v4

    int-to-byte v2, v2

    aput-byte v2, v3, p2

    .line 585
    monitor-exit v1

    goto :goto_54

    :catchall_39
    move-exception p0

    monitor-exit v1
    :try_end_3b
    .catchall {:try_start_2c .. :try_end_3b} :catchall_39

    throw p0

    :cond_3c
    and-int v1, p0, v3

    shr-int/lit8 v1, v1, 0xc

    and-int/lit8 v3, p0, 0x78

    shr-int/lit8 v3, v3, 0x3

    or-int/2addr v1, v3

    .line 588
    iget-object v3, p2, Landroid/content/res/XResources;->mReplacementsCache:[B

    monitor-enter v3

    .line 589
    :try_start_48
    iget-object p2, p2, Landroid/content/res/XResources;->mReplacementsCache:[B

    aget-byte v4, p2, v1

    and-int/lit8 v5, p0, 0x7

    shl-int/2addr v2, v5

    or-int/2addr v2, v4

    int-to-byte v2, v2

    aput-byte v2, p2, v1

    .line 590
    monitor-exit v3
    :try_end_54
    .catchall {:try_start_48 .. :try_end_54} :catchall_73

    .line 593
    :goto_54
    sget-object p2, Landroid/content/res/XResources;->sReplacements:Landroid/util/SparseArray;

    monitor-enter p2

    .line 594
    :try_start_57
    sget-object v1, Landroid/content/res/XResources;->sReplacements:Landroid/util/SparseArray;

    invoke-virtual {v1, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/HashMap;

    if-nez v1, :cond_6b

    .line 596
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 597
    sget-object v2, Landroid/content/res/XResources;->sReplacements:Landroid/util/SparseArray;

    invoke-virtual {v2, p0, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 599
    :cond_6b
    invoke-virtual {v1, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 600
    monitor-exit p2

    return-void

    :catchall_70
    move-exception p0

    monitor-exit p2
    :try_end_72
    .catchall {:try_start_57 .. :try_end_72} :catchall_70

    throw p0

    :catchall_73
    move-exception p0

    .line 590
    :try_start_74
    monitor-exit v3
    :try_end_75
    .catchall {:try_start_74 .. :try_end_75} :catchall_73

    throw p0

    .line 578
    :cond_76
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Drawable replacements are deprecated since Xposed 2.1. Use DrawableLoader instead."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 573
    :cond_7e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "id 0 is not an allowed resource identifier"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static setSystemWideReplacement(ILjava/lang/Object;)V
    .registers 3

    const/4 v0, 0x0

    .line 523
    invoke-static {p0, p1, v0}, Landroid/content/res/XResources;->setReplacement(ILjava/lang/Object;Landroid/content/res/XResources;)V

    return-void
.end method

.method public static setSystemWideReplacement(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 538
    invoke-static {}, Landroid/content/res/XResources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_f

    .line 541
    invoke-static {v0, p1, v1}, Landroid/content/res/XResources;->setReplacement(ILjava/lang/Object;Landroid/content/res/XResources;)V

    return-void

    .line 540
    :cond_f
    new-instance p1, Landroid/content/res/Resources$NotFoundException;

    invoke-direct {p1, p0}, Landroid/content/res/Resources$NotFoundException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static setSystemWideReplacement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    .line 564
    invoke-static {}, Landroid/content/res/XResources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2, p1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_f

    const/4 p0, 0x0

    .line 567
    invoke-static {v0, p3, p0}, Landroid/content/res/XResources;->setReplacement(ILjava/lang/Object;Landroid/content/res/XResources;)V

    return-void

    .line 566
    :cond_f
    new-instance p3, Landroid/content/res/Resources$NotFoundException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ":"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p3, p0}, Landroid/content/res/Resources$NotFoundException;-><init>(Ljava/lang/String;)V

    throw p3
.end method

.method private static translateAttrId(Ljava/lang/String;Landroid/content/res/XResources;)I
    .registers 4

    .line 1258
    iget-object v0, p1, Landroid/content/res/XResources;->mPackageName:Ljava/lang/String;

    :try_start_2
    const-string v1, "attr"

    .line 1261
    invoke-virtual {p1, p0, v1, v0}, Landroid/content/res/XResources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0
    :try_end_8
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_2 .. :try_end_8} :catch_9

    goto :goto_23

    .line 1263
    :catch_9
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Attribute "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " not found in original resources"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    const/4 p0, 0x0

    :goto_23
    return p0
.end method

.method private static translateResId(ILandroid/content/res/XResources;Landroid/content/res/Resources;)I
    .registers 10

    .line 1163
    :try_start_0
    invoke-virtual {p2, p0}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v0

    .line 1164
    invoke-virtual {p2, p0}, Landroid/content/res/Resources;->getResourceTypeName(I)Ljava/lang/String;

    move-result-object v1

    .line 1165
    iget-object v2, p1, Landroid/content/res/XResources;->mPackageName:Ljava/lang/String;
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_66

    const/4 v3, 0x0

    .line 1169
    :try_start_b
    invoke-virtual {p1, v0, v1, v2}, Landroid/content/res/XResources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2
    :try_end_f
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_b .. :try_end_f} :catch_10
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_f} :catch_66

    goto :goto_11

    :catch_10
    const/4 v2, 0x0

    .line 1174
    :goto_11
    :try_start_11
    new-instance v4, Landroid/util/TypedValue;

    invoke-direct {v4}, Landroid/util/TypedValue;-><init>()V

    .line 1175
    invoke-virtual {p2, p0, v4, v3}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    .line 1178
    iget v5, v4, Landroid/util/TypedValue;->type:I

    const/16 v6, 0x12

    if-ne v5, v6, :cond_23

    iget v4, v4, Landroid/util/TypedValue;->data:I
    :try_end_21
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_11 .. :try_end_21} :catch_25
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_21} :catch_66

    if-eqz v4, :cond_25

    :cond_23
    const/4 v4, 0x1

    goto :goto_26

    :catch_25
    :cond_25
    const/4 v4, 0x0

    :goto_26
    const-string v5, "id"

    if-nez v4, :cond_4f

    if-nez v2, :cond_4f

    .line 1181
    :try_start_2c
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4f

    .line 1182
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "/"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " is neither defined in module nor in original resources"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    return v3

    :cond_4f
    if-nez v2, :cond_55

    .line 1188
    invoke-static {p2, p0}, Landroid/content/res/XResources;->getFakeResId(Landroid/content/res/Resources;I)I

    move-result v2

    :cond_55
    if-eqz v4, :cond_65

    .line 1191
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_65

    .line 1192
    new-instance v0, Landroid/content/res/XResForwarder;

    invoke-direct {v0, p2, p0}, Landroid/content/res/XResForwarder;-><init>(Landroid/content/res/Resources;I)V

    invoke-virtual {p1, v2, v0}, Landroid/content/res/XResources;->setReplacement(ILjava/lang/Object;)V
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_65} :catch_66

    :cond_65
    return v2

    :catch_66
    move-exception p1

    .line 1196
    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/Throwable;)V

    return p0
.end method

.method public static unhookLayout(Ljava/lang/String;ILde/robv/android/xposed/callbacks/XC_LayoutInflated;)V
    .registers 5

    .line 1513
    sget-object v0, Landroid/content/res/XResources;->sLayoutCallbacks:Landroid/util/SparseArray;

    monitor-enter v0

    .line 1514
    :try_start_3
    sget-object v1, Landroid/content/res/XResources;->sLayoutCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/HashMap;

    if-nez p1, :cond_f

    .line 1516
    monitor-exit v0

    return-void

    .line 1517
    :cond_f
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_23

    .line 1520
    monitor-enter p1

    .line 1521
    :try_start_11
    invoke-virtual {p1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;

    if-nez p0, :cond_1b

    .line 1523
    monitor-exit p1

    return-void

    .line 1524
    :cond_1b
    monitor-exit p1
    :try_end_1c
    .catchall {:try_start_11 .. :try_end_1c} :catchall_20

    .line 1526
    invoke-virtual {p0, p2}, Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;->remove(Ljava/lang/Object;)Z

    return-void

    :catchall_20
    move-exception p0

    .line 1524
    :try_start_21
    monitor-exit p1
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_20

    throw p0

    :catchall_23
    move-exception p0

    .line 1517
    :try_start_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_23

    throw p0
.end method


# virtual methods
.method public addResource(Landroid/content/res/Resources;I)I
    .registers 6

    .line 1246
    invoke-static {p1, p2}, Landroid/content/res/XResources;->getFakeResId(Landroid/content/res/Resources;I)I

    move-result v0

    .line 1247
    sget-object v1, Landroid/content/res/XResources;->sReplacements:Landroid/util/SparseArray;

    monitor-enter v1

    .line 1248
    :try_start_7
    sget-object v2, Landroid/content/res/XResources;->sReplacements:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v2

    if-gez v2, :cond_17

    .line 1249
    new-instance v2, Landroid/content/res/XResForwarder;

    invoke-direct {v2, p1, p2}, Landroid/content/res/XResForwarder;-><init>(Landroid/content/res/Resources;I)V

    invoke-virtual {p0, v0, v2}, Landroid/content/res/XResources;->setReplacement(ILjava/lang/Object;)V

    .line 1250
    :cond_17
    monitor-exit v1

    return v0

    :catchall_19
    move-exception p1

    monitor-exit v1
    :try_end_1b
    .catchall {:try_start_7 .. :try_end_1b} :catchall_19

    throw p1
.end method

.method public getAnimation(I)Landroid/content/res/XmlResourceParser;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    .line 642
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v0

    .line 643
    instance-of v1, v0, Landroid/content/res/XResForwarder;

    if-eqz v1, :cond_26

    .line 644
    check-cast v0, Landroid/content/res/XResForwarder;

    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 645
    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getId()I

    move-result v0

    .line 647
    invoke-static {p1, v0}, Landroid/content/res/XResources;->isXmlCached(Landroid/content/res/Resources;I)Z

    move-result v1

    .line 648
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getAnimation(I)Landroid/content/res/XmlResourceParser;

    move-result-object v0

    if-nez v1, :cond_25

    const-string v1, "mParseState"

    .line 654
    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->getLongField(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v1

    .line 655
    invoke-static {v1, v2, p0, p1}, Landroid/content/res/XResources;->rewriteXmlReferencesNative(JLandroid/content/res/XResources;Landroid/content/res/Resources;)V

    :cond_25
    return-object v0

    .line 660
    :cond_26
    invoke-super {p0, p1}, Lxposed/dummy/XResourcesSuperClass;->getAnimation(I)Landroid/content/res/XmlResourceParser;

    move-result-object p1

    return-object p1
.end method

.method public getBoolean(I)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    .line 666
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v0

    .line 667
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_f

    .line 668
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    .line 669
    :cond_f
    instance-of v1, v0, Landroid/content/res/XResForwarder;

    if-eqz v1, :cond_22

    .line 670
    check-cast v0, Landroid/content/res/XResForwarder;

    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 671
    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getId()I

    move-result v0

    .line 672
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    return p1

    .line 674
    :cond_22
    invoke-super {p0, p1}, Lxposed/dummy/XResourcesSuperClass;->getBoolean(I)Z

    move-result p1

    return p1
.end method

.method public getColor(I)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    .line 680
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v0

    .line 681
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_f

    .line 682
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    .line 683
    :cond_f
    instance-of v1, v0, Landroid/content/res/XResForwarder;

    if-eqz v1, :cond_22

    .line 684
    check-cast v0, Landroid/content/res/XResForwarder;

    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 685
    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getId()I

    move-result v0

    .line 686
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    return p1

    .line 688
    :cond_22
    invoke-super {p0, p1}, Lxposed/dummy/XResourcesSuperClass;->getColor(I)I

    move-result p1

    return p1
.end method

.method public getColorStateList(I)Landroid/content/res/ColorStateList;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    .line 694
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v0

    .line 695
    instance-of v1, v0, Landroid/content/res/ColorStateList;

    if-eqz v1, :cond_b

    .line 696
    check-cast v0, Landroid/content/res/ColorStateList;

    return-object v0

    .line 697
    :cond_b
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_30

    .line 698
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 699
    sget-object v1, Landroid/content/res/XResources;->sColorStateListCache:Landroid/util/SparseArray;

    monitor-enter v1

    .line 700
    :try_start_18
    sget-object v0, Landroid/content/res/XResources;->sColorStateListCache:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/res/ColorStateList;

    if-nez v0, :cond_2b

    .line 702
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    .line 703
    sget-object v2, Landroid/content/res/XResources;->sColorStateListCache:Landroid/util/SparseArray;

    invoke-virtual {v2, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 705
    :cond_2b
    monitor-exit v1

    return-object v0

    :catchall_2d
    move-exception p1

    .line 706
    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_18 .. :try_end_2f} :catchall_2d

    throw p1

    .line 707
    :cond_30
    instance-of v1, v0, Landroid/content/res/XResForwarder;

    if-eqz v1, :cond_43

    .line 708
    check-cast v0, Landroid/content/res/XResForwarder;

    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 709
    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getId()I

    move-result v0

    .line 710
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1

    .line 712
    :cond_43
    invoke-super {p0, p1}, Lxposed/dummy/XResourcesSuperClass;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1
.end method

.method public getDimension(I)F
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    .line 718
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v0

    .line 719
    instance-of v1, v0, Landroid/content/res/XResources$DimensionReplacement;

    if-eqz v1, :cond_13

    .line 720
    check-cast v0, Landroid/content/res/XResources$DimensionReplacement;

    invoke-virtual {p0}, Landroid/content/res/XResources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/res/XResources$DimensionReplacement;->getDimension(Landroid/util/DisplayMetrics;)F

    move-result p1

    return p1

    .line 721
    :cond_13
    instance-of v1, v0, Landroid/content/res/XResForwarder;

    if-eqz v1, :cond_26

    .line 722
    check-cast v0, Landroid/content/res/XResForwarder;

    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 723
    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getId()I

    move-result v0

    .line 724
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    return p1

    .line 726
    :cond_26
    invoke-super {p0, p1}, Lxposed/dummy/XResourcesSuperClass;->getDimension(I)F

    move-result p1

    return p1
.end method

.method public getDimensionPixelOffset(I)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    .line 732
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v0

    .line 733
    instance-of v1, v0, Landroid/content/res/XResources$DimensionReplacement;

    if-eqz v1, :cond_13

    .line 734
    check-cast v0, Landroid/content/res/XResources$DimensionReplacement;

    invoke-virtual {p0}, Landroid/content/res/XResources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/res/XResources$DimensionReplacement;->getDimensionPixelOffset(Landroid/util/DisplayMetrics;)I

    move-result p1

    return p1

    .line 735
    :cond_13
    instance-of v1, v0, Landroid/content/res/XResForwarder;

    if-eqz v1, :cond_26

    .line 736
    check-cast v0, Landroid/content/res/XResForwarder;

    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 737
    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getId()I

    move-result v0

    .line 738
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    return p1

    .line 740
    :cond_26
    invoke-super {p0, p1}, Lxposed/dummy/XResourcesSuperClass;->getDimensionPixelOffset(I)I

    move-result p1

    return p1
.end method

.method public getDimensionPixelSize(I)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    .line 746
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v0

    .line 747
    instance-of v1, v0, Landroid/content/res/XResources$DimensionReplacement;

    if-eqz v1, :cond_13

    .line 748
    check-cast v0, Landroid/content/res/XResources$DimensionReplacement;

    invoke-virtual {p0}, Landroid/content/res/XResources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/res/XResources$DimensionReplacement;->getDimensionPixelSize(Landroid/util/DisplayMetrics;)I

    move-result p1

    return p1

    .line 749
    :cond_13
    instance-of v1, v0, Landroid/content/res/XResForwarder;

    if-eqz v1, :cond_26

    .line 750
    check-cast v0, Landroid/content/res/XResForwarder;

    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 751
    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getId()I

    move-result v0

    .line 752
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    return p1

    .line 754
    :cond_26
    invoke-super {p0, p1}, Lxposed/dummy/XResourcesSuperClass;->getDimensionPixelSize(I)I

    move-result p1

    return p1
.end method

.method public getDrawable(I)Landroid/graphics/drawable/Drawable;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    const-string v0, "getDrawable"

    .line 761
    :try_start_2
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->incrementMethodDepth(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4e

    .line 762
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v1

    .line 763
    instance-of v2, v1, Landroid/content/res/XResources$DrawableLoader;
    :try_end_f
    .catchall {:try_start_2 .. :try_end_f} :catchall_56

    if-eqz v2, :cond_22

    .line 765
    :try_start_11
    check-cast v1, Landroid/content/res/XResources$DrawableLoader;

    invoke-virtual {v1, p0, p1}, Landroid/content/res/XResources$DrawableLoader;->newDrawable(Landroid/content/res/XResources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1
    :try_end_17
    .catchall {:try_start_11 .. :try_end_17} :catchall_1d

    if-eqz v1, :cond_4e

    .line 779
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    return-object v1

    :catchall_1d
    move-exception v1

    .line 768
    :try_start_1e
    invoke-static {v1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/Throwable;)V

    goto :goto_4e

    .line 769
    :cond_22
    instance-of v2, v1, Ljava/lang/Integer;

    if-eqz v2, :cond_35

    .line 770
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p1, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    :try_end_31
    .catchall {:try_start_1e .. :try_end_31} :catchall_56

    .line 779
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    return-object p1

    .line 771
    :cond_35
    :try_start_35
    instance-of v2, v1, Landroid/content/res/XResForwarder;

    if-eqz v2, :cond_4e

    .line 772
    move-object p1, v1

    check-cast p1, Landroid/content/res/XResForwarder;

    invoke-virtual {p1}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 773
    check-cast v1, Landroid/content/res/XResForwarder;

    invoke-virtual {v1}, Landroid/content/res/XResForwarder;->getId()I

    move-result v1

    .line 774
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_4a
    .catchall {:try_start_35 .. :try_end_4a} :catchall_56

    .line 779
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    return-object p1

    .line 777
    :cond_4e
    :goto_4e
    :try_start_4e
    invoke-super {p0, p1}, Lxposed/dummy/XResourcesSuperClass;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_52
    .catchall {:try_start_4e .. :try_end_52} :catchall_56

    .line 779
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    return-object p1

    :catchall_56
    move-exception p1

    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    .line 780
    throw p1
.end method

.method public getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    const-string v0, "getDrawable"

    .line 787
    :try_start_2
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->incrementMethodDepth(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4e

    .line 788
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v1

    .line 789
    instance-of v2, v1, Landroid/content/res/XResources$DrawableLoader;
    :try_end_f
    .catchall {:try_start_2 .. :try_end_f} :catchall_56

    if-eqz v2, :cond_22

    .line 791
    :try_start_11
    check-cast v1, Landroid/content/res/XResources$DrawableLoader;

    invoke-virtual {v1, p0, p1}, Landroid/content/res/XResources$DrawableLoader;->newDrawable(Landroid/content/res/XResources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1
    :try_end_17
    .catchall {:try_start_11 .. :try_end_17} :catchall_1d

    if-eqz v1, :cond_4e

    .line 805
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    return-object v1

    :catchall_1d
    move-exception v1

    .line 794
    :try_start_1e
    invoke-static {v1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/Throwable;)V

    goto :goto_4e

    .line 795
    :cond_22
    instance-of v2, v1, Ljava/lang/Integer;

    if-eqz v2, :cond_35

    .line 796
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {p1, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    :try_end_31
    .catchall {:try_start_1e .. :try_end_31} :catchall_56

    .line 805
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    return-object p1

    .line 797
    :cond_35
    :try_start_35
    instance-of v2, v1, Landroid/content/res/XResForwarder;

    if-eqz v2, :cond_4e

    .line 798
    move-object p1, v1

    check-cast p1, Landroid/content/res/XResForwarder;

    invoke-virtual {p1}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 799
    check-cast v1, Landroid/content/res/XResForwarder;

    invoke-virtual {v1}, Landroid/content/res/XResForwarder;->getId()I

    move-result p2

    .line 800
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_4a
    .catchall {:try_start_35 .. :try_end_4a} :catchall_56

    .line 805
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    return-object p1

    .line 803
    :cond_4e
    :goto_4e
    :try_start_4e
    invoke-super {p0, p1, p2}, Lxposed/dummy/XResourcesSuperClass;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_52
    .catchall {:try_start_4e .. :try_end_52} :catchall_56

    .line 805
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    return-object p1

    :catchall_56
    move-exception p1

    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    .line 806
    throw p1
.end method

.method public getDrawableForDensity(II)Landroid/graphics/drawable/Drawable;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    const-string v0, "getDrawableForDensity"

    .line 840
    :try_start_2
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->incrementMethodDepth(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4e

    .line 841
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v1

    .line 842
    instance-of v2, v1, Landroid/content/res/XResources$DrawableLoader;
    :try_end_f
    .catchall {:try_start_2 .. :try_end_f} :catchall_56

    if-eqz v2, :cond_22

    .line 844
    :try_start_11
    check-cast v1, Landroid/content/res/XResources$DrawableLoader;

    invoke-virtual {v1, p0, p1, p2}, Landroid/content/res/XResources$DrawableLoader;->newDrawableForDensity(Landroid/content/res/XResources;II)Landroid/graphics/drawable/Drawable;

    move-result-object v1
    :try_end_17
    .catchall {:try_start_11 .. :try_end_17} :catchall_1d

    if-eqz v1, :cond_4e

    .line 858
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    return-object v1

    :catchall_1d
    move-exception v1

    .line 847
    :try_start_1e
    invoke-static {v1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/Throwable;)V

    goto :goto_4e

    .line 848
    :cond_22
    instance-of v2, v1, Ljava/lang/Integer;

    if-eqz v2, :cond_35

    .line 849
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {p1, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    :try_end_31
    .catchall {:try_start_1e .. :try_end_31} :catchall_56

    .line 858
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    return-object p1

    .line 850
    :cond_35
    :try_start_35
    instance-of v2, v1, Landroid/content/res/XResForwarder;

    if-eqz v2, :cond_4e

    .line 851
    move-object p1, v1

    check-cast p1, Landroid/content/res/XResForwarder;

    invoke-virtual {p1}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 852
    check-cast v1, Landroid/content/res/XResForwarder;

    invoke-virtual {v1}, Landroid/content/res/XResForwarder;->getId()I

    move-result v1

    .line 853
    invoke-virtual {p1, v1, p2}, Landroid/content/res/Resources;->getDrawableForDensity(II)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_4a
    .catchall {:try_start_35 .. :try_end_4a} :catchall_56

    .line 858
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    return-object p1

    .line 856
    :cond_4e
    :goto_4e
    :try_start_4e
    invoke-super {p0, p1, p2}, Lxposed/dummy/XResourcesSuperClass;->getDrawableForDensity(II)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_52
    .catchall {:try_start_4e .. :try_end_52} :catchall_56

    .line 858
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    return-object p1

    :catchall_56
    move-exception p1

    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    .line 859
    throw p1
.end method

.method public getDrawableForDensity(IILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    const-string v0, "getDrawableForDensity"

    .line 866
    :try_start_2
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->incrementMethodDepth(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4e

    .line 867
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v1

    .line 868
    instance-of v2, v1, Landroid/content/res/XResources$DrawableLoader;
    :try_end_f
    .catchall {:try_start_2 .. :try_end_f} :catchall_56

    if-eqz v2, :cond_22

    .line 870
    :try_start_11
    check-cast v1, Landroid/content/res/XResources$DrawableLoader;

    invoke-virtual {v1, p0, p1, p2}, Landroid/content/res/XResources$DrawableLoader;->newDrawableForDensity(Landroid/content/res/XResources;II)Landroid/graphics/drawable/Drawable;

    move-result-object v1
    :try_end_17
    .catchall {:try_start_11 .. :try_end_17} :catchall_1d

    if-eqz v1, :cond_4e

    .line 884
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    return-object v1

    :catchall_1d
    move-exception v1

    .line 873
    :try_start_1e
    invoke-static {v1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/Throwable;)V

    goto :goto_4e

    .line 874
    :cond_22
    instance-of v2, v1, Ljava/lang/Integer;

    if-eqz v2, :cond_35

    .line 875
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {p1, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    :try_end_31
    .catchall {:try_start_1e .. :try_end_31} :catchall_56

    .line 884
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    return-object p1

    .line 876
    :cond_35
    :try_start_35
    instance-of v2, v1, Landroid/content/res/XResForwarder;

    if-eqz v2, :cond_4e

    .line 877
    move-object p1, v1

    check-cast p1, Landroid/content/res/XResForwarder;

    invoke-virtual {p1}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 878
    check-cast v1, Landroid/content/res/XResForwarder;

    invoke-virtual {v1}, Landroid/content/res/XResForwarder;->getId()I

    move-result p3

    .line 879
    invoke-virtual {p1, p3, p2}, Landroid/content/res/Resources;->getDrawableForDensity(II)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_4a
    .catchall {:try_start_35 .. :try_end_4a} :catchall_56

    .line 884
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    return-object p1

    .line 882
    :cond_4e
    :goto_4e
    :try_start_4e
    invoke-super {p0, p1, p2, p3}, Lxposed/dummy/XResourcesSuperClass;->getDrawableForDensity(IILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_52
    .catchall {:try_start_4e .. :try_end_52} :catchall_56

    .line 884
    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    return-object p1

    :catchall_56
    move-exception p1

    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->decrementMethodDepth(Ljava/lang/String;)I

    .line 885
    throw p1
.end method

.method public getFraction(III)F
    .registers 6

    .line 918
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v0

    .line 919
    instance-of v1, v0, Landroid/content/res/XResForwarder;

    if-eqz v1, :cond_17

    .line 920
    check-cast v0, Landroid/content/res/XResForwarder;

    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 921
    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getId()I

    move-result v0

    .line 922
    invoke-virtual {p1, v0, p2, p3}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p1

    return p1

    .line 924
    :cond_17
    invoke-super {p0, p1, p2, p3}, Lxposed/dummy/XResourcesSuperClass;->getFraction(III)F

    move-result p1

    return p1
.end method

.method public getIntArray(I)[I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    .line 944
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v0

    .line 945
    instance-of v1, v0, [I

    if-eqz v1, :cond_d

    .line 946
    check-cast v0, [I

    check-cast v0, [I

    return-object v0

    .line 947
    :cond_d
    instance-of v1, v0, Landroid/content/res/XResForwarder;

    if-eqz v1, :cond_20

    .line 948
    check-cast v0, Landroid/content/res/XResForwarder;

    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 949
    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getId()I

    move-result v0

    .line 950
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p1

    return-object p1

    .line 952
    :cond_20
    invoke-super {p0, p1}, Lxposed/dummy/XResourcesSuperClass;->getIntArray(I)[I

    move-result-object p1

    return-object p1
.end method

.method public getInteger(I)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    .line 930
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v0

    .line 931
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_f

    .line 932
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    .line 933
    :cond_f
    instance-of v1, v0, Landroid/content/res/XResForwarder;

    if-eqz v1, :cond_22

    .line 934
    check-cast v0, Landroid/content/res/XResForwarder;

    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 935
    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getId()I

    move-result v0

    .line 936
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    return p1

    .line 938
    :cond_22
    invoke-super {p0, p1}, Lxposed/dummy/XResourcesSuperClass;->getInteger(I)I

    move-result p1

    return p1
.end method

.method public getLayout(I)Landroid/content/res/XmlResourceParser;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    .line 959
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v0

    .line 960
    instance-of v1, v0, Landroid/content/res/XResForwarder;

    if-eqz v1, :cond_26

    .line 961
    check-cast v0, Landroid/content/res/XResForwarder;

    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 962
    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getId()I

    move-result v0

    .line 964
    invoke-static {v1, v0}, Landroid/content/res/XResources;->isXmlCached(Landroid/content/res/Resources;I)Z

    move-result v2

    .line 965
    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getLayout(I)Landroid/content/res/XmlResourceParser;

    move-result-object v0

    if-nez v2, :cond_2a

    const-string v2, "mParseState"

    .line 971
    invoke-static {v0, v2}, Lde/robv/android/xposed/XposedHelpers;->getLongField(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v2

    .line 972
    invoke-static {v2, v3, p0, v1}, Landroid/content/res/XResources;->rewriteXmlReferencesNative(JLandroid/content/res/XResources;Landroid/content/res/Resources;)V

    goto :goto_2a

    .line 975
    :cond_26
    invoke-super {p0, p1}, Lxposed/dummy/XResourcesSuperClass;->getLayout(I)Landroid/content/res/XmlResourceParser;

    move-result-object v0

    .line 980
    :cond_2a
    :goto_2a
    sget-object v1, Landroid/content/res/XResources;->sLayoutCallbacks:Landroid/util/SparseArray;

    monitor-enter v1

    .line 981
    :try_start_2d
    sget-object v2, Landroid/content/res/XResources;->sLayoutCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/HashMap;

    .line 982
    monitor-exit v1
    :try_end_36
    .catchall {:try_start_2d .. :try_end_36} :catchall_10a

    if-eqz v2, :cond_109

    .line 985
    monitor-enter v2

    .line 986
    :try_start_39
    iget-object v1, p0, Landroid/content/res/XResources;->mResDir:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;

    if-nez v1, :cond_4e

    .line 987
    iget-object v3, p0, Landroid/content/res/XResources;->mResDir:Ljava/lang/String;

    if-eqz v3, :cond_4e

    const/4 v1, 0x0

    .line 988
    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;

    :cond_4e
    move-object v7, v1

    .line 989
    monitor-exit v2
    :try_end_50
    .catchall {:try_start_39 .. :try_end_50} :catchall_106

    if-eqz v7, :cond_109

    const-string v1, "layout"

    const-string v2, "mTmpValue"

    .line 992
    invoke-static {p0, v2}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/TypedValue;

    const/4 v3, 0x1

    .line 993
    invoke-virtual {p0, p1, v2, v3}, Landroid/content/res/XResources;->getValue(ILandroid/util/TypedValue;Z)V

    .line 994
    iget v4, v2, Landroid/util/TypedValue;->type:I

    const/4 v5, 0x3

    if-ne v4, v5, :cond_9e

    .line 995
    iget-object v4, v2, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "/"

    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 996
    array-length v6, v4

    if-ne v6, v5, :cond_77

    .line 997
    aget-object v1, v4, v3

    goto :goto_bb

    .line 999
    :cond_77
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unexpected resource path \""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v2, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\" for resource id 0x"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1000
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 999
    invoke-static {v2}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    goto :goto_bb

    .line 1002
    :cond_9e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v3, Landroid/content/res/Resources$NotFoundException;

    const-string v4, "Could not find file name for resource id 0x"

    invoke-direct {v3, v4}, Landroid/content/res/Resources$NotFoundException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    :goto_bb
    move-object v6, v1

    .line 1005
    sget-object v1, Landroid/content/res/XResources;->sXmlInstanceDetails:Ljava/util/WeakHashMap;

    monitor-enter v1

    .line 1006
    :try_start_bf
    sget-object v2, Landroid/content/res/XResources;->sResourceNames:Landroid/util/SparseArray;

    monitor-enter v2
    :try_end_c2
    .catchall {:try_start_bf .. :try_end_c2} :catchall_103

    .line 1007
    :try_start_c2
    sget-object v3, Landroid/content/res/XResources;->sResourceNames:Landroid/util/SparseArray;

    invoke-virtual {v3, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/HashMap;

    if-eqz p1, :cond_fd

    .line 1009
    monitor-enter p1
    :try_end_cd
    .catchall {:try_start_c2 .. :try_end_cd} :catchall_100

    .line 1010
    :try_start_cd
    new-instance v9, Landroid/content/res/XResources$XMLInstanceDetails;

    iget-object v3, p0, Landroid/content/res/XResources;->mResDir:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Landroid/content/res/XResources$ResourceNames;

    const/4 v8, 0x0

    move-object v3, v9

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Landroid/content/res/XResources$XMLInstanceDetails;-><init>(Landroid/content/res/XResources;Landroid/content/res/XResources$ResourceNames;Ljava/lang/String;Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;Landroid/content/res/XResources$1;)V

    .line 1011
    sget-object v3, Landroid/content/res/XResources;->sXmlInstanceDetails:Ljava/util/WeakHashMap;

    invoke-virtual {v3, v0, v9}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1014
    sget-object v3, Landroid/content/res/XResources;->sIncludedLayouts:Ljava/lang/ThreadLocal;

    invoke-virtual {v3}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;

    if-eqz v3, :cond_f8

    const-string v4, "xmlInstanceDetails"

    .line 1016
    invoke-virtual {v3, v4, v9}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setObjectExtra(Ljava/lang/String;Ljava/lang/Object;)V

    .line 1017
    :cond_f8
    monitor-exit p1

    goto :goto_fd

    :catchall_fa
    move-exception v0

    monitor-exit p1
    :try_end_fc
    .catchall {:try_start_cd .. :try_end_fc} :catchall_fa

    :try_start_fc
    throw v0

    .line 1019
    :cond_fd
    :goto_fd
    monitor-exit v2
    :try_end_fe
    .catchall {:try_start_fc .. :try_end_fe} :catchall_100

    .line 1020
    :try_start_fe
    monitor-exit v1
    :try_end_ff
    .catchall {:try_start_fe .. :try_end_ff} :catchall_103

    goto :goto_109

    :catchall_100
    move-exception p1

    .line 1019
    :try_start_101
    monitor-exit v2
    :try_end_102
    .catchall {:try_start_101 .. :try_end_102} :catchall_100

    :try_start_102
    throw p1

    :catchall_103
    move-exception p1

    .line 1020
    monitor-exit v1
    :try_end_105
    .catchall {:try_start_102 .. :try_end_105} :catchall_103

    throw p1

    :catchall_106
    move-exception p1

    .line 989
    :try_start_107
    monitor-exit v2
    :try_end_108
    .catchall {:try_start_107 .. :try_end_108} :catchall_106

    throw p1

    :cond_109
    :goto_109
    return-object v0

    :catchall_10a
    move-exception p1

    .line 982
    :try_start_10b
    monitor-exit v1
    :try_end_10c
    .catchall {:try_start_10b .. :try_end_10c} :catchall_10a

    throw p1
.end method

.method public getMovie(I)Landroid/graphics/Movie;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    .line 1030
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v0

    .line 1031
    instance-of v1, v0, Landroid/content/res/XResForwarder;

    if-eqz v1, :cond_17

    .line 1032
    check-cast v0, Landroid/content/res/XResForwarder;

    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 1033
    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getId()I

    move-result v0

    .line 1034
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getMovie(I)Landroid/graphics/Movie;

    move-result-object p1

    return-object p1

    .line 1036
    :cond_17
    invoke-super {p0, p1}, Lxposed/dummy/XResourcesSuperClass;->getMovie(I)Landroid/graphics/Movie;

    move-result-object p1

    return-object p1
.end method

.method public getPackageName()Ljava/lang/String;
    .registers 2

    .line 141
    iget-object v0, p0, Landroid/content/res/XResources;->mPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public getQuantityText(II)Ljava/lang/CharSequence;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    .line 1042
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v0

    .line 1043
    instance-of v1, v0, Landroid/content/res/XResForwarder;

    if-eqz v1, :cond_17

    .line 1044
    check-cast v0, Landroid/content/res/XResForwarder;

    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 1045
    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getId()I

    move-result v0

    .line 1046
    invoke-virtual {p1, v0, p2}, Landroid/content/res/Resources;->getQuantityText(II)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1

    .line 1048
    :cond_17
    invoke-super {p0, p1, p2}, Lxposed/dummy/XResourcesSuperClass;->getQuantityText(II)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method getReplacement(I)Ljava/lang/Object;
    .registers 6

    const/4 v0, 0x0

    if-gtz p1, :cond_4

    return-object v0

    :cond_4
    const/high16 v1, 0x7f000000

    const/4 v2, 0x1

    const/high16 v3, 0x70000

    if-ge p1, v1, :cond_1f

    and-int v1, p1, v3

    shr-int/lit8 v1, v1, 0xb

    and-int/lit16 v3, p1, 0xf8

    shr-int/lit8 v3, v3, 0x3

    or-int/2addr v1, v3

    .line 615
    sget-object v3, Landroid/content/res/XResources;->sSystemReplacementsCache:[B

    aget-byte v1, v3, v1

    and-int/lit8 v3, p1, 0x7

    shl-int/2addr v2, v3

    and-int/2addr v1, v2

    if-nez v1, :cond_37

    return-object v0

    .line 617
    :cond_1f
    iget-object v1, p0, Landroid/content/res/XResources;->mResDir:Ljava/lang/String;

    if-eqz v1, :cond_37

    and-int v1, p1, v3

    shr-int/lit8 v1, v1, 0xc

    and-int/lit8 v3, p1, 0x78

    shr-int/lit8 v3, v3, 0x3

    or-int/2addr v1, v3

    .line 619
    iget-object v3, p0, Landroid/content/res/XResources;->mReplacementsCache:[B

    aget-byte v1, v3, v1

    and-int/lit8 v3, p1, 0x7

    shl-int/2addr v2, v3

    and-int/2addr v1, v2

    if-nez v1, :cond_37

    return-object v0

    .line 624
    :cond_37
    sget-object v1, Landroid/content/res/XResources;->sReplacements:Landroid/util/SparseArray;

    monitor-enter v1

    .line 625
    :try_start_3a
    sget-object v2, Landroid/content/res/XResources;->sReplacements:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/HashMap;

    .line 626
    monitor-exit v1
    :try_end_43
    .catchall {:try_start_3a .. :try_end_43} :catchall_5f

    if-nez p1, :cond_46

    return-object v0

    .line 631
    :cond_46
    monitor-enter p1

    .line 632
    :try_start_47
    iget-object v1, p0, Landroid/content/res/XResources;->mResDir:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_5a

    .line 633
    iget-object v2, p0, Landroid/content/res/XResources;->mResDir:Ljava/lang/String;

    if-nez v2, :cond_54

    goto :goto_5a

    .line 635
    :cond_54
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    monitor-exit p1

    return-object v0

    .line 634
    :cond_5a
    :goto_5a
    monitor-exit p1

    return-object v1

    :catchall_5c
    move-exception v0

    .line 636
    monitor-exit p1
    :try_end_5e
    .catchall {:try_start_47 .. :try_end_5e} :catchall_5c

    throw v0

    :catchall_5f
    move-exception p1

    .line 626
    :try_start_60
    monitor-exit v1
    :try_end_61
    .catchall {:try_start_60 .. :try_end_61} :catchall_5f

    throw p1
.end method

.method public getStringArray(I)[Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    .line 1057
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v0

    .line 1058
    instance-of v1, v0, [Ljava/lang/String;

    if-eqz v1, :cond_d

    .line 1059
    check-cast v0, [Ljava/lang/String;

    check-cast v0, [Ljava/lang/String;

    return-object v0

    .line 1060
    :cond_d
    instance-of v1, v0, Landroid/content/res/XResForwarder;

    if-eqz v1, :cond_20

    .line 1061
    check-cast v0, Landroid/content/res/XResForwarder;

    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 1062
    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getId()I

    move-result v0

    .line 1063
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1065
    :cond_20
    invoke-super {p0, p1}, Lxposed/dummy/XResourcesSuperClass;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getText(I)Ljava/lang/CharSequence;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    .line 1071
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v0

    .line 1072
    instance-of v1, v0, Ljava/lang/CharSequence;

    if-eqz v1, :cond_b

    .line 1073
    check-cast v0, Ljava/lang/CharSequence;

    return-object v0

    .line 1074
    :cond_b
    instance-of v1, v0, Landroid/content/res/XResForwarder;

    if-eqz v1, :cond_1e

    .line 1075
    check-cast v0, Landroid/content/res/XResForwarder;

    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 1076
    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getId()I

    move-result v0

    .line 1077
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1

    .line 1079
    :cond_1e
    invoke-super {p0, p1}, Lxposed/dummy/XResourcesSuperClass;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method public getText(ILjava/lang/CharSequence;)Ljava/lang/CharSequence;
    .registers 5

    .line 1088
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v0

    .line 1089
    instance-of v1, v0, Ljava/lang/CharSequence;

    if-eqz v1, :cond_b

    .line 1090
    check-cast v0, Ljava/lang/CharSequence;

    return-object v0

    .line 1091
    :cond_b
    instance-of v1, v0, Landroid/content/res/XResForwarder;

    if-eqz v1, :cond_1e

    .line 1092
    check-cast v0, Landroid/content/res/XResForwarder;

    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 1093
    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getId()I

    move-result v0

    .line 1094
    invoke-virtual {p1, v0, p2}, Landroid/content/res/Resources;->getText(ILjava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1

    .line 1096
    :cond_1e
    invoke-super {p0, p1, p2}, Lxposed/dummy/XResourcesSuperClass;->getText(ILjava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method public getTextArray(I)[Ljava/lang/CharSequence;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    .line 1102
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v0

    .line 1103
    instance-of v1, v0, [Ljava/lang/CharSequence;

    if-eqz v1, :cond_d

    .line 1104
    check-cast v0, [Ljava/lang/CharSequence;

    check-cast v0, [Ljava/lang/CharSequence;

    return-object v0

    .line 1105
    :cond_d
    instance-of v1, v0, Landroid/content/res/XResForwarder;

    if-eqz v1, :cond_20

    .line 1106
    check-cast v0, Landroid/content/res/XResForwarder;

    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 1107
    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getId()I

    move-result v0

    .line 1108
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getTextArray(I)[Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1

    .line 1110
    :cond_20
    invoke-super {p0, p1}, Lxposed/dummy/XResourcesSuperClass;->getTextArray(I)[Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method public getXml(I)Landroid/content/res/XmlResourceParser;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    .line 1116
    invoke-virtual {p0, p1}, Landroid/content/res/XResources;->getReplacement(I)Ljava/lang/Object;

    move-result-object v0

    .line 1117
    instance-of v1, v0, Landroid/content/res/XResForwarder;

    if-eqz v1, :cond_26

    .line 1118
    check-cast v0, Landroid/content/res/XResForwarder;

    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 1119
    invoke-virtual {v0}, Landroid/content/res/XResForwarder;->getId()I

    move-result v0

    .line 1121
    invoke-static {p1, v0}, Landroid/content/res/XResources;->isXmlCached(Landroid/content/res/Resources;I)Z

    move-result v1

    .line 1122
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v0

    if-nez v1, :cond_25

    const-string v1, "mParseState"

    .line 1128
    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->getLongField(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v1

    .line 1129
    invoke-static {v1, v2, p0, p1}, Landroid/content/res/XResources;->rewriteXmlReferencesNative(JLandroid/content/res/XResources;Landroid/content/res/Resources;)V

    :cond_25
    return-object v0

    .line 1134
    :cond_26
    invoke-super {p0, p1}, Lxposed/dummy/XResourcesSuperClass;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object p1

    return-object p1
.end method

.method public hookLayout(ILde/robv/android/xposed/callbacks/XC_LayoutInflated;)Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;
    .registers 5

    .line 1382
    iget-object v0, p0, Landroid/content/res/XResources;->mResDir:Ljava/lang/String;

    invoke-direct {p0, p1}, Landroid/content/res/XResources;->getResourceNames(I)Landroid/content/res/XResources$ResourceNames;

    move-result-object v1

    invoke-static {v0, p1, v1, p2}, Landroid/content/res/XResources;->hookLayoutInternal(Ljava/lang/String;ILandroid/content/res/XResources$ResourceNames;Lde/robv/android/xposed/callbacks/XC_LayoutInflated;)Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;

    move-result-object p1

    return-object p1
.end method

.method public hookLayout(Ljava/lang/String;Lde/robv/android/xposed/callbacks/XC_LayoutInflated;)Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 1397
    invoke-virtual {p0, p1, v0, v0}, Landroid/content/res/XResources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_c

    .line 1400
    invoke-virtual {p0, v0, p2}, Landroid/content/res/XResources;->hookLayout(ILde/robv/android/xposed/callbacks/XC_LayoutInflated;)Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;

    move-result-object p1

    return-object p1

    .line 1399
    :cond_c
    new-instance p2, Landroid/content/res/Resources$NotFoundException;

    invoke-direct {p2, p1}, Landroid/content/res/Resources$NotFoundException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public hookLayout(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lde/robv/android/xposed/callbacks/XC_LayoutInflated;)Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;
    .registers 6

    .line 1416
    invoke-virtual {p0, p3, p2, p1}, Landroid/content/res/XResources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_b

    .line 1419
    invoke-virtual {p0, v0, p4}, Landroid/content/res/XResources;->hookLayout(ILde/robv/android/xposed/callbacks/XC_LayoutInflated;)Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;

    move-result-object p1

    return-object p1

    .line 1418
    :cond_b
    new-instance p4, Landroid/content/res/Resources$NotFoundException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Landroid/content/res/Resources$NotFoundException;-><init>(Ljava/lang/String;)V

    throw p4
.end method

.method public initObject(Ljava/lang/String;)V
    .registers 5

    .line 86
    iget-boolean v0, p0, Landroid/content/res/XResources;->mIsObjectInited:Z

    if-nez v0, :cond_31

    .line 89
    iput-object p1, p0, Landroid/content/res/XResources;->mResDir:Ljava/lang/String;

    .line 90
    invoke-static {p1}, Landroid/content/res/XResources;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/content/res/XResources;->mPackageName:Ljava/lang/String;

    if-eqz p1, :cond_2d

    .line 93
    sget-object v0, Landroid/content/res/XResources;->sReplacementsCacheMap:Ljava/util/HashMap;

    monitor-enter v0

    .line 94
    :try_start_11
    sget-object v1, Landroid/content/res/XResources;->sReplacementsCacheMap:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    iput-object v1, p0, Landroid/content/res/XResources;->mReplacementsCache:[B

    if-nez v1, :cond_28

    const/16 v1, 0x80

    new-array v1, v1, [B

    .line 96
    iput-object v1, p0, Landroid/content/res/XResources;->mReplacementsCache:[B

    .line 97
    sget-object v2, Landroid/content/res/XResources;->sReplacementsCacheMap:Ljava/util/HashMap;

    invoke-virtual {v2, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    :cond_28
    monitor-exit v0

    goto :goto_2d

    :catchall_2a
    move-exception p1

    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_11 .. :try_end_2c} :catchall_2a

    throw p1

    :cond_2d
    :goto_2d
    const/4 p1, 0x1

    .line 102
    iput-boolean p1, p0, Landroid/content/res/XResources;->mIsObjectInited:Z

    return-void

    .line 87
    :cond_31
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Object has already been initialized"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public isFirstLoad()Z
    .registers 7

    .line 107
    sget-object v0, Landroid/content/res/XResources;->sReplacements:Landroid/util/SparseArray;

    monitor-enter v0

    .line 108
    :try_start_3
    iget-object v1, p0, Landroid/content/res/XResources;->mResDir:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 109
    monitor-exit v0

    return v2

    .line 111
    :cond_a
    new-instance v1, Ljava/io/File;

    iget-object v3, p0, Landroid/content/res/XResources;->mResDir:Ljava/lang/String;

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 112
    sget-object v3, Landroid/content/res/XResources;->sResDirLastModified:Ljava/util/HashMap;

    iget-object v4, p0, Landroid/content/res/XResources;->mResDir:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    .line 113
    invoke-virtual {v1, v3}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b

    .line 114
    monitor-exit v0

    return v2

    .line 116
    :cond_2b
    sget-object v4, Landroid/content/res/XResources;->sResDirLastModified:Ljava/util/HashMap;

    iget-object v5, p0, Landroid/content/res/XResources;->mResDir:Ljava/lang/String;

    invoke-virtual {v4, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    if-nez v3, :cond_37

    .line 119
    monitor-exit v0

    return v1

    :cond_37
    const/4 v3, 0x0

    .line 122
    :goto_38
    sget-object v4, Landroid/content/res/XResources;->sReplacements:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_50

    .line 123
    sget-object v4, Landroid/content/res/XResources;->sReplacements:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/HashMap;

    iget-object v5, p0, Landroid/content/res/XResources;->mResDir:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_38

    .line 125
    :cond_50
    iget-object v3, p0, Landroid/content/res/XResources;->mReplacementsCache:[B

    invoke-static {v3, v2}, Ljava/util/Arrays;->fill([BB)V

    .line 126
    monitor-exit v0

    return v1

    :catchall_57
    move-exception v1

    .line 127
    monitor-exit v0
    :try_end_59
    .catchall {:try_start_3 .. :try_end_59} :catchall_57

    throw v1
.end method

.method public setReplacement(ILjava/lang/Object;)V
    .registers 3

    .line 350
    invoke-static {p1, p2, p0}, Landroid/content/res/XResources;->setReplacement(ILjava/lang/Object;Landroid/content/res/XResources;)V

    return-void
.end method

.method public setReplacement(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 364
    invoke-virtual {p0, p1, v0, v0}, Landroid/content/res/XResources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_b

    .line 367
    invoke-static {v0, p2, p0}, Landroid/content/res/XResources;->setReplacement(ILjava/lang/Object;Landroid/content/res/XResources;)V

    return-void

    .line 366
    :cond_b
    new-instance p2, Landroid/content/res/Resources$NotFoundException;

    invoke-direct {p2, p1}, Landroid/content/res/Resources$NotFoundException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public setReplacement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6

    .line 509
    invoke-virtual {p0, p3, p2, p1}, Landroid/content/res/XResources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_a

    .line 512
    invoke-static {v0, p4, p0}, Landroid/content/res/XResources;->setReplacement(ILjava/lang/Object;Landroid/content/res/XResources;)V

    return-void

    .line 511
    :cond_a
    new-instance p4, Landroid/content/res/Resources$NotFoundException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Landroid/content/res/Resources$NotFoundException;-><init>(Ljava/lang/String;)V

    throw p4
.end method

###### Class android.content.res.XResources.AnonymousClass1 (android.content.res.XResources$1)
.class final Landroid/content/res/XResources$1;
.super Ljava/lang/ThreadLocal;
.source "XResources.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/content/res/XResources;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/ThreadLocal<",
        "Ljava/util/LinkedList<",
        "Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;",
        ">;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 65
    invoke-direct {p0}, Ljava/lang/ThreadLocal;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic initialValue()Ljava/lang/Object;
    .registers 2

    .line 65
    invoke-virtual {p0}, Landroid/content/res/XResources$1;->initialValue()Ljava/util/LinkedList;

    move-result-object v0

    return-object v0
.end method

.method protected initialValue()Ljava/util/LinkedList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/LinkedList<",
            "Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;",
            ">;"
        }
    .end annotation

    .line 68
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    return-object v0
.end method

###### Class android.content.res.XResources.AnonymousClass2 (android.content.res.XResources$2)
.class final Landroid/content/res/XResources$2;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "XResources.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/content/res/XResources;->init(Ljava/lang/ThreadLocal;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 209
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 212
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->hasThrowable()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 216
    :cond_7
    invoke-static {}, Landroid/content/res/XResources;->access$000()Ljava/util/WeakHashMap;

    move-result-object v0

    monitor-enter v0

    .line 217
    :try_start_c
    invoke-static {}, Landroid/content/res/XResources;->access$000()Ljava/util/WeakHashMap;

    move-result-object v1

    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/res/XResources$XMLInstanceDetails;

    .line 218
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_c .. :try_end_1c} :catchall_3d

    if-eqz v1, :cond_3c

    .line 220
    new-instance v0, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$LayoutInflatedParam;

    iget-object v2, v1, Landroid/content/res/XResources$XMLInstanceDetails;->callbacks:Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;

    invoke-direct {v0, v2}, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$LayoutInflatedParam;-><init>(Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;)V

    .line 221
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    iput-object p1, v0, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$LayoutInflatedParam;->view:Landroid/view/View;

    .line 222
    iget-object p1, v1, Landroid/content/res/XResources$XMLInstanceDetails;->resNames:Landroid/content/res/XResources$ResourceNames;

    iput-object p1, v0, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$LayoutInflatedParam;->resNames:Landroid/content/res/XResources$ResourceNames;

    .line 223
    iget-object p1, v1, Landroid/content/res/XResources$XMLInstanceDetails;->variant:Ljava/lang/String;

    iput-object p1, v0, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$LayoutInflatedParam;->variant:Ljava/lang/String;

    .line 224
    iget-object p1, v1, Landroid/content/res/XResources$XMLInstanceDetails;->res:Landroid/content/res/XResources;

    iput-object p1, v0, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$LayoutInflatedParam;->res:Landroid/content/res/XResources;

    .line 225
    invoke-static {v0}, Lde/robv/android/xposed/callbacks/XCallback;->callAll(Lde/robv/android/xposed/callbacks/XCallback$Param;)V

    :cond_3c
    return-void

    :catchall_3d
    move-exception p1

    .line 218
    :try_start_3e
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_3d

    throw p1
.end method

###### Class android.content.res.XResources.AnonymousClass3 (android.content.res.XResources$3)
.class final Landroid/content/res/XResources$3;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "XResources.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/content/res/XResources;->init(Ljava/lang/ThreadLocal;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 230
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 238
    invoke-static {}, Landroid/content/res/XResources;->access$100()Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->pop()Ljava/lang/Object;

    .line 240
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->hasThrowable()Z

    move-result v0

    if-eqz v0, :cond_14

    return-void

    :cond_14
    const-string v0, "xmlInstanceDetails"

    .line 244
    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getObjectExtra(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/res/XResources$XMLInstanceDetails;

    if-eqz v0, :cond_47

    .line 246
    new-instance v1, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$LayoutInflatedParam;

    iget-object v2, v0, Landroid/content/res/XResources$XMLInstanceDetails;->callbacks:Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;

    invoke-direct {v1, v2}, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$LayoutInflatedParam;-><init>(Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;)V

    .line 249
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v2, 0x2

    aget-object p1, p1, v2

    check-cast p1, Landroid/view/ViewGroup;

    .line 250
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, v1, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$LayoutInflatedParam;->view:Landroid/view/View;

    .line 251
    iget-object p1, v0, Landroid/content/res/XResources$XMLInstanceDetails;->resNames:Landroid/content/res/XResources$ResourceNames;

    iput-object p1, v1, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$LayoutInflatedParam;->resNames:Landroid/content/res/XResources$ResourceNames;

    .line 252
    iget-object p1, v0, Landroid/content/res/XResources$XMLInstanceDetails;->variant:Ljava/lang/String;

    iput-object p1, v1, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$LayoutInflatedParam;->variant:Ljava/lang/String;

    .line 253
    iget-object p1, v0, Landroid/content/res/XResources$XMLInstanceDetails;->res:Landroid/content/res/XResources;

    iput-object p1, v1, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$LayoutInflatedParam;->res:Landroid/content/res/XResources;

    .line 254
    invoke-static {v1}, Lde/robv/android/xposed/callbacks/XCallback;->callAll(Lde/robv/android/xposed/callbacks/XCallback$Param;)V

    :cond_47
    return-void
.end method

.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 233
    invoke-static {}, Landroid/content/res/XResources;->access$100()Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->push(Ljava/lang/Object;)V

    return-void
.end method

###### Class android.content.res.XResources.DimensionReplacement (android.content.res.XResources$DimensionReplacement)
.class public Landroid/content/res/XResources$DimensionReplacement;
.super Ljava/lang/Object;
.source "XResources.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/content/res/XResources;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DimensionReplacement"
.end annotation


# instance fields
.field private final mUnit:I

.field private final mValue:F


# direct methods
.method public constructor <init>(FI)V
    .registers 3

    .line 1331
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1332
    iput p1, p0, Landroid/content/res/XResources$DimensionReplacement;->mValue:F

    .line 1333
    iput p2, p0, Landroid/content/res/XResources$DimensionReplacement;->mUnit:I

    return-void
.end method


# virtual methods
.method public getDimension(Landroid/util/DisplayMetrics;)F
    .registers 4

    .line 1338
    iget v0, p0, Landroid/content/res/XResources$DimensionReplacement;->mUnit:I

    iget v1, p0, Landroid/content/res/XResources$DimensionReplacement;->mValue:F

    invoke-static {v0, v1, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method

.method public getDimensionPixelOffset(Landroid/util/DisplayMetrics;)I
    .registers 4

    .line 1343
    iget v0, p0, Landroid/content/res/XResources$DimensionReplacement;->mUnit:I

    iget v1, p0, Landroid/content/res/XResources$DimensionReplacement;->mValue:F

    invoke-static {v0, v1, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method public getDimensionPixelSize(Landroid/util/DisplayMetrics;)I
    .registers 4

    .line 1348
    iget v0, p0, Landroid/content/res/XResources$DimensionReplacement;->mUnit:I

    iget v1, p0, Landroid/content/res/XResources$DimensionReplacement;->mValue:F

    invoke-static {v0, v1, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    if-eqz p1, :cond_f

    return p1

    .line 1351
    :cond_f
    iget p1, p0, Landroid/content/res/XResources$DimensionReplacement;->mValue:F

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-nez v1, :cond_18

    const/4 p1, 0x0

    return p1

    :cond_18
    cmpl-float p1, p1, v0

    if-lez p1, :cond_1e

    const/4 p1, 0x1

    return p1

    :cond_1e
    const/4 p1, -0x1

    return p1
.end method

###### Class android.content.res.XResources.DrawableLoader (android.content.res.XResources$DrawableLoader)
.class public abstract Landroid/content/res/XResources$DrawableLoader;
.super Ljava/lang/Object;
.source "XResources.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/content/res/XResources;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "DrawableLoader"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1284
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract newDrawable(Landroid/content/res/XResources;I)Landroid/graphics/drawable/Drawable;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation
.end method

.method public newDrawableForDensity(Landroid/content/res/XResources;II)Landroid/graphics/drawable/Drawable;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1308
    invoke-virtual {p0, p1, p2}, Landroid/content/res/XResources$DrawableLoader;->newDrawable(Landroid/content/res/XResources;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

###### Class android.content.res.XResources.ResourceNames (android.content.res.XResources$ResourceNames)
.class public Landroid/content/res/XResources$ResourceNames;
.super Ljava/lang/Object;
.source "XResources.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/content/res/XResources;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ResourceNames"
.end annotation


# instance fields
.field public final fullName:Ljava/lang/String;

.field public final id:I

.field public final name:Ljava/lang/String;

.field public final pkg:Ljava/lang/String;

.field public final type:Ljava/lang/String;


# direct methods
.method private constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 289
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 290
    iput p1, p0, Landroid/content/res/XResources$ResourceNames;->id:I

    .line 291
    iput-object p2, p0, Landroid/content/res/XResources$ResourceNames;->pkg:Ljava/lang/String;

    .line 292
    iput-object p3, p0, Landroid/content/res/XResources$ResourceNames;->name:Ljava/lang/String;

    .line 293
    iput-object p4, p0, Landroid/content/res/XResources$ResourceNames;->type:Ljava/lang/String;

    .line 294
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "/"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/content/res/XResources$ResourceNames;->fullName:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/XResources$1;)V
    .registers 6

    .line 277
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/content/res/XResources$ResourceNames;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 6

    if-eqz p1, :cond_a

    .line 301
    iget-object v0, p0, Landroid/content/res/XResources$ResourceNames;->pkg:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_25

    :cond_a
    if-eqz p2, :cond_14

    iget-object p1, p0, Landroid/content/res/XResources$ResourceNames;->name:Ljava/lang/String;

    .line 302
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_25

    :cond_14
    if-eqz p3, :cond_1e

    iget-object p1, p0, Landroid/content/res/XResources$ResourceNames;->type:Ljava/lang/String;

    .line 303
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_25

    :cond_1e
    if-eqz p4, :cond_27

    iget p1, p0, Landroid/content/res/XResources$ResourceNames;->id:I

    if-ne p4, p1, :cond_25

    goto :goto_27

    :cond_25
    const/4 p1, 0x0

    goto :goto_28

    :cond_27
    :goto_27
    const/4 p1, 0x1

    :goto_28
    return p1
.end method

###### Class android.content.res.XResources.XMLInstanceDetails (android.content.res.XResources$XMLInstanceDetails)
.class Landroid/content/res/XResources$XMLInstanceDetails;
.super Ljava/lang/Object;
.source "XResources.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/content/res/XResources;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "XMLInstanceDetails"
.end annotation


# instance fields
.field public final callbacks:Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet<",
            "Lde/robv/android/xposed/callbacks/XC_LayoutInflated;",
            ">;"
        }
    .end annotation
.end field

.field public final res:Landroid/content/res/XResources;

.field public final resNames:Landroid/content/res/XResources$ResourceNames;

.field final synthetic this$0:Landroid/content/res/XResources;

.field public final variant:Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroid/content/res/XResources;Landroid/content/res/XResources$ResourceNames;Ljava/lang/String;Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/res/XResources$ResourceNames;",
            "Ljava/lang/String;",
            "Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet<",
            "Lde/robv/android/xposed/callbacks/XC_LayoutInflated;",
            ">;)V"
        }
    .end annotation

    .line 1367
    iput-object p1, p0, Landroid/content/res/XResources$XMLInstanceDetails;->this$0:Landroid/content/res/XResources;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1365
    iget-object p1, p0, Landroid/content/res/XResources$XMLInstanceDetails;->this$0:Landroid/content/res/XResources;

    iput-object p1, p0, Landroid/content/res/XResources$XMLInstanceDetails;->res:Landroid/content/res/XResources;

    .line 1368
    iput-object p2, p0, Landroid/content/res/XResources$XMLInstanceDetails;->resNames:Landroid/content/res/XResources$ResourceNames;

    .line 1369
    iput-object p3, p0, Landroid/content/res/XResources$XMLInstanceDetails;->variant:Ljava/lang/String;

    .line 1370
    iput-object p4, p0, Landroid/content/res/XResources$XMLInstanceDetails;->callbacks:Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;

    return-void
.end method

.method synthetic constructor <init>(Landroid/content/res/XResources;Landroid/content/res/XResources$ResourceNames;Ljava/lang/String;Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;Landroid/content/res/XResources$1;)V
    .registers 6

    .line 1361
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/content/res/XResources$XMLInstanceDetails;-><init>(Landroid/content/res/XResources;Landroid/content/res/XResources$ResourceNames;Ljava/lang/String;Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;)V

    return-void
.end method
