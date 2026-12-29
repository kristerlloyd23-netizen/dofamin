###### Class top.niunaijun.blackboxa.view.xp.XpViewModel (top.niunaijun.blackboxa.view.xp.XpViewModel)
.class public final Ltop/niunaijun/blackboxa/view/xp/XpViewModel;
.super Ltop/niunaijun/blackboxa/view/base/BaseViewModel;
.source "XpViewModel.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0006\u0010\u000e\u001a\u00020\u000fJ\u000e\u0010\u0010\u001a\u00020\u000f2\u0006\u0010\u0011\u001a\u00020\u000cJ\u000e\u0010\u0012\u001a\u00020\u000f2\u0006\u0010\u0013\u001a\u00020\u000cR\u001d\u0010\u0005\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00080\u00070\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\n\u00a8\u0006\u0014"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/xp/XpViewModel;",
        "Ltop/niunaijun/blackboxa/view/base/BaseViewModel;",
        "repo",
        "Ltop/niunaijun/blackboxa/data/XpRepository;",
        "(Ltop/niunaijun/blackboxa/data/XpRepository;)V",
        "appsLiveData",
        "Landroidx/lifecycle/MutableLiveData;",
        "",
        "Ltop/niunaijun/blackboxa/bean/XpModuleInfo;",
        "getAppsLiveData",
        "()Landroidx/lifecycle/MutableLiveData;",
        "resultLiveData",
        "",
        "getResultLiveData",
        "getInstalledModule",
        "",
        "installModule",
        "source",
        "unInstallModule",
        "packageName",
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
            "Ltop/niunaijun/blackboxa/bean/XpModuleInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private final repo:Ltop/niunaijun/blackboxa/data/XpRepository;

.field private final resultLiveData:Landroidx/lifecycle/MutableLiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/MutableLiveData<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ltop/niunaijun/blackboxa/data/XpRepository;)V
    .registers 3

    const-string v0, "repo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/base/BaseViewModel;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->repo:Ltop/niunaijun/blackboxa/data/XpRepository;

    .line 16
    new-instance p1, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {p1}, Landroidx/lifecycle/MutableLiveData;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->appsLiveData:Landroidx/lifecycle/MutableLiveData;

    .line 18
    new-instance p1, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {p1}, Landroidx/lifecycle/MutableLiveData;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->resultLiveData:Landroidx/lifecycle/MutableLiveData;

    return-void
.end method

.method public static final synthetic access$getRepo$p(Ltop/niunaijun/blackboxa/view/xp/XpViewModel;)Ltop/niunaijun/blackboxa/data/XpRepository;
    .registers 1

    .line 14
    iget-object p0, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->repo:Ltop/niunaijun/blackboxa/data/XpRepository;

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
            "Ltop/niunaijun/blackboxa/bean/XpModuleInfo;",
            ">;>;"
        }
    .end annotation

    .line 16
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->appsLiveData:Landroidx/lifecycle/MutableLiveData;

    return-object v0
.end method

.method public final getInstalledModule()V
    .registers 3

    .line 21
    new-instance v0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$getInstalledModule$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$getInstalledModule$1;-><init>(Ltop/niunaijun/blackboxa/view/xp/XpViewModel;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->launchOnUI(Lkotlin/jvm/functions/Function2;)V

    return-void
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
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->resultLiveData:Landroidx/lifecycle/MutableLiveData;

    return-object v0
.end method

.method public final installModule(Ljava/lang/String;)V
    .registers 4

    const-string v0, "source"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    new-instance v0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$installModule$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$installModule$1;-><init>(Ltop/niunaijun/blackboxa/view/xp/XpViewModel;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->launchOnUI(Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

.method public final unInstallModule(Ljava/lang/String;)V
    .registers 4

    const-string v0, "packageName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    new-instance v0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$unInstallModule$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$unInstallModule$1;-><init>(Ltop/niunaijun/blackboxa/view/xp/XpViewModel;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->launchOnUI(Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.xp.XpViewModel.AnonymousClass1 (top.niunaijun.blackboxa.view.xp.XpViewModel$getInstalledModule$1)
.class final Ltop/niunaijun/blackboxa/view/xp/XpViewModel$getInstalledModule$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "XpViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->getInstalledModule()V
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
    c = "top.niunaijun.blackboxa.view.xp.XpViewModel$getInstalledModule$1"
    f = "XpViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/xp/XpViewModel;Lkotlin/coroutines/Continuation;)V
    .registers 3

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$getInstalledModule$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 4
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

    new-instance p1, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$getInstalledModule$1;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$getInstalledModule$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    invoke-direct {p1, v0, p2}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$getInstalledModule$1;-><init>(Ltop/niunaijun/blackboxa/view/xp/XpViewModel;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$getInstalledModule$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$getInstalledModule$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$getInstalledModule$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 21
    iget v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$getInstalledModule$1;->label:I

    if-nez v0, :cond_1c

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 22
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$getInstalledModule$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->access$getRepo$p(Ltop/niunaijun/blackboxa/view/xp/XpViewModel;)Ltop/niunaijun/blackboxa/data/XpRepository;

    move-result-object p1

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$getInstalledModule$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->getAppsLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {p1, v0}, Ltop/niunaijun/blackboxa/data/XpRepository;->getInstallModules(Landroidx/lifecycle/MutableLiveData;)V

    .line 23
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_1c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class top.niunaijun.blackboxa.view.xp.XpViewModel.C02331 (top.niunaijun.blackboxa.view.xp.XpViewModel$installModule$1)
.class final Ltop/niunaijun/blackboxa/view/xp/XpViewModel$installModule$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "XpViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->installModule(Ljava/lang/String;)V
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
    c = "top.niunaijun.blackboxa.view.xp.XpViewModel$installModule$1"
    f = "XpViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $source:Ljava/lang/String;

.field label:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/xp/XpViewModel;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .registers 4

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$installModule$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    iput-object p2, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$installModule$1;->$source:Ljava/lang/String;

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

    new-instance p1, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$installModule$1;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$installModule$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$installModule$1;->$source:Ljava/lang/String;

    invoke-direct {p1, v0, v1, p2}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$installModule$1;-><init>(Ltop/niunaijun/blackboxa/view/xp/XpViewModel;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$installModule$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$installModule$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$installModule$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 27
    iget v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$installModule$1;->label:I

    if-nez v0, :cond_1e

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 28
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$installModule$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->access$getRepo$p(Ltop/niunaijun/blackboxa/view/xp/XpViewModel;)Ltop/niunaijun/blackboxa/data/XpRepository;

    move-result-object p1

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$installModule$1;->$source:Ljava/lang/String;

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$installModule$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    invoke-virtual {v1}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->getResultLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ltop/niunaijun/blackboxa/data/XpRepository;->installModule(Ljava/lang/String;Landroidx/lifecycle/MutableLiveData;)V

    .line 29
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_1e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class top.niunaijun.blackboxa.view.xp.XpViewModel.C02341 (top.niunaijun.blackboxa.view.xp.XpViewModel$unInstallModule$1)
.class final Ltop/niunaijun/blackboxa/view/xp/XpViewModel$unInstallModule$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "XpViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->unInstallModule(Ljava/lang/String;)V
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
    c = "top.niunaijun.blackboxa.view.xp.XpViewModel$unInstallModule$1"
    f = "XpViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $packageName:Ljava/lang/String;

.field label:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/xp/XpViewModel;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .registers 4

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$unInstallModule$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    iput-object p2, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$unInstallModule$1;->$packageName:Ljava/lang/String;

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

    new-instance p1, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$unInstallModule$1;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$unInstallModule$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$unInstallModule$1;->$packageName:Ljava/lang/String;

    invoke-direct {p1, v0, v1, p2}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$unInstallModule$1;-><init>(Ltop/niunaijun/blackboxa/view/xp/XpViewModel;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$unInstallModule$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$unInstallModule$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$unInstallModule$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 34
    iget v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$unInstallModule$1;->label:I

    if-nez v0, :cond_1e

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 35
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$unInstallModule$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->access$getRepo$p(Ltop/niunaijun/blackboxa/view/xp/XpViewModel;)Ltop/niunaijun/blackboxa/data/XpRepository;

    move-result-object p1

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$unInstallModule$1;->$packageName:Ljava/lang/String;

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel$unInstallModule$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    invoke-virtual {v1}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->getResultLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ltop/niunaijun/blackboxa/data/XpRepository;->unInstallModule(Ljava/lang/String;Landroidx/lifecycle/MutableLiveData;)V

    .line 36
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_1e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
