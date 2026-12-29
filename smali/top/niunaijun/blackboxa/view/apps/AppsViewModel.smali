###### Class top.niunaijun.blackboxa.view.apps.AppsViewModel (top.niunaijun.blackboxa.view.apps.AppsViewModel)
.class public final Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;
.super Ltop/niunaijun/blackboxa/view/base/BaseViewModel;
.source "AppsViewModel.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\t\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0016\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u000f2\u0006\u0010\u0016\u001a\u00020\u0017J\u000e\u0010\u0018\u001a\u00020\u00142\u0006\u0010\u0019\u001a\u00020\u0017J\u0016\u0010\u001a\u001a\u00020\u00142\u0006\u0010\u001b\u001a\u00020\u000f2\u0006\u0010\u0016\u001a\u00020\u0017J\u0016\u0010\u001c\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u000f2\u0006\u0010\u0016\u001a\u00020\u0017J\u0016\u0010\u001d\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u000f2\u0006\u0010\u0016\u001a\u00020\u0017J\u001c\u0010\u001e\u001a\u00020\u00142\u0006\u0010\u0016\u001a\u00020\u00172\u000c\u0010\u001f\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007R\u001d\u0010\u0005\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00080\u00070\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0017\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\nR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\nR\u0017\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\n\u00a8\u0006 "
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;",
        "Ltop/niunaijun/blackboxa/view/base/BaseViewModel;",
        "repo",
        "Ltop/niunaijun/blackboxa/data/AppsRepository;",
        "(Ltop/niunaijun/blackboxa/data/AppsRepository;)V",
        "appsLiveData",
        "Landroidx/lifecycle/MutableLiveData;",
        "",
        "Ltop/niunaijun/blackboxa/bean/AppInfo;",
        "getAppsLiveData",
        "()Landroidx/lifecycle/MutableLiveData;",
        "launchLiveData",
        "",
        "getLaunchLiveData",
        "resultLiveData",
        "",
        "getResultLiveData",
        "updateSortLiveData",
        "getUpdateSortLiveData",
        "clearApkData",
        "",
        "packageName",
        "userID",
        "",
        "getInstalledApps",
        "userId",
        "install",
        "source",
        "launchApk",
        "unInstall",
        "updateApkOrder",
        "dataList",
        "app_BlackBox64Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field private final appsLiveData:Landroidx/lifecycle/MutableLiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/MutableLiveData<",
            "Ljava/util/List<",
            "Ltop/niunaijun/blackboxa/bean/AppInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private final launchLiveData:Landroidx/lifecycle/MutableLiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/MutableLiveData<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final repo:Ltop/niunaijun/blackboxa/data/AppsRepository;

.field private final resultLiveData:Landroidx/lifecycle/MutableLiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/MutableLiveData<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final updateSortLiveData:Landroidx/lifecycle/MutableLiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/MutableLiveData<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ltop/niunaijun/blackboxa/data/AppsRepository;)V
    .registers 3

    const-string v0, "repo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/base/BaseViewModel;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->repo:Ltop/niunaijun/blackboxa/data/AppsRepository;

    .line 16
    new-instance p1, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {p1}, Landroidx/lifecycle/MutableLiveData;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->appsLiveData:Landroidx/lifecycle/MutableLiveData;

    .line 18
    new-instance p1, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {p1}, Landroidx/lifecycle/MutableLiveData;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->resultLiveData:Landroidx/lifecycle/MutableLiveData;

    .line 20
    new-instance p1, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {p1}, Landroidx/lifecycle/MutableLiveData;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->launchLiveData:Landroidx/lifecycle/MutableLiveData;

    .line 23
    new-instance p1, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {p1}, Landroidx/lifecycle/MutableLiveData;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->updateSortLiveData:Landroidx/lifecycle/MutableLiveData;

    return-void
.end method

.method public static final synthetic access$getRepo$p(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;)Ltop/niunaijun/blackboxa/data/AppsRepository;
    .registers 1

    .line 14
    iget-object p0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->repo:Ltop/niunaijun/blackboxa/data/AppsRepository;

    return-object p0
.end method


# virtual methods
.method public final clearApkData(Ljava/lang/String;I)V
    .registers 5

    const-string v0, "packageName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    new-instance v0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$clearApkData$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$clearApkData$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;Ljava/lang/String;ILkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->launchOnUI(Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

.method public final getAppsLiveData()Landroidx/lifecycle/MutableLiveData;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/lifecycle/MutableLiveData<",
            "Ljava/util/List<",
            "Ltop/niunaijun/blackboxa/bean/AppInfo;",
            ">;>;"
        }
    .end annotation

    .line 16
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->appsLiveData:Landroidx/lifecycle/MutableLiveData;

    return-object v0
.end method

.method public final getInstalledApps(I)V
    .registers 4

    .line 26
    new-instance v0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$getInstalledApps$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$getInstalledApps$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;ILkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->launchOnUI(Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

.method public final getLaunchLiveData()Landroidx/lifecycle/MutableLiveData;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/lifecycle/MutableLiveData<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 20
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->launchLiveData:Landroidx/lifecycle/MutableLiveData;

    return-object v0
.end method

.method public final getResultLiveData()Landroidx/lifecycle/MutableLiveData;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/lifecycle/MutableLiveData<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 18
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->resultLiveData:Landroidx/lifecycle/MutableLiveData;

    return-object v0
.end method

.method public final getUpdateSortLiveData()Landroidx/lifecycle/MutableLiveData;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/lifecycle/MutableLiveData<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 23
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->updateSortLiveData:Landroidx/lifecycle/MutableLiveData;

    return-object v0
.end method

.method public final install(Ljava/lang/String;I)V
    .registers 5

    const-string v0, "source"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    new-instance v0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$install$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$install$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;Ljava/lang/String;ILkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->launchOnUI(Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

.method public final launchApk(Ljava/lang/String;I)V
    .registers 5

    const-string v0, "packageName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    new-instance v0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$launchApk$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$launchApk$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;Ljava/lang/String;ILkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->launchOnUI(Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

.method public final unInstall(Ljava/lang/String;I)V
    .registers 5

    const-string v0, "packageName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    new-instance v0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$unInstall$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$unInstall$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;Ljava/lang/String;ILkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->launchOnUI(Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

.method public final updateApkOrder(ILjava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ltop/niunaijun/blackboxa/bean/AppInfo;",
            ">;)V"
        }
    .end annotation

    const-string v0, "dataList"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    new-instance v0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$updateApkOrder$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$updateApkOrder$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;ILjava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->launchOnUI(Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsViewModel.AnonymousClass1 (top.niunaijun.blackboxa.view.apps.AppsViewModel$clearApkData$1)
.class final Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$clearApkData$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AppsViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->clearApkData(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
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
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@\u00a2\u0006\u0004\u0008\u0003\u0010\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;",
        "invoke",
        "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "top.niunaijun.blackboxa.view.apps.AppsViewModel$clearApkData$1"
    f = "AppsViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $packageName:Ljava/lang/String;

.field final synthetic $userID:I

.field label:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;Ljava/lang/String;ILkotlin/coroutines/Continuation;)V
    .registers 5

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$clearApkData$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    iput-object p2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$clearApkData$1;->$packageName:Ljava/lang/String;

    iput p3, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$clearApkData$1;->$userID:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    const-string p1, "completion"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$clearApkData$1;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$clearApkData$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$clearApkData$1;->$packageName:Ljava/lang/String;

    iget v2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$clearApkData$1;->$userID:I

    invoke-direct {p1, v0, v1, v2, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$clearApkData$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;Ljava/lang/String;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$clearApkData$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$clearApkData$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$clearApkData$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 44
    iget v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$clearApkData$1;->label:I

    if-nez v0, :cond_20

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 45
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$clearApkData$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->access$getRepo$p(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;)Ltop/niunaijun/blackboxa/data/AppsRepository;

    move-result-object p1

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$clearApkData$1;->$packageName:Ljava/lang/String;

    iget v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$clearApkData$1;->$userID:I

    iget-object v2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$clearApkData$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    invoke-virtual {v2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->getResultLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {p1, v0, v1, v2}, Ltop/niunaijun/blackboxa/data/AppsRepository;->clearApkData(Ljava/lang/String;ILandroidx/lifecycle/MutableLiveData;)V

    .line 46
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_20
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsViewModel.C02091 (top.niunaijun.blackboxa.view.apps.AppsViewModel$getInstalledApps$1)
.class final Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$getInstalledApps$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AppsViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->getInstalledApps(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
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
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@\u00a2\u0006\u0004\u0008\u0003\u0010\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;",
        "invoke",
        "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "top.niunaijun.blackboxa.view.apps.AppsViewModel$getInstalledApps$1"
    f = "AppsViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $userId:I

.field label:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;ILkotlin/coroutines/Continuation;)V
    .registers 4

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$getInstalledApps$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    iput p2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$getInstalledApps$1;->$userId:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    const-string p1, "completion"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$getInstalledApps$1;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$getInstalledApps$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    iget v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$getInstalledApps$1;->$userId:I

    invoke-direct {p1, v0, v1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$getInstalledApps$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$getInstalledApps$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$getInstalledApps$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$getInstalledApps$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 26
    iget v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$getInstalledApps$1;->label:I

    if-nez v0, :cond_1e

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 27
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$getInstalledApps$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->access$getRepo$p(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;)Ltop/niunaijun/blackboxa/data/AppsRepository;

    move-result-object p1

    iget v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$getInstalledApps$1;->$userId:I

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$getInstalledApps$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    invoke-virtual {v1}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->getAppsLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ltop/niunaijun/blackboxa/data/AppsRepository;->getVmInstallList(ILandroidx/lifecycle/MutableLiveData;)V

    .line 28
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_1e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsViewModel.C02101 (top.niunaijun.blackboxa.view.apps.AppsViewModel$install$1)
.class final Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$install$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AppsViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->install(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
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
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@\u00a2\u0006\u0004\u0008\u0003\u0010\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;",
        "invoke",
        "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "top.niunaijun.blackboxa.view.apps.AppsViewModel$install$1"
    f = "AppsViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $source:Ljava/lang/String;

.field final synthetic $userID:I

.field label:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;Ljava/lang/String;ILkotlin/coroutines/Continuation;)V
    .registers 5

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$install$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    iput-object p2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$install$1;->$source:Ljava/lang/String;

    iput p3, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$install$1;->$userID:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    const-string p1, "completion"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$install$1;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$install$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$install$1;->$source:Ljava/lang/String;

    iget v2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$install$1;->$userID:I

    invoke-direct {p1, v0, v1, v2, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$install$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;Ljava/lang/String;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$install$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$install$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$install$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 32
    iget v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$install$1;->label:I

    if-nez v0, :cond_20

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 33
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$install$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->access$getRepo$p(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;)Ltop/niunaijun/blackboxa/data/AppsRepository;

    move-result-object p1

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$install$1;->$source:Ljava/lang/String;

    iget v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$install$1;->$userID:I

    iget-object v2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$install$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    invoke-virtual {v2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->getResultLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {p1, v0, v1, v2}, Ltop/niunaijun/blackboxa/data/AppsRepository;->installApk(Ljava/lang/String;ILandroidx/lifecycle/MutableLiveData;)V

    .line 34
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_20
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsViewModel.C02111 (top.niunaijun.blackboxa.view.apps.AppsViewModel$launchApk$1)
.class final Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$launchApk$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AppsViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->launchApk(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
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
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@\u00a2\u0006\u0004\u0008\u0003\u0010\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;",
        "invoke",
        "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "top.niunaijun.blackboxa.view.apps.AppsViewModel$launchApk$1"
    f = "AppsViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $packageName:Ljava/lang/String;

.field final synthetic $userID:I

.field label:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;Ljava/lang/String;ILkotlin/coroutines/Continuation;)V
    .registers 5

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$launchApk$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    iput-object p2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$launchApk$1;->$packageName:Ljava/lang/String;

    iput p3, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$launchApk$1;->$userID:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    const-string p1, "completion"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$launchApk$1;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$launchApk$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$launchApk$1;->$packageName:Ljava/lang/String;

    iget v2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$launchApk$1;->$userID:I

    invoke-direct {p1, v0, v1, v2, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$launchApk$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;Ljava/lang/String;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$launchApk$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$launchApk$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$launchApk$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 50
    iget v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$launchApk$1;->label:I

    if-nez v0, :cond_20

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 51
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$launchApk$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->access$getRepo$p(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;)Ltop/niunaijun/blackboxa/data/AppsRepository;

    move-result-object p1

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$launchApk$1;->$packageName:Ljava/lang/String;

    iget v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$launchApk$1;->$userID:I

    iget-object v2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$launchApk$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    invoke-virtual {v2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->getLaunchLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {p1, v0, v1, v2}, Ltop/niunaijun/blackboxa/data/AppsRepository;->launchApk(Ljava/lang/String;ILandroidx/lifecycle/MutableLiveData;)V

    .line 52
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_20
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsViewModel.C02121 (top.niunaijun.blackboxa.view.apps.AppsViewModel$unInstall$1)
.class final Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$unInstall$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AppsViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->unInstall(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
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
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@\u00a2\u0006\u0004\u0008\u0003\u0010\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;",
        "invoke",
        "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "top.niunaijun.blackboxa.view.apps.AppsViewModel$unInstall$1"
    f = "AppsViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $packageName:Ljava/lang/String;

.field final synthetic $userID:I

.field label:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;Ljava/lang/String;ILkotlin/coroutines/Continuation;)V
    .registers 5

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$unInstall$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    iput-object p2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$unInstall$1;->$packageName:Ljava/lang/String;

    iput p3, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$unInstall$1;->$userID:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    const-string p1, "completion"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$unInstall$1;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$unInstall$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$unInstall$1;->$packageName:Ljava/lang/String;

    iget v2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$unInstall$1;->$userID:I

    invoke-direct {p1, v0, v1, v2, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$unInstall$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;Ljava/lang/String;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$unInstall$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$unInstall$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$unInstall$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 38
    iget v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$unInstall$1;->label:I

    if-nez v0, :cond_20

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 39
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$unInstall$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->access$getRepo$p(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;)Ltop/niunaijun/blackboxa/data/AppsRepository;

    move-result-object p1

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$unInstall$1;->$packageName:Ljava/lang/String;

    iget v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$unInstall$1;->$userID:I

    iget-object v2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$unInstall$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    invoke-virtual {v2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->getResultLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {p1, v0, v1, v2}, Ltop/niunaijun/blackboxa/data/AppsRepository;->unInstall(Ljava/lang/String;ILandroidx/lifecycle/MutableLiveData;)V

    .line 40
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_20
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsViewModel.C02131 (top.niunaijun.blackboxa.view.apps.AppsViewModel$updateApkOrder$1)
.class final Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$updateApkOrder$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AppsViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->updateApkOrder(ILjava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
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
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@\u00a2\u0006\u0004\u0008\u0003\u0010\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;",
        "invoke",
        "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "top.niunaijun.blackboxa.view.apps.AppsViewModel$updateApkOrder$1"
    f = "AppsViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $dataList:Ljava/util/List;

.field final synthetic $userID:I

.field label:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;ILjava/util/List;Lkotlin/coroutines/Continuation;)V
    .registers 5

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$updateApkOrder$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    iput p2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$updateApkOrder$1;->$userID:I

    iput-object p3, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$updateApkOrder$1;->$dataList:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    const-string p1, "completion"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$updateApkOrder$1;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$updateApkOrder$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    iget v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$updateApkOrder$1;->$userID:I

    iget-object v2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$updateApkOrder$1;->$dataList:Ljava/util/List;

    invoke-direct {p1, v0, v1, v2, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$updateApkOrder$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;ILjava/util/List;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$updateApkOrder$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$updateApkOrder$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$updateApkOrder$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 56
    iget v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$updateApkOrder$1;->label:I

    if-nez v0, :cond_1a

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 57
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$updateApkOrder$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->access$getRepo$p(Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;)Ltop/niunaijun/blackboxa/data/AppsRepository;

    move-result-object p1

    iget v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$updateApkOrder$1;->$userID:I

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel$updateApkOrder$1;->$dataList:Ljava/util/List;

    invoke-virtual {p1, v0, v1}, Ltop/niunaijun/blackboxa/data/AppsRepository;->updateApkOrder(ILjava/util/List;)V

    .line 58
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_1a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
