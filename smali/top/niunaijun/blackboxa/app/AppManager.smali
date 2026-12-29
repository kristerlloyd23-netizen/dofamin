###### Class top.niunaijun.blackboxa.app.AppManager (top.niunaijun.blackboxa.app.AppManager)
.class public final Ltop/niunaijun/blackboxa/app/AppManager;
.super Ljava/lang/Object;
.source "AppManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019J\u000e\u0010\u001a\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019J\u0010\u0010\u001b\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019H\u0002R!\u0010\u0003\u001a\u00020\u00048FX\u0087\u0084\u0002\u00a2\u0006\u0012\n\u0004\u0008\u0008\u0010\t\u0012\u0004\u0008\u0005\u0010\u0002\u001a\u0004\u0008\u0006\u0010\u0007R!\u0010\n\u001a\u00020\u000b8FX\u0087\u0084\u0002\u00a2\u0006\u0012\n\u0004\u0008\u000f\u0010\t\u0012\u0004\u0008\u000c\u0010\u0002\u001a\u0004\u0008\r\u0010\u000eR!\u0010\u0010\u001a\u00020\u00118FX\u0087\u0084\u0002\u00a2\u0006\u0012\n\u0004\u0008\u0015\u0010\t\u0012\u0004\u0008\u0012\u0010\u0002\u001a\u0004\u0008\u0013\u0010\u0014\u00a8\u0006\u001c"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/app/AppManager;",
        "",
        "()V",
        "mBlackBoxCore",
        "Ltop/niunaijun/blackbox/BlackBoxCore;",
        "getMBlackBoxCore$annotations",
        "getMBlackBoxCore",
        "()Ltop/niunaijun/blackbox/BlackBoxCore;",
        "mBlackBoxCore$delegate",
        "Lkotlin/Lazy;",
        "mBlackBoxLoader",
        "Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;",
        "getMBlackBoxLoader$annotations",
        "getMBlackBoxLoader",
        "()Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;",
        "mBlackBoxLoader$delegate",
        "mRemarkSharedPreferences",
        "Landroid/content/SharedPreferences;",
        "getMRemarkSharedPreferences$annotations",
        "getMRemarkSharedPreferences",
        "()Landroid/content/SharedPreferences;",
        "mRemarkSharedPreferences$delegate",
        "doAttachBaseContext",
        "",
        "context",
        "Landroid/content/Context;",
        "doOnCreate",
        "initThirdService",
        "app_BlackBox64Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# static fields
.field public static final INSTANCE:Ltop/niunaijun/blackboxa/app/AppManager;

.field private static final mBlackBoxCore$delegate:Lkotlin/Lazy;

.field private static final mBlackBoxLoader$delegate:Lkotlin/Lazy;

.field private static final mRemarkSharedPreferences$delegate:Lkotlin/Lazy;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 7
    new-instance v0, Ltop/niunaijun/blackboxa/app/AppManager;

    invoke-direct {v0}, Ltop/niunaijun/blackboxa/app/AppManager;-><init>()V

    sput-object v0, Ltop/niunaijun/blackboxa/app/AppManager;->INSTANCE:Ltop/niunaijun/blackboxa/app/AppManager;

    .line 9
    sget-object v0, Ltop/niunaijun/blackboxa/app/AppManager$mBlackBoxLoader$2;->INSTANCE:Ltop/niunaijun/blackboxa/app/AppManager$mBlackBoxLoader$2;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Ltop/niunaijun/blackboxa/app/AppManager;->mBlackBoxLoader$delegate:Lkotlin/Lazy;

    .line 14
    sget-object v0, Ltop/niunaijun/blackboxa/app/AppManager$mBlackBoxCore$2;->INSTANCE:Ltop/niunaijun/blackboxa/app/AppManager$mBlackBoxCore$2;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Ltop/niunaijun/blackboxa/app/AppManager;->mBlackBoxCore$delegate:Lkotlin/Lazy;

    .line 19
    sget-object v0, Ltop/niunaijun/blackboxa/app/AppManager$mRemarkSharedPreferences$2;->INSTANCE:Ltop/niunaijun/blackboxa/app/AppManager$mRemarkSharedPreferences$2;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Ltop/niunaijun/blackboxa/app/AppManager;->mRemarkSharedPreferences$delegate:Lkotlin/Lazy;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final getMBlackBoxCore()Ltop/niunaijun/blackbox/BlackBoxCore;
    .registers 1

    sget-object v0, Ltop/niunaijun/blackboxa/app/AppManager;->mBlackBoxCore$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltop/niunaijun/blackbox/BlackBoxCore;

    return-object v0
.end method

.method public static synthetic getMBlackBoxCore$annotations()V
    .registers 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    return-void
.end method

.method public static final getMBlackBoxLoader()Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;
    .registers 1

    sget-object v0, Ltop/niunaijun/blackboxa/app/AppManager;->mBlackBoxLoader$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;

    return-object v0
.end method

.method public static synthetic getMBlackBoxLoader$annotations()V
    .registers 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    return-void
.end method

.method public static final getMRemarkSharedPreferences()Landroid/content/SharedPreferences;
    .registers 1

    sget-object v0, Ltop/niunaijun/blackboxa/app/AppManager;->mRemarkSharedPreferences$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/SharedPreferences;

    return-object v0
.end method

.method public static synthetic getMRemarkSharedPreferences$annotations()V
    .registers 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    return-void
.end method

.method private final initThirdService(Landroid/content/Context;)V
    .registers 2

    return-void
.end method


# virtual methods
.method public final doAttachBaseContext(Landroid/content/Context;)V
    .registers 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    :try_start_5
    invoke-static {}, Ltop/niunaijun/blackboxa/app/AppManager;->getMBlackBoxLoader()Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;

    move-result-object v0

    invoke-virtual {v0, p1}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->attachBaseContext(Landroid/content/Context;)V

    .line 26
    invoke-static {}, Ltop/niunaijun/blackboxa/app/AppManager;->getMBlackBoxLoader()Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;

    move-result-object p1

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->addLifecycleCallback()V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_13} :catch_14

    goto :goto_18

    :catch_14
    move-exception p1

    .line 28
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_18
    return-void
.end method

.method public final doOnCreate(Landroid/content/Context;)V
    .registers 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    invoke-static {}, Ltop/niunaijun/blackboxa/app/AppManager;->getMBlackBoxLoader()Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;

    move-result-object v0

    invoke-virtual {v0, p1}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->doOnCreate(Landroid/content/Context;)V

    .line 34
    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/app/AppManager;->initThirdService(Landroid/content/Context;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.app.AppManager$mBlackBoxCore$2 (top.niunaijun.blackboxa.app.AppManager$mBlackBoxCore$2)
.class final Ltop/niunaijun/blackboxa/app/AppManager$mBlackBoxCore$2;
.super Lkotlin/jvm/internal/Lambda;
.source "AppManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackboxa/app/AppManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Ltop/niunaijun/blackbox/BlackBoxCore;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "Ltop/niunaijun/blackbox/BlackBoxCore;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# static fields
.field public static final INSTANCE:Ltop/niunaijun/blackboxa/app/AppManager$mBlackBoxCore$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ltop/niunaijun/blackboxa/app/AppManager$mBlackBoxCore$2;

    invoke-direct {v0}, Ltop/niunaijun/blackboxa/app/AppManager$mBlackBoxCore$2;-><init>()V

    sput-object v0, Ltop/niunaijun/blackboxa/app/AppManager$mBlackBoxCore$2;->INSTANCE:Ltop/niunaijun/blackboxa/app/AppManager$mBlackBoxCore$2;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 7
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/app/AppManager$mBlackBoxCore$2;->invoke()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    return-object v0
.end method

.method public final invoke()Ltop/niunaijun/blackbox/BlackBoxCore;
    .registers 2

    .line 15
    invoke-static {}, Ltop/niunaijun/blackboxa/app/AppManager;->getMBlackBoxLoader()Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;

    move-result-object v0

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->getBlackBoxCore()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    return-object v0
.end method

###### Class top.niunaijun.blackboxa.app.AppManager$mBlackBoxLoader$2 (top.niunaijun.blackboxa.app.AppManager$mBlackBoxLoader$2)
.class final Ltop/niunaijun/blackboxa/app/AppManager$mBlackBoxLoader$2;
.super Lkotlin/jvm/internal/Lambda;
.source "AppManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackboxa/app/AppManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# static fields
.field public static final INSTANCE:Ltop/niunaijun/blackboxa/app/AppManager$mBlackBoxLoader$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ltop/niunaijun/blackboxa/app/AppManager$mBlackBoxLoader$2;

    invoke-direct {v0}, Ltop/niunaijun/blackboxa/app/AppManager$mBlackBoxLoader$2;-><init>()V

    sput-object v0, Ltop/niunaijun/blackboxa/app/AppManager$mBlackBoxLoader$2;->INSTANCE:Ltop/niunaijun/blackboxa/app/AppManager$mBlackBoxLoader$2;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 7
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/app/AppManager$mBlackBoxLoader$2;->invoke()Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;

    move-result-object v0

    return-object v0
.end method

.method public final invoke()Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;
    .registers 2

    .line 10
    new-instance v0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;

    invoke-direct {v0}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;-><init>()V

    return-object v0
.end method

###### Class top.niunaijun.blackboxa.app.AppManager$mRemarkSharedPreferences$2 (top.niunaijun.blackboxa.app.AppManager$mRemarkSharedPreferences$2)
.class final Ltop/niunaijun/blackboxa/app/AppManager$mRemarkSharedPreferences$2;
.super Lkotlin/jvm/internal/Lambda;
.source "AppManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackboxa/app/AppManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Landroid/content/SharedPreferences;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "Landroid/content/SharedPreferences;",
        "kotlin.jvm.PlatformType",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# static fields
.field public static final INSTANCE:Ltop/niunaijun/blackboxa/app/AppManager$mRemarkSharedPreferences$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ltop/niunaijun/blackboxa/app/AppManager$mRemarkSharedPreferences$2;

    invoke-direct {v0}, Ltop/niunaijun/blackboxa/app/AppManager$mRemarkSharedPreferences$2;-><init>()V

    sput-object v0, Ltop/niunaijun/blackboxa/app/AppManager$mRemarkSharedPreferences$2;->INSTANCE:Ltop/niunaijun/blackboxa/app/AppManager$mRemarkSharedPreferences$2;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/content/SharedPreferences;
    .registers 4

    .line 20
    sget-object v0, Ltop/niunaijun/blackboxa/app/App;->Companion:Ltop/niunaijun/blackboxa/app/App$Companion;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/app/App$Companion;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "UserRemark"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 7
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/app/AppManager$mRemarkSharedPreferences$2;->invoke()Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method
