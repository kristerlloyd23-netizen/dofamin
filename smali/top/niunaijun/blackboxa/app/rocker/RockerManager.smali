###### Class top.niunaijun.blackboxa.app.rocker.RockerManager (top.niunaijun.blackboxa.app.rocker.RockerManager)
.class public final Ltop/niunaijun/blackboxa/app/rocker/RockerManager;
.super Ljava/lang/Object;
.source "RockerManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J(\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u00072\u0006\u0010\u000e\u001a\u00020\u0004H\u0002J\u0018\u0010\u000f\u001a\u00020\t2\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u00112\u0006\u0010\u000e\u001a\u00020\u0004J\n\u0010\u0012\u001a\u0004\u0018\u00010\u0013H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/app/rocker/RockerManager;",
        "",
        "()V",
        "Ea",
        "",
        "Eb",
        "TAG",
        "",
        "changeLocation",
        "",
        "distance",
        "",
        "angle",
        "packageName",
        "userId",
        "init",
        "application",
        "Landroid/app/Application;",
        "initFloatView",
        "Lcom/imuxuan/floatingview/FloatingMagnetView;",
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
.field private static final Ea:I = 0x615299

.field private static final Eb:I = 0x60fef5

.field public static final INSTANCE:Ltop/niunaijun/blackboxa/app/rocker/RockerManager;

.field private static final TAG:Ljava/lang/String; = "RockerManager"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 24
    new-instance v0, Ltop/niunaijun/blackboxa/app/rocker/RockerManager;

    invoke-direct {v0}, Ltop/niunaijun/blackboxa/app/rocker/RockerManager;-><init>()V

    sput-object v0, Ltop/niunaijun/blackboxa/app/rocker/RockerManager;->INSTANCE:Ltop/niunaijun/blackboxa/app/rocker/RockerManager;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$changeLocation(Ltop/niunaijun/blackboxa/app/rocker/RockerManager;FFLjava/lang/String;I)V
    .registers 5

    .line 24
    invoke-direct {p0, p1, p2, p3, p4}, Ltop/niunaijun/blackboxa/app/rocker/RockerManager;->changeLocation(FFLjava/lang/String;I)V

    return-void
.end method

.method private final changeLocation(FFLjava/lang/String;I)V
    .registers 24

    move-object/from16 v0, p3

    move/from16 v1, p4

    .line 81
    invoke-static {}, Ltop/niunaijun/blackbox/fake/frameworks/BLocationManager;->get()Ltop/niunaijun/blackbox/fake/frameworks/BLocationManager;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Ltop/niunaijun/blackbox/fake/frameworks/BLocationManager;->getLocation(ILjava/lang/String;)Ltop/niunaijun/blackbox/entity/location/BLocation;

    move-result-object v2

    move/from16 v3, p1

    float-to-double v3, v3

    move/from16 v5, p2

    float-to-double v5, v5

    const-wide v7, 0x400921fb54442d18L    # Math.PI

    mul-double v5, v5, v7

    const-wide v9, 0x4066800000000000L    # 180.0

    div-double/2addr v5, v9

    .line 83
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    mul-double v11, v11, v3

    .line 84
    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    mul-double v3, v3, v5

    const v5, 0x60fef5

    int-to-double v5, v5

    const/16 v13, 0x53a4    # 3.0005E-41f

    int-to-double v13, v13

    const-string v15, "location"

    .line 87
    invoke-static {v2, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Ltop/niunaijun/blackbox/entity/location/BLocation;->getLatitude()D

    move-result-wide v15

    const-wide v17, 0x4056800000000000L    # 90.0

    sub-double v15, v17, v15

    mul-double v13, v13, v15

    div-double v13, v13, v17

    add-double/2addr v5, v13

    .line 88
    invoke-virtual {v2}, Ltop/niunaijun/blackbox/entity/location/BLocation;->getLatitude()D

    move-result-wide v13

    mul-double v13, v13, v7

    const/16 v15, 0xb4

    int-to-double v9, v15

    div-double/2addr v13, v9

    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    mul-double v9, v9, v5

    div-double/2addr v11, v9

    .line 90
    invoke-virtual {v2}, Ltop/niunaijun/blackbox/entity/location/BLocation;->getLongitude()D

    move-result-wide v9

    mul-double v9, v9, v7

    const-wide v13, 0x4066800000000000L    # 180.0

    div-double/2addr v9, v13

    add-double/2addr v11, v9

    mul-double v11, v11, v13

    div-double/2addr v11, v7

    div-double/2addr v3, v5

    .line 92
    invoke-virtual {v2}, Ltop/niunaijun/blackbox/entity/location/BLocation;->getLatitude()D

    move-result-wide v5

    mul-double v5, v5, v7

    div-double/2addr v5, v13

    add-double/2addr v3, v5

    mul-double v3, v3, v13

    div-double/2addr v3, v7

    .line 93
    new-instance v2, Ltop/niunaijun/blackbox/entity/location/BLocation;

    invoke-direct {v2, v3, v4, v11, v12}, Ltop/niunaijun/blackbox/entity/location/BLocation;-><init>(DD)V

    .line 95
    invoke-static {}, Ltop/niunaijun/blackbox/fake/frameworks/BLocationManager;->get()Ltop/niunaijun/blackbox/fake/frameworks/BLocationManager;

    move-result-object v3

    invoke-virtual {v3, v1, v0, v2}, Ltop/niunaijun/blackbox/fake/frameworks/BLocationManager;->setLocation(ILjava/lang/String;Ltop/niunaijun/blackbox/entity/location/BLocation;)V

    return-void
.end method

.method private final initFloatView()Lcom/imuxuan/floatingview/FloatingMagnetView;
    .registers 4

    .line 66
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const v1, 0x800013

    .line 71
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 72
    new-instance v1, Ltop/niunaijun/blackboxa/widget/EnFloatView;

    sget-object v2, Ltop/niunaijun/blackboxa/app/App;->Companion:Ltop/niunaijun/blackboxa/app/App$Companion;

    invoke-virtual {v2}, Ltop/niunaijun/blackboxa/app/App$Companion;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Ltop/niunaijun/blackboxa/widget/EnFloatView;-><init>(Landroid/content/Context;)V

    .line 73
    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v0}, Ltop/niunaijun/blackboxa/widget/EnFloatView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 75
    invoke-static {}, Lcom/imuxuan/floatingview/FloatingView;->get()Lcom/imuxuan/floatingview/FloatingView;

    move-result-object v0

    check-cast v1, Lcom/imuxuan/floatingview/FloatingMagnetView;

    invoke-virtual {v0, v1}, Lcom/imuxuan/floatingview/FloatingView;->customView(Lcom/imuxuan/floatingview/FloatingMagnetView;)Lcom/imuxuan/floatingview/FloatingView;

    .line 77
    invoke-static {}, Lcom/imuxuan/floatingview/FloatingView;->get()Lcom/imuxuan/floatingview/FloatingView;

    move-result-object v0

    const-string v1, "FloatingView.get()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/imuxuan/floatingview/FloatingView;->getView()Lcom/imuxuan/floatingview/FloatingMagnetView;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final init(Landroid/app/Application;I)V
    .registers 5

    if-eqz p1, :cond_27

    .line 35
    invoke-static {}, Ltop/niunaijun/blackbox/fake/frameworks/BLocationManager;->isFakeLocationEnable()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_27

    .line 39
    :cond_9
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/app/rocker/RockerManager;->initFloatView()Lcom/imuxuan/floatingview/FloatingMagnetView;

    move-result-object v0

    .line 41
    instance-of v1, v0, Ltop/niunaijun/blackboxa/widget/EnFloatView;

    if-eqz v1, :cond_1d

    .line 42
    check-cast v0, Ltop/niunaijun/blackboxa/widget/EnFloatView;

    new-instance v1, Ltop/niunaijun/blackboxa/app/rocker/RockerManager$init$1;

    invoke-direct {v1, p1, p2}, Ltop/niunaijun/blackboxa/app/rocker/RockerManager$init$1;-><init>(Landroid/app/Application;I)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-virtual {v0, v1}, Ltop/niunaijun/blackboxa/widget/EnFloatView;->setListener(Lkotlin/jvm/functions/Function2;)V

    .line 48
    :cond_1d
    new-instance p2, Ltop/niunaijun/blackboxa/app/rocker/RockerManager$init$2;

    invoke-direct {p2}, Ltop/niunaijun/blackboxa/app/rocker/RockerManager$init$2;-><init>()V

    check-cast p2, Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-virtual {p1, p2}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_27
    :goto_27
    return-void
.end method

###### Class top.niunaijun.blackboxa.app.rocker.RockerManager.AnonymousClass1 (top.niunaijun.blackboxa.app.rocker.RockerManager$init$1)
.class final Ltop/niunaijun/blackboxa/app/rocker/RockerManager$init$1;
.super Lkotlin/jvm/internal/Lambda;
.source "RockerManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/app/rocker/RockerManager;->init(Landroid/app/Application;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Ljava/lang/Float;",
        "Ljava/lang/Float;",
        "Lkotlin/Unit;",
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
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "angle",
        "",
        "distance",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic $application:Landroid/app/Application;

.field final synthetic $userId:I


# direct methods
.method constructor <init>(Landroid/app/Application;I)V
    .registers 3

    iput-object p1, p0, Ltop/niunaijun/blackboxa/app/rocker/RockerManager$init$1;->$application:Landroid/app/Application;

    iput p2, p0, Ltop/niunaijun/blackboxa/app/rocker/RockerManager$init$1;->$userId:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 24
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p2

    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/app/rocker/RockerManager$init$1;->invoke(FF)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(FF)V
    .registers 6

    .line 43
    sget-object v0, Ltop/niunaijun/blackboxa/app/rocker/RockerManager;->INSTANCE:Ltop/niunaijun/blackboxa/app/rocker/RockerManager;

    iget-object v1, p0, Ltop/niunaijun/blackboxa/app/rocker/RockerManager$init$1;->$application:Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "application.packageName"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget v2, p0, Ltop/niunaijun/blackboxa/app/rocker/RockerManager$init$1;->$userId:I

    invoke-static {v0, p2, p1, v1, v2}, Ltop/niunaijun/blackboxa/app/rocker/RockerManager;->access$changeLocation(Ltop/niunaijun/blackboxa/app/rocker/RockerManager;FFLjava/lang/String;I)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.app.rocker.RockerManager.AnonymousClass2 (top.niunaijun.blackboxa.app.rocker.RockerManager$init$2)
.class public final Ltop/niunaijun/blackboxa/app/rocker/RockerManager$init$2;
.super Ljava/lang/Object;
.source "RockerManager.kt"

# interfaces
.implements Ltop/niunaijun/blackboxa/app/rocker/BaseActivityLifecycleCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/app/rocker/RockerManager;->init(Landroid/app/Application;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0007"
    }
    d2 = {
        "top/niunaijun/blackboxa/app/rocker/RockerManager$init$2",
        "Ltop/niunaijun/blackboxa/app/rocker/BaseActivityLifecycleCallback;",
        "onActivityStarted",
        "",
        "activity",
        "Landroid/app/Activity;",
        "onActivityStopped",
        "app_BlackBox64Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 4

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    invoke-static {p0, p1, p2}, Ltop/niunaijun/blackboxa/app/rocker/BaseActivityLifecycleCallback$DefaultImpls;->onActivityCreated(Ltop/niunaijun/blackboxa/app/rocker/BaseActivityLifecycleCallback;Landroid/app/Activity;Landroid/os/Bundle;)V

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 3

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    invoke-static {p0, p1}, Ltop/niunaijun/blackboxa/app/rocker/BaseActivityLifecycleCallback$DefaultImpls;->onActivityDestroyed(Ltop/niunaijun/blackboxa/app/rocker/BaseActivityLifecycleCallback;Landroid/app/Activity;)V

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 3

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    invoke-static {p0, p1}, Ltop/niunaijun/blackboxa/app/rocker/BaseActivityLifecycleCallback$DefaultImpls;->onActivityPaused(Ltop/niunaijun/blackboxa/app/rocker/BaseActivityLifecycleCallback;Landroid/app/Activity;)V

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 3

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    invoke-static {p0, p1}, Ltop/niunaijun/blackboxa/app/rocker/BaseActivityLifecycleCallback$DefaultImpls;->onActivityResumed(Ltop/niunaijun/blackboxa/app/rocker/BaseActivityLifecycleCallback;Landroid/app/Activity;)V

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 4

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    invoke-static {p0, p1, p2}, Ltop/niunaijun/blackboxa/app/rocker/BaseActivityLifecycleCallback$DefaultImpls;->onActivitySaveInstanceState(Ltop/niunaijun/blackboxa/app/rocker/BaseActivityLifecycleCallback;Landroid/app/Activity;Landroid/os/Bundle;)V

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 3

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    invoke-static {p0, p1}, Ltop/niunaijun/blackboxa/app/rocker/BaseActivityLifecycleCallback$DefaultImpls;->onActivityStarted(Ltop/niunaijun/blackboxa/app/rocker/BaseActivityLifecycleCallback;Landroid/app/Activity;)V

    .line 52
    invoke-static {}, Lcom/imuxuan/floatingview/FloatingView;->get()Lcom/imuxuan/floatingview/FloatingView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/imuxuan/floatingview/FloatingView;->attach(Landroid/app/Activity;)Lcom/imuxuan/floatingview/FloatingView;

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 3

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    invoke-static {p0, p1}, Ltop/niunaijun/blackboxa/app/rocker/BaseActivityLifecycleCallback$DefaultImpls;->onActivityStopped(Ltop/niunaijun/blackboxa/app/rocker/BaseActivityLifecycleCallback;Landroid/app/Activity;)V

    .line 57
    invoke-static {}, Lcom/imuxuan/floatingview/FloatingView;->get()Lcom/imuxuan/floatingview/FloatingView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/imuxuan/floatingview/FloatingView;->detach(Landroid/app/Activity;)Lcom/imuxuan/floatingview/FloatingView;

    return-void
.end method
