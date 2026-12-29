###### Class top.niunaijun.blackboxa.view.fake.FakeLocationViewModel (top.niunaijun.blackboxa.view.fake.FakeLocationViewModel)
.class public final Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;
.super Ltop/niunaijun/blackboxa/view/base/BaseViewModel;
.source "FakeLocationViewModel.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u000e\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eJ\u001e\u0010\u000f\u001a\u00020\u000c2\u0006\u0010\u0010\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014J\u001e\u0010\u0015\u001a\u00020\u000c2\u0006\u0010\u0010\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0016\u001a\u00020\u000eR\u001d\u0010\u0005\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00080\u00070\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0017"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;",
        "Ltop/niunaijun/blackboxa/view/base/BaseViewModel;",
        "mRepo",
        "Ltop/niunaijun/blackboxa/data/FakeLocationRepository;",
        "(Ltop/niunaijun/blackboxa/data/FakeLocationRepository;)V",
        "appsLiveData",
        "Landroidx/lifecycle/MutableLiveData;",
        "",
        "Ltop/niunaijun/blackboxa/bean/FakeLocationBean;",
        "getAppsLiveData",
        "()Landroidx/lifecycle/MutableLiveData;",
        "getInstallAppList",
        "",
        "userID",
        "",
        "setLocation",
        "userId",
        "pkg",
        "",
        "location",
        "Ltop/niunaijun/blackbox/entity/location/BLocation;",
        "setPattern",
        "pattern",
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
            "Ltop/niunaijun/blackboxa/bean/FakeLocationBean;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mRepo:Ltop/niunaijun/blackboxa/data/FakeLocationRepository;


# direct methods
.method public constructor <init>(Ltop/niunaijun/blackboxa/data/FakeLocationRepository;)V
    .registers 3

    const-string v0, "mRepo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/base/BaseViewModel;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;->mRepo:Ltop/niunaijun/blackboxa/data/FakeLocationRepository;

    .line 16
    new-instance p1, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {p1}, Landroidx/lifecycle/MutableLiveData;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;->appsLiveData:Landroidx/lifecycle/MutableLiveData;

    return-void
.end method

.method public static final synthetic access$getMRepo$p(Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;)Ltop/niunaijun/blackboxa/data/FakeLocationRepository;
    .registers 1

    .line 14
    iget-object p0, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;->mRepo:Ltop/niunaijun/blackboxa/data/FakeLocationRepository;

    return-object p0
.end method


# virtual methods
.method public final getAppsLiveData()Landroidx/lifecycle/MutableLiveData;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/lifecycle/MutableLiveData<",
            "Ljava/util/List<",
            "Ltop/niunaijun/blackboxa/bean/FakeLocationBean;",
            ">;>;"
        }
    .end annotation

    .line 16
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;->appsLiveData:Landroidx/lifecycle/MutableLiveData;

    return-object v0
.end method

.method public final getInstallAppList(I)V
    .registers 4

    .line 20
    new-instance v0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$getInstallAppList$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$getInstallAppList$1;-><init>(Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;ILkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;->launchOnUI(Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

.method public final setLocation(ILjava/lang/String;Ltop/niunaijun/blackbox/entity/location/BLocation;)V
    .registers 11

    const-string v0, "pkg"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "location"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    new-instance v0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;

    const/4 v6, 0x0

    move-object v1, v0

    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v1 .. v6}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;-><init>(Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;ILjava/lang/String;Ltop/niunaijun/blackbox/entity/location/BLocation;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;->launchOnUI(Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

.method public final setPattern(ILjava/lang/String;I)V
    .registers 11

    const-string v0, "pkg"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    new-instance v0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;

    const/4 v6, 0x0

    move-object v1, v0

    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v1 .. v6}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;-><init>(Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;ILjava/lang/String;ILkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;->launchOnUI(Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.fake.FakeLocationViewModel.AnonymousClass1 (top.niunaijun.blackboxa.view.fake.FakeLocationViewModel$getInstallAppList$1)
.class final Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$getInstallAppList$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "FakeLocationViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;->getInstallAppList(I)V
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
    c = "top.niunaijun.blackboxa.view.fake.FakeLocationViewModel$getInstallAppList$1"
    f = "FakeLocationViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $userID:I

.field label:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;ILkotlin/coroutines/Continuation;)V
    .registers 4

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$getInstallAppList$1;->this$0:Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;

    iput p2, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$getInstallAppList$1;->$userID:I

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

    new-instance p1, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$getInstallAppList$1;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$getInstallAppList$1;->this$0:Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;

    iget v1, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$getInstallAppList$1;->$userID:I

    invoke-direct {p1, v0, v1, p2}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$getInstallAppList$1;-><init>(Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$getInstallAppList$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$getInstallAppList$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$getInstallAppList$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 20
    iget v0, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$getInstallAppList$1;->label:I

    if-nez v0, :cond_1e

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 21
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$getInstallAppList$1;->this$0:Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;->access$getMRepo$p(Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;)Ltop/niunaijun/blackboxa/data/FakeLocationRepository;

    move-result-object p1

    iget v0, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$getInstallAppList$1;->$userID:I

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$getInstallAppList$1;->this$0:Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;

    invoke-virtual {v1}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;->getAppsLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ltop/niunaijun/blackboxa/data/FakeLocationRepository;->getInstalledAppList(ILandroidx/lifecycle/MutableLiveData;)V

    .line 22
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_1e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class top.niunaijun.blackboxa.view.fake.FakeLocationViewModel.C02151 (top.niunaijun.blackboxa.view.fake.FakeLocationViewModel$setLocation$1)
.class final Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "FakeLocationViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;->setLocation(ILjava/lang/String;Ltop/niunaijun/blackbox/entity/location/BLocation;)V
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
    c = "top.niunaijun.blackboxa.view.fake.FakeLocationViewModel$setLocation$1"
    f = "FakeLocationViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $location:Ltop/niunaijun/blackbox/entity/location/BLocation;

.field final synthetic $pkg:Ljava/lang/String;

.field final synthetic $userId:I

.field label:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;ILjava/lang/String;Ltop/niunaijun/blackbox/entity/location/BLocation;Lkotlin/coroutines/Continuation;)V
    .registers 6

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;->this$0:Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;

    iput p2, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;->$userId:I

    iput-object p3, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;->$pkg:Ljava/lang/String;

    iput-object p4, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;->$location:Ltop/niunaijun/blackbox/entity/location/BLocation;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 9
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

    new-instance p1, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;->this$0:Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;

    iget v2, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;->$userId:I

    iget-object v3, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;->$pkg:Ljava/lang/String;

    iget-object v4, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;->$location:Ltop/niunaijun/blackbox/entity/location/BLocation;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;-><init>(Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;ILjava/lang/String;Ltop/niunaijun/blackbox/entity/location/BLocation;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 32
    iget v0, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;->label:I

    if-nez v0, :cond_1c

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 33
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;->this$0:Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;->access$getMRepo$p(Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;)Ltop/niunaijun/blackboxa/data/FakeLocationRepository;

    move-result-object p1

    iget v0, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;->$userId:I

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;->$pkg:Ljava/lang/String;

    iget-object v2, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setLocation$1;->$location:Ltop/niunaijun/blackbox/entity/location/BLocation;

    invoke-virtual {p1, v0, v1, v2}, Ltop/niunaijun/blackboxa/data/FakeLocationRepository;->setLocation(ILjava/lang/String;Ltop/niunaijun/blackbox/entity/location/BLocation;)V

    .line 34
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_1c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class top.niunaijun.blackboxa.view.fake.FakeLocationViewModel.C02161 (top.niunaijun.blackboxa.view.fake.FakeLocationViewModel$setPattern$1)
.class final Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "FakeLocationViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;->setPattern(ILjava/lang/String;I)V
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
    c = "top.niunaijun.blackboxa.view.fake.FakeLocationViewModel$setPattern$1"
    f = "FakeLocationViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $pattern:I

.field final synthetic $pkg:Ljava/lang/String;

.field final synthetic $userId:I

.field label:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;ILjava/lang/String;ILkotlin/coroutines/Continuation;)V
    .registers 6

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;->this$0:Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;

    iput p2, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;->$userId:I

    iput-object p3, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;->$pkg:Ljava/lang/String;

    iput p4, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;->$pattern:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 9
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

    new-instance p1, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;->this$0:Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;

    iget v2, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;->$userId:I

    iget-object v3, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;->$pkg:Ljava/lang/String;

    iget v4, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;->$pattern:I

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;-><init>(Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;ILjava/lang/String;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 26
    iget v0, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;->label:I

    if-nez v0, :cond_1c

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 27
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;->this$0:Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;->access$getMRepo$p(Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;)Ltop/niunaijun/blackboxa/data/FakeLocationRepository;

    move-result-object p1

    iget v0, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;->$userId:I

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;->$pkg:Ljava/lang/String;

    iget v2, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel$setPattern$1;->$pattern:I

    invoke-virtual {p1, v0, v1, v2}, Ltop/niunaijun/blackboxa/data/FakeLocationRepository;->setPattern(ILjava/lang/String;I)V

    .line 28
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_1c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
