###### Class top.niunaijun.blackboxa.importer.ImportActivity (top.niunaijun.blackboxa.importer.ImportActivity)
.class public final Ltop/niunaijun/blackboxa/importer/ImportActivity;
.super Landroid/app/Activity;
.source "ImportActivity.java"


# static fields
.field private static final PICK:I = 0x1cc1


# instance fields
.field private volatile busy:Z

.field private final ids:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private select:Landroid/widget/Button;

.field private status:Landroid/widget/TextView;

.field private userId:I

.field private users:Landroid/widget/Spinner;

.field private final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 17
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->ids:Ljava/util/ArrayList;

    .line 22
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->worker:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public static addMenu(Landroid/app/Activity;Landroid/view/Menu;)V
    .registers 3

    .line 31
    const-string v0, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c APK / APKS / XAPK / ZIP"

    invoke-interface {p1, v0}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p1

    new-instance v0, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;)V

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 36
    return-void
.end method

.method static core()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    const-string v0, "top.niunaijun.blackbox.BlackBoxCore"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "get"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static delete(Ljava/io/File;)V
    .registers 5

    .line 113
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_12

    array-length v1, v0

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v1, :cond_12

    aget-object v3, v0, v2

    invoke-static {v3}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->delete(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_12
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method static varargs invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-virtual {p1, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$addMenu$0(Landroid/app/Activity;Landroid/view/MenuItem;)Z
    .registers 5

    .line 32
    new-instance p1, Landroid/content/Intent;

    const-class v0, Ltop/niunaijun/blackboxa/importer/ImportActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 33
    const/4 v0, 0x1

    :try_start_8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentUser"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const-string v2, "userID"

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_1e} :catch_1f

    goto :goto_20

    :catch_1f
    move-exception v1

    .line 34
    :goto_20
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return v0
.end method

.method static message(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 2

    .line 111
    nop

    :goto_1
    instance-of v0, p0, Ljava/lang/reflect/InvocationTargetException;

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    goto :goto_1

    :cond_10
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1b

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1f

    :cond_1b
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    :goto_1f
    return-object p0
.end method

.method private show(Ljava/lang/String;)V
    .registers 3

    .line 112
    new-instance v0, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda0;-><init>(Ltop/niunaijun/blackboxa/importer/ImportActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onActivityResult$0$top-niunaijun-blackboxa-importer-ImportActivity(Landroid/net/Uri;)V
    .registers 16

    .line 71
    nop

    .line 73
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->getCacheDir()Ljava/io/File;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "game-import-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_23} :catch_348
    .catchall {:try_start_3 .. :try_end_23} :catchall_346

    :try_start_23
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-eqz v3, :cond_338

    .line 74
    new-instance v3, Ljava/io/File;

    const-string v4, "input.zip"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 75
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v4, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_38} :catch_343
    .catchall {:try_start_23 .. :try_end_38} :catchall_340

    if-eqz p1, :cond_325

    const-wide v4, 0x600000000L

    :try_start_3f
    invoke-static {p1, v3, v4, v5}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->copy(Ljava/io/InputStream;Ljava/io/File;J)V
    :try_end_42
    .catchall {:try_start_3f .. :try_end_42} :catchall_323

    if-eqz p1, :cond_47

    :try_start_44
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 76
    :cond_47
    const-string p1, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u0438 \u0440\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u044b\u0432\u0430\u044e APK, split \u0438 \u0440\u0435\u0441\u0443\u0440\u0441\u044b\u2026"

    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->show(Ljava/lang/String;)V

    .line 77
    invoke-static {v3, v2}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->unpack(Ljava/io/File;Ljava/io/File;)Ltop/niunaijun/blackboxa/importer/ArchivePlan;

    move-result-object p1

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 78
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    const-string v6, "expectedPackage"

    invoke-virtual {v3, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 79
    if-eqz v3, :cond_83

    iget-object v6, p1, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_68

    goto :goto_83

    :cond_68
    new-instance v1, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0412\u044b\u0431\u0440\u0430\u043d \u043d\u0435 APK Oxide: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object p1, p1, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->packageName:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 80
    :cond_83
    :goto_83
    invoke-static {}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->core()Ljava/lang/Object;

    move-result-object v3

    .line 82
    const-string v6, "getUsers"

    new-array v7, v0, [Ljava/lang/Class;

    new-array v8, v0, [Ljava/lang/Object;

    invoke-static {v3, v6, v7, v8}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 83
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_97
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_d8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    const-string v9, "id"

    invoke-virtual {v8, v9}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v7

    .line 84
    const-string v8, "isInstalled"

    const-class v9, Ljava/lang/String;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v9, v10}, [Ljava/lang/Class;

    move-result-object v9

    iget-object v10, p1, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->packageName:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v10, v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v3, v8, v9, v7}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-nez v7, :cond_d0

    .line 85
    goto :goto_97

    .line 84
    :cond_d0
    new-instance p1, Ljava/io/IOException;

    const-string v1, "\u0418\u0433\u0440\u0430 \u0443\u0436\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430 \u0432 \u0432\u0438\u0440\u0442\u0443\u0430\u043b\u043a\u0435. \u0414\u043b\u044f \u0447\u0438\u0441\u0442\u043e\u0439 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 \u0438\u0441\u043f\u043e\u043b\u044c\u0437\u0443\u0439 \u043e\u0442\u0434\u0435\u043b\u044c\u043d\u0443\u044e \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443 BlackBox \u0438\u043b\u0438 \u0441\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u0434\u0430\u043b\u0438 \u0435\u0451 \u0447\u0435\u0440\u0435\u0437 \u043c\u0435\u043d\u044e, \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0432 \u043d\u0443\u0436\u043d\u044b\u0435 \u0434\u0430\u043d\u043d\u044b\u0435."

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 86
    :cond_d8
    const-string v6, "top.niunaijun.blackbox.core.env.BEnvironment"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const-string v7, "getExternalUserDir"

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v8}, [Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    iget v7, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->userId:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v1, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 88
    const-string v6, "data"

    const-string v7, "obb"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    move v7, v0

    :goto_103
    const/4 v8, 0x2

    if-ge v7, v8, :cond_157

    aget-object v8, v6, v7

    .line 89
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Android/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, p1, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->packageName:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v1, v8}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->inside(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    .line 90
    invoke-virtual {v8}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v10

    if-eqz v10, :cond_154

    if-eqz v9, :cond_13b

    array-length v9, v9

    if-nez v9, :cond_13b

    goto :goto_154

    :cond_13b
    new-instance p1, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041f\u0430\u043f\u043a\u0430 \u0440\u0435\u0441\u0443\u0440\u0441\u043e\u0432 \u0443\u0436\u0435 \u0441\u043e\u0434\u0435\u0440\u0436\u0438\u0442 \u0434\u0430\u043d\u043d\u044b\u0435: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 88
    :cond_154
    :goto_154
    add-int/lit8 v7, v7, 0x1

    goto :goto_103

    .line 92
    :cond_157
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0423\u0441\u0442\u0430\u043d\u0430\u0432\u043b\u0438\u0432\u0430\u044e "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p1, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " (APK: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p1, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->apks:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ")\u2026"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->show(Ljava/lang/String;)V

    .line 93
    const-string v6, "installPackageAsUser"

    const-class v7, Ljava/io/File;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v7, v8}, [Ljava/lang/Class;

    move-result-object v7

    iget-object v8, p1, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->base:Ljava/io/File;

    iget v9, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->userId:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v8, v9}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v3, v6, v7, v8}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 94
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "success"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_2fc

    .line 95
    iget-object v6, p1, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->packageName:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-string v8, "packageName"

    invoke-virtual {v7, v8}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_1c9
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_1c9} :catch_343
    .catchall {:try_start_44 .. :try_end_1c9} :catchall_340

    if-eqz v3, :cond_2f4

    .line 96
    nop

    .line 98
    :try_start_1cc
    iget-object v3, p1, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->resourcePaths:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3
    :try_end_1d2
    .catch Ljava/lang/Exception; {:try_start_1cc .. :try_end_1d2} :catch_2cb
    .catchall {:try_start_1cc .. :try_end_1d2} :catchall_340

    move v6, v0

    :goto_1d3
    :try_start_1d3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_267

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 99
    new-instance v8, Ljava/io/File;

    const-string v9, "resources"

    invoke-direct {v8, v2, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v8, v7}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->inside(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    invoke-static {v1, v7}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->inside(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v9

    .line 100
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v10

    if-nez v10, :cond_24e

    .line 101
    new-instance v10, Ljava/io/File;

    invoke-virtual {v9}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ".import-part"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v10, v11, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 102
    new-instance v11, Ljava/io/FileInputStream;

    invoke-direct {v11, v8}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_219
    .catch Ljava/lang/Exception; {:try_start_1d3 .. :try_end_219} :catch_2c9
    .catchall {:try_start_1d3 .. :try_end_219} :catchall_340

    :try_start_219
    invoke-static {v11, v10, v4, v5}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->copy(Ljava/io/InputStream;Ljava/io/File;J)V
    :try_end_21c
    .catchall {:try_start_219 .. :try_end_21c} :catchall_244

    :try_start_21c
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V

    .line 103
    invoke-virtual {v10, v9}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v8

    if-eqz v8, :cond_228

    add-int/lit8 v6, v6, 0x1

    .line 104
    goto :goto_1d3

    .line 103
    :cond_228
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    new-instance p1, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041d\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0440\u0435\u0441\u0443\u0440\u0441: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_244
    .catch Ljava/lang/Exception; {:try_start_21c .. :try_end_244} :catch_2c9
    .catchall {:try_start_21c .. :try_end_244} :catchall_340

    .line 102
    :catchall_244
    move-exception p1

    :try_start_245
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V
    :try_end_248
    .catchall {:try_start_245 .. :try_end_248} :catchall_249

    goto :goto_24d

    :catchall_249
    move-exception v1

    :try_start_24a
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_24d
    throw p1

    .line 100
    :cond_24e
    new-instance p1, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0420\u0435\u0441\u0443\u0440\u0441 \u0443\u0436\u0435 \u0441\u0443\u0449\u0435\u0441\u0442\u0432\u0443\u0435\u0442: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_267
    .catch Ljava/lang/Exception; {:try_start_24a .. :try_end_267} :catch_2c9
    .catchall {:try_start_24a .. :try_end_267} :catchall_340

    .line 105
    :cond_267
    nop

    .line 106
    :try_start_268
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0413\u043e\u0442\u043e\u0432\u043e: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\n\u041f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u044c: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->userId:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\nAPK: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->apks:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n\u0424\u0430\u0439\u043b\u043e\u0432 OBB/\u0434\u0430\u043d\u043d\u044b\u0445: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-nez v6, :cond_2aa

    const-string v1, "\u0412 \u0432\u044b\u0431\u0440\u0430\u043d\u043d\u043e\u043c \u0444\u0430\u0439\u043b\u0435 \u043d\u0435\u0442 OBB/\u0432\u043d\u0435\u0448\u043d\u0438\u0445 \u0434\u0430\u043d\u043d\u044b\u0445. \u0418\u0433\u0440\u0430 \u0441\u043a\u0430\u0447\u0430\u0435\u0442 \u043d\u0435\u0434\u043e\u0441\u0442\u0430\u044e\u0449\u0438\u0435 \u0440\u0435\u0441\u0443\u0440\u0441\u044b \u0441\u0430\u043c\u0430."

    goto :goto_2ac

    :cond_2aa
    const-string v1, "\u0420\u0435\u0441\u0443\u0440\u0441\u044b \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u044b \u0432 \u0445\u0440\u0430\u043d\u0438\u043b\u0438\u0449\u0435 \u0432\u0438\u0440\u0442\u0443\u0430\u043b\u044c\u043d\u043e\u0433\u043e \u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u044f."

    :goto_2ac
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n\u0412\u0435\u0440\u043d\u0438\u0441\u044c \u0432 Non Root: \u0438\u0433\u0440\u0430 \u0433\u043e\u0442\u043e\u0432\u0430 \u043a \u0437\u0430\u043f\u0443\u0441\u043a\u0443."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->show(Ljava/lang/String;)V
    :try_end_2bd
    .catch Ljava/lang/Exception; {:try_start_268 .. :try_end_2bd} :catch_343
    .catchall {:try_start_268 .. :try_end_2bd} :catchall_340

    .line 108
    invoke-static {v2}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->delete(Ljava/io/File;)V

    iput-boolean v0, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->busy:Z

    new-instance p1, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda4;-><init>(Ltop/niunaijun/blackboxa/importer/ImportActivity;)V

    goto/16 :goto_36f

    .line 105
    :catch_2c9
    move-exception p1

    goto :goto_2cd

    :catch_2cb
    move-exception p1

    move v6, v0

    :goto_2cd
    :try_start_2cd
    new-instance v1, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "APK \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d, \u0440\u0435\u0441\u0443\u0440\u0441\u044b \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u044b \u0447\u0430\u0441\u0442\u0438\u0447\u043d\u043e ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "). \u041d\u0435 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0439 \u0438\u0433\u0440\u0443: \u0443\u0434\u0430\u043b\u0438 \u044d\u0442\u0443 \u043d\u043e\u0432\u0443\u044e \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443 \u0447\u0435\u0440\u0435\u0437 BlackBox \u0438 \u043f\u043e\u0432\u0442\u043e\u0440\u0438 \u0438\u043c\u043f\u043e\u0440\u0442. \u041f\u0440\u0438\u0447\u0438\u043d\u0430: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {p1}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->message(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 95
    :cond_2f4
    new-instance p1, Ljava/io/IOException;

    const-string v1, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d \u043d\u0435\u043e\u0436\u0438\u0434\u0430\u043d\u043d\u044b\u0439 \u043f\u0430\u043a\u0435\u0442"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 94
    :cond_2fc
    new-instance p1, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "BlackBox: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "msg"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_323
    .catch Ljava/lang/Exception; {:try_start_2cd .. :try_end_323} :catch_343
    .catchall {:try_start_2cd .. :try_end_323} :catchall_340

    .line 75
    :catchall_323
    move-exception v1

    goto :goto_32d

    :cond_325
    :try_start_325
    new-instance v1, Ljava/io/IOException;

    const-string v3, "\u0424\u0430\u0439\u043b \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"

    invoke-direct {v1, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_32d
    .catchall {:try_start_325 .. :try_end_32d} :catchall_323

    :goto_32d
    if-eqz p1, :cond_337

    :try_start_32f
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_332
    .catchall {:try_start_32f .. :try_end_332} :catchall_333

    goto :goto_337

    :catchall_333
    move-exception p1

    :try_start_334
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_337
    :goto_337
    throw v1

    .line 73
    :cond_338
    new-instance p1, Ljava/io/IOException;

    const-string v1, "\u041d\u0435 \u0441\u043e\u0437\u0434\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443 \u0438\u043c\u043f\u043e\u0440\u0442\u0430"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_340
    .catch Ljava/lang/Exception; {:try_start_334 .. :try_end_340} :catch_343
    .catchall {:try_start_334 .. :try_end_340} :catchall_340

    .line 108
    :catchall_340
    move-exception p1

    move-object v1, v2

    goto :goto_373

    .line 107
    :catch_343
    move-exception p1

    move-object v1, v2

    goto :goto_349

    .line 108
    :catchall_346
    move-exception p1

    goto :goto_373

    .line 107
    :catch_348
    move-exception p1

    :goto_349
    :try_start_349
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0418\u043c\u043f\u043e\u0440\u0442 \u043d\u0435 \u0437\u0430\u0432\u0435\u0440\u0448\u0451\u043d: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p1}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->message(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->show(Ljava/lang/String;)V
    :try_end_363
    .catchall {:try_start_349 .. :try_end_363} :catchall_346

    .line 108
    if-eqz v1, :cond_368

    invoke-static {v1}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->delete(Ljava/io/File;)V

    :cond_368
    iput-boolean v0, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->busy:Z

    new-instance p1, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda4;-><init>(Ltop/niunaijun/blackboxa/importer/ImportActivity;)V

    :goto_36f
    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 109
    return-void

    .line 108
    :goto_373
    if-eqz v1, :cond_378

    invoke-static {v1}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->delete(Ljava/io/File;)V

    :cond_378
    iput-boolean v0, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->busy:Z

    new-instance v0, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda4;-><init>(Ltop/niunaijun/blackboxa/importer/ImportActivity;)V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    throw p1
.end method

.method synthetic lambda$onActivityResult$1$top-niunaijun-blackboxa-importer-ImportActivity()V
    .registers 3

    .line 108
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_11

    iget-object v0, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->select:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object v0, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->users:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setEnabled(Z)V

    :cond_11
    return-void
.end method

.method synthetic lambda$onCreate$0$top-niunaijun-blackboxa-importer-ImportActivity(Landroid/view/View;)V
    .registers 3

    .line 55
    iget-object p1, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->ids:Ljava/util/ArrayList;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->users:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->userId:I

    .line 56
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "*/*"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 57
    const/16 v0, 0x1cc1

    :try_start_2b
    invoke-virtual {p0, p1, v0}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_2e
    .catch Landroid/content/ActivityNotFoundException; {:try_start_2b .. :try_end_2e} :catch_2f

    goto :goto_35

    :catch_2f
    move-exception p1

    const-string p1, "\u041d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0439 \u0432\u044b\u0431\u043e\u0440 \u0444\u0430\u0439\u043b\u043e\u0432"

    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->show(Ljava/lang/String;)V

    .line 58
    :goto_35
    return-void
.end method

.method synthetic lambda$show$0$top-niunaijun-blackboxa-importer-ImportActivity(Ljava/lang/String;)V
    .registers 3

    .line 112
    iget-object v0, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->status:Landroid/widget/TextView;

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_f

    iget-object v0, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_f
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 67
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 68
    const/16 v0, 0x1cc1

    if-ne p1, v0, :cond_35

    const/4 p1, -0x1

    if-ne p2, p1, :cond_35

    if-eqz p3, :cond_35

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_13

    goto :goto_35

    .line 69
    :cond_13
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    const/4 p2, 0x1

    iput-boolean p2, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->busy:Z

    iget-object p2, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->select:Landroid/widget/Button;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object p2, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->users:Landroid/widget/Spinner;

    invoke-virtual {p2, p3}, Landroid/widget/Spinner;->setEnabled(Z)V

    const-string p2, "\u0427\u0438\u0442\u0430\u044e \u0432\u044b\u0431\u0440\u0430\u043d\u043d\u044b\u0439 \u0444\u0430\u0439\u043b\u2026"

    invoke-direct {p0, p2}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->show(Ljava/lang/String;)V

    .line 70
    iget-object p2, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance p3, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda3;

    invoke-direct {p3, p0, p1}, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda3;-><init>(Ltop/niunaijun/blackboxa/importer/ImportActivity;Landroid/net/Uri;)V

    invoke-interface {p2, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 110
    return-void

    .line 68
    :cond_35
    :goto_35
    return-void
.end method

.method public onBackPressed()V
    .registers 3

    .line 64
    iget-boolean v0, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->busy:Z

    if-eqz v0, :cond_f

    const-string v0, "\u0414\u043e\u0436\u0434\u0438\u0441\u044c \u0437\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u0438\u044f \u0438\u043c\u043f\u043e\u0440\u0442\u0430"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_f
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 10

    .line 39
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 40
    const-string v0, "\u0418\u043c\u043f\u043e\u0440\u0442 APK / APKS / XAPK"

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 41
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41a00000    # 20.0f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 42
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {p0, v2}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->setContentView(Landroid/view/View;)V

    .line 43
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "\u0412\u044b\u0431\u0435\u0440\u0438 \u0444\u0430\u0439\u043b \u0438\u0433\u0440\u044b \u0438\u0437 \u0417\u0430\u0433\u0440\u0443\u0437\u043e\u043a. \u041f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u044e\u0442\u0441\u044f APK \u0438 \u0430\u0440\u0445\u0438\u0432\u044b APKS/XAPK/ZIP \u0441 base \u0438 split APK.\n\nOBB \u0438 \u0432\u043d\u0435\u0448\u043d\u0438\u0435 \u0434\u0430\u043d\u043d\u044b\u0435 \u0432\u043d\u0443\u0442\u0440\u0438 \u0430\u0440\u0445\u0438\u0432\u0430 \u0434\u043e\u043b\u0436\u043d\u044b \u043b\u0435\u0436\u0430\u0442\u044c \u0432 Android/obb/<\u043f\u0430\u043a\u0435\u0442>/ \u0438 Android/data/<\u043f\u0430\u043a\u0435\u0442>/.\n\n\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u0442\u043e\u043b\u044c\u043a\u043e \u043d\u043e\u0432\u043e\u0439 \u0438\u0433\u0440\u044b: \u0441\u0443\u0449\u0435\u0441\u0442\u0432\u0443\u044e\u0449\u0438\u0435 \u0438\u0433\u0440\u044b \u0438 \u0438\u0445 \u0434\u0430\u043d\u043d\u044b\u0435 \u043d\u0435 \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0438\u0441\u044b\u0432\u0430\u044e\u0442\u0441\u044f. \u041d\u0443\u0436\u0435\u043d \u0437\u0430\u043f\u0430\u0441 \u043c\u0435\u0441\u0442\u0430 \u0434\u043b\u044f \u0440\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u043a\u0438 \u0438 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438. \u042d\u0442\u043e \u043d\u0435 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 \u0441\u043e\u0432\u043c\u0435\u0441\u0442\u0438\u043c\u043e\u0441\u0442\u0438 \u0434\u0432\u0438\u0436\u043a\u0430 BlackBox \u0441 Android 15."

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 44
    new-instance v2, Landroid/widget/Spinner;

    invoke-direct {v2, p0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->users:Landroid/widget/Spinner;

    iget-object v2, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->users:Landroid/widget/Spinner;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 45
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "userID"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    if-eqz p1, :cond_57

    invoke-virtual {p1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 47
    :cond_57
    :try_start_57
    invoke-static {}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->core()Ljava/lang/Object;

    move-result-object v3

    const-string v5, "getUsers"

    new-array v6, v4, [Ljava/lang/Class;

    new-array v7, v4, [Ljava/lang/Object;

    invoke-static {v3, v5, v6, v7}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 48
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6b
    :goto_6b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "id"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v5

    if-ltz v5, :cond_6b

    iget-object v6, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->ids:Ljava/util/ArrayList;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_8e} :catch_90

    goto :goto_6b

    .line 49
    :cond_8f
    goto :goto_ab

    :catch_90
    move-exception v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0438\u0442\u044c \u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u0435\u0439: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v3}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->message(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->show(Ljava/lang/String;)V

    .line 50
    :goto_ab
    iget-object v3, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->ids:Ljava/util/ArrayList;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c0

    iget-object v3, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->ids:Ljava/util/ArrayList;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_c0
    iget-object v3, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->ids:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_d1

    iget-object v3, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->ids:Ljava/util/ArrayList;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 51
    :cond_d1
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->ids:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_dc
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_103

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0412\u0438\u0440\u0442\u0443\u0430\u043b\u044c\u043d\u044b\u0439 \u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u044c "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_dc

    .line 52
    :cond_103
    iget-object v4, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->users:Landroid/widget/Spinner;

    new-instance v5, Landroid/widget/ArrayAdapter;

    const v6, 0x1090009

    invoke-direct {v5, p0, v6, v3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {v4, v5}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    iget-object v3, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->users:Landroid/widget/Spinner;

    iget-object v4, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->ids:Ljava/util/ArrayList;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/Spinner;->setSelection(I)V

    iput v2, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->userId:I

    .line 53
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->select:Landroid/widget/Button;

    iget-object v2, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->select:Landroid/widget/Button;

    const-string v3, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c APK / APKS / XAPK"

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->select:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 54
    iget-object v2, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->select:Landroid/widget/Button;

    new-instance v3, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda1;-><init>(Ltop/niunaijun/blackboxa/importer/ImportActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 59
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->status:Landroid/widget/TextView;

    iget-object v2, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    iget-object v1, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 60
    if-eqz p1, :cond_15e

    iget-object v0, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->status:Landroid/widget/TextView;

    const-string v1, "status"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 61
    :cond_15e
    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 65
    iget-object v0, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4

    .line 63
    const-string v0, "userID"

    iget v1, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->userId:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v0, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "status"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.importer.ImportActivity$$ExternalSyntheticLambda0 (top.niunaijun.blackboxa.importer.ImportActivity$$ExternalSyntheticLambda0)
.class public final synthetic Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ltop/niunaijun/blackboxa/importer/ImportActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ltop/niunaijun/blackboxa/importer/ImportActivity;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda0;->f$0:Ltop/niunaijun/blackboxa/importer/ImportActivity;

    iput-object p2, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda0;->f$0:Ltop/niunaijun/blackboxa/importer/ImportActivity;

    iget-object v1, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->lambda$show$0$top-niunaijun-blackboxa-importer-ImportActivity(Ljava/lang/String;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.importer.ImportActivity$$ExternalSyntheticLambda1 (top.niunaijun.blackboxa.importer.ImportActivity$$ExternalSyntheticLambda1)
.class public final synthetic Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Ltop/niunaijun/blackboxa/importer/ImportActivity;


# direct methods
.method public synthetic constructor <init>(Ltop/niunaijun/blackboxa/importer/ImportActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda1;->f$0:Ltop/niunaijun/blackboxa/importer/ImportActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda1;->f$0:Ltop/niunaijun/blackboxa/importer/ImportActivity;

    invoke-virtual {v0, p1}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->lambda$onCreate$0$top-niunaijun-blackboxa-importer-ImportActivity(Landroid/view/View;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.importer.ImportActivity$$ExternalSyntheticLambda2 (top.niunaijun.blackboxa.importer.ImportActivity$$ExternalSyntheticLambda2)
.class public final synthetic Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda2;->f$0:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda2;->f$0:Landroid/app/Activity;

    invoke-static {v0, p1}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->lambda$addMenu$0(Landroid/app/Activity;Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

###### Class top.niunaijun.blackboxa.importer.ImportActivity$$ExternalSyntheticLambda3 (top.niunaijun.blackboxa.importer.ImportActivity$$ExternalSyntheticLambda3)
.class public final synthetic Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ltop/niunaijun/blackboxa/importer/ImportActivity;

.field public final synthetic f$1:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Ltop/niunaijun/blackboxa/importer/ImportActivity;Landroid/net/Uri;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda3;->f$0:Ltop/niunaijun/blackboxa/importer/ImportActivity;

    iput-object p2, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda3;->f$1:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda3;->f$0:Ltop/niunaijun/blackboxa/importer/ImportActivity;

    iget-object v1, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda3;->f$1:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->lambda$onActivityResult$0$top-niunaijun-blackboxa-importer-ImportActivity(Landroid/net/Uri;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.importer.ImportActivity$$ExternalSyntheticLambda4 (top.niunaijun.blackboxa.importer.ImportActivity$$ExternalSyntheticLambda4)
.class public final synthetic Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ltop/niunaijun/blackboxa/importer/ImportActivity;


# direct methods
.method public synthetic constructor <init>(Ltop/niunaijun/blackboxa/importer/ImportActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda4;->f$0:Ltop/niunaijun/blackboxa/importer/ImportActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Ltop/niunaijun/blackboxa/importer/ImportActivity$$ExternalSyntheticLambda4;->f$0:Ltop/niunaijun/blackboxa/importer/ImportActivity;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/importer/ImportActivity;->lambda$onActivityResult$1$top-niunaijun-blackboxa-importer-ImportActivity()V

    return-void
.end method
