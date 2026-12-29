###### Class top.niunaijun.blackboxa.view.gms.GmsViewModel (top.niunaijun.blackboxa.view.gms.GmsViewModel)
.class public final Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;
.super Ltop/niunaijun/blackboxa/view/base/BaseViewModel;
.source "GmsViewModel.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0006\u0010\u000e\u001a\u00020\u000fJ\u000e\u0010\u0010\u001a\u00020\u000f2\u0006\u0010\u0011\u001a\u00020\u0012J\u000e\u0010\u0013\u001a\u00020\u000f2\u0006\u0010\u0011\u001a\u00020\u0012R\u001d\u0010\u0005\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00080\u00070\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\n\u00a8\u0006\u0014"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;",
        "Ltop/niunaijun/blackboxa/view/base/BaseViewModel;",
        "mRepo",
        "Ltop/niunaijun/blackboxa/data/GmsRepository;",
        "(Ltop/niunaijun/blackboxa/data/GmsRepository;)V",
        "mInstalledLiveData",
        "Landroidx/lifecycle/MutableLiveData;",
        "",
        "Ltop/niunaijun/blackboxa/bean/GmsBean;",
        "getMInstalledLiveData",
        "()Landroidx/lifecycle/MutableLiveData;",
        "mUpdateInstalledLiveData",
        "Ltop/niunaijun/blackboxa/bean/GmsInstallBean;",
        "getMUpdateInstalledLiveData",
        "getInstalledUser",
        "",
        "installGms",
        "userID",
        "",
        "uninstallGms",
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
.field private final mInstalledLiveData:Landroidx/lifecycle/MutableLiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/MutableLiveData<",
            "Ljava/util/List<",
            "Ltop/niunaijun/blackboxa/bean/GmsBean;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mRepo:Ltop/niunaijun/blackboxa/data/GmsRepository;

.field private final mUpdateInstalledLiveData:Landroidx/lifecycle/MutableLiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/MutableLiveData<",
            "Ltop/niunaijun/blackboxa/bean/GmsInstallBean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ltop/niunaijun/blackboxa/data/GmsRepository;)V
    .registers 3

    const-string v0, "mRepo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/base/BaseViewModel;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->mRepo:Ltop/niunaijun/blackboxa/data/GmsRepository;

    .line 17
    new-instance p1, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {p1}, Landroidx/lifecycle/MutableLiveData;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->mInstalledLiveData:Landroidx/lifecycle/MutableLiveData;

    .line 19
    new-instance p1, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {p1}, Landroidx/lifecycle/MutableLiveData;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->mUpdateInstalledLiveData:Landroidx/lifecycle/MutableLiveData;

    return-void
.end method

.method public static final synthetic access$getMRepo$p(Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;)Ltop/niunaijun/blackboxa/data/GmsRepository;
    .registers 1

    .line 15
    iget-object p0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->mRepo:Ltop/niunaijun/blackboxa/data/GmsRepository;

    return-object p0
.end method


# virtual methods
.method public final getInstalledUser()V
    .registers 3

    .line 22
    new-instance v0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$getInstalledUser$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$getInstalledUser$1;-><init>(Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->launchOnUI(Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

.method public final getMInstalledLiveData()Landroidx/lifecycle/MutableLiveData;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/lifecycle/MutableLiveData<",
            "Ljava/util/List<",
            "Ltop/niunaijun/blackboxa/bean/GmsBean;",
            ">;>;"
        }
    .end annotation

    .line 17
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->mInstalledLiveData:Landroidx/lifecycle/MutableLiveData;

    return-object v0
.end method

.method public final getMUpdateInstalledLiveData()Landroidx/lifecycle/MutableLiveData;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/lifecycle/MutableLiveData<",
            "Ltop/niunaijun/blackboxa/bean/GmsInstallBean;",
            ">;"
        }
    .end annotation

    .line 19
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->mUpdateInstalledLiveData:Landroidx/lifecycle/MutableLiveData;

    return-object v0
.end method

.method public final installGms(I)V
    .registers 4

    .line 28
    new-instance v0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$installGms$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$installGms$1;-><init>(Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;ILkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->launchOnUI(Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

.method public final uninstallGms(I)V
    .registers 4

    .line 34
    new-instance v0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$uninstallGms$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$uninstallGms$1;-><init>(Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;ILkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->launchOnUI(Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.gms.GmsViewModel.AnonymousClass1 (top.niunaijun.blackboxa.view.gms.GmsViewModel$getInstalledUser$1)
.class final Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$getInstalledUser$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "GmsViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->getInstalledUser()V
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
    c = "top.niunaijun.blackboxa.view.gms.GmsViewModel$getInstalledUser$1"
    f = "GmsViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;Lkotlin/coroutines/Continuation;)V
    .registers 3

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$getInstalledUser$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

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

    new-instance p1, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$getInstalledUser$1;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$getInstalledUser$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    invoke-direct {p1, v0, p2}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$getInstalledUser$1;-><init>(Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$getInstalledUser$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$getInstalledUser$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$getInstalledUser$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 22
    iget v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$getInstalledUser$1;->label:I

    if-nez v0, :cond_1c

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 23
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$getInstalledUser$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->access$getMRepo$p(Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;)Ltop/niunaijun/blackboxa/data/GmsRepository;

    move-result-object p1

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$getInstalledUser$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->getMInstalledLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {p1, v0}, Ltop/niunaijun/blackboxa/data/GmsRepository;->getGmsInstalledList(Landroidx/lifecycle/MutableLiveData;)V

    .line 24
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_1c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class top.niunaijun.blackboxa.view.gms.GmsViewModel.C02201 (top.niunaijun.blackboxa.view.gms.GmsViewModel$installGms$1)
.class final Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$installGms$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "GmsViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->installGms(I)V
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
    c = "top.niunaijun.blackboxa.view.gms.GmsViewModel$installGms$1"
    f = "GmsViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $userID:I

.field label:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;ILkotlin/coroutines/Continuation;)V
    .registers 4

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$installGms$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    iput p2, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$installGms$1;->$userID:I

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

    new-instance p1, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$installGms$1;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$installGms$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    iget v1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$installGms$1;->$userID:I

    invoke-direct {p1, v0, v1, p2}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$installGms$1;-><init>(Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$installGms$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$installGms$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$installGms$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    iget v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$installGms$1;->label:I

    if-nez v0, :cond_1e

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 29
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$installGms$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->access$getMRepo$p(Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;)Ltop/niunaijun/blackboxa/data/GmsRepository;

    move-result-object p1

    iget v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$installGms$1;->$userID:I

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$installGms$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    invoke-virtual {v1}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->getMUpdateInstalledLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ltop/niunaijun/blackboxa/data/GmsRepository;->installGms(ILandroidx/lifecycle/MutableLiveData;)V

    .line 30
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_1e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class top.niunaijun.blackboxa.view.gms.GmsViewModel.C02211 (top.niunaijun.blackboxa.view.gms.GmsViewModel$uninstallGms$1)
.class final Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$uninstallGms$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "GmsViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->uninstallGms(I)V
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
    c = "top.niunaijun.blackboxa.view.gms.GmsViewModel$uninstallGms$1"
    f = "GmsViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $userID:I

.field label:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;ILkotlin/coroutines/Continuation;)V
    .registers 4

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$uninstallGms$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    iput p2, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$uninstallGms$1;->$userID:I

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

    new-instance p1, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$uninstallGms$1;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$uninstallGms$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    iget v1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$uninstallGms$1;->$userID:I

    invoke-direct {p1, v0, v1, p2}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$uninstallGms$1;-><init>(Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$uninstallGms$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$uninstallGms$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$uninstallGms$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 34
    iget v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$uninstallGms$1;->label:I

    if-nez v0, :cond_1e

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 35
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$uninstallGms$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->access$getMRepo$p(Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;)Ltop/niunaijun/blackboxa/data/GmsRepository;

    move-result-object p1

    iget v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$uninstallGms$1;->$userID:I

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel$uninstallGms$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    invoke-virtual {v1}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->getMUpdateInstalledLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ltop/niunaijun/blackboxa/data/GmsRepository;->uninstallGms(ILandroidx/lifecycle/MutableLiveData;)V

    .line 36
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_1e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
